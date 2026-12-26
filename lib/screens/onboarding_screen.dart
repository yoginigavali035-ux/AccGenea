import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/json.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/family_tree.dart';
import '../models/matches.dart';
import '../models/person.dart';
import '../repositories/join_request_repository.dart';
import '../repositories/people_repository.dart';
import '../repositories/tree_repository.dart';
import '../state/auth_controller.dart';
import '../widgets/account_policy_links.dart';
import '../widgets/brand_art.dart';
import '../widgets/common.dart';
import '../widgets/kul_gotra_field.dart';
import '../widgets/origin_location_selector.dart';
import '../widgets/person_form.dart';

enum _Step { profile, matches, village }

/// For signed-in users without an approved tree: find and join an existing
/// family, or start a new one.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _fatherName = TextEditingController();
  final _birthplace = TextEditingController();
  final _contactNumber = TextEditingController();
  final _currentAddress = TextEditingController();
  final _kul = TextEditingController();
  final _gotra = TextEditingController();
  Gender _gender = Gender.unspecified;
  DateTime? _dateOfBirth;
  OriginLocation _location = emptyOriginLocation;
  bool _prefilledFromUser = false;

  _Step _step = _Step.profile;
  List<OnboardingMatch> _matches = const [];
  TreeSearchResult? _searchResult;
  bool _busy = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_prefilledFromUser) return;
    _prefilledFromUser = true;
    final auth = context.read<AuthController>();
    final user = auth.user;
    if (user == null) return;
    if (_name.text.isEmpty && user.name.isNotEmpty) {
      _name.text = user.name;
    }
    if (_contactNumber.text.isEmpty) {
      final phone = user.contactNumber.isNotEmpty
          ? user.contactNumber
          : auth.pendingContactNumber;
      if (phone.isNotEmpty) _contactNumber.text = phone;
    }
    if (_currentAddress.text.isEmpty) {
      final addr = user.currentAddress.isNotEmpty
          ? user.currentAddress
          : auth.pendingCurrentAddress;
      if (addr.isNotEmpty) _currentAddress.text = addr;
    }
    if (_location == emptyOriginLocation) {
      final state = user.state.isNotEmpty ? user.state : auth.pendingState;
      final region = user.region.isNotEmpty ? user.region : auth.pendingRegion;
      final district = user.district.isNotEmpty
          ? user.district
          : auth.pendingDistrict;
      final taluka = user.taluka.isNotEmpty ? user.taluka : auth.pendingTaluka;
      final village = user.nativeVillage.isNotEmpty
          ? user.nativeVillage
          : auth.pendingNativeVillage;
      if (state.isNotEmpty ||
          region.isNotEmpty ||
          district.isNotEmpty ||
          taluka.isNotEmpty ||
          village.isNotEmpty) {
        _location = (
          state: state,
          region: region,
          district: district,
          taluka: taluka,
          village: village,
        );
      }
    }
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _fatherName,
      _birthplace,
      _contactNumber,
      _currentAddress,
      _kul,
      _gotra,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
      // Membership already changed, for example on the website or because an
      // earlier reply was lost: continue from the current state.
      if (e.statusCode == 409) await _refreshQuietly();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _refreshQuietly() async {
    try {
      await context.read<AuthController>().refresh();
    } on ApiException {
      // The original error is already shown.
    }
  }

  Future<void> _submitProfile() async {
    if (!_form.currentState!.validate()) return;
    final people = context.read<PeopleRepository>();
    await _run(() async {
      final matches = await people.match(
        name: _name.text,
        dateOfBirth: _dateOfBirth,
        fatherName: _fatherName.text,
      );
      if (!mounted) return;
      if (matches.isNotEmpty) {
        setState(() {
          _matches = matches;
          _step = _Step.matches;
        });
        return;
      }
      setState(_openVillageStep);
      if (_canSearchTrees) await _search();
    });
  }

  bool get _canSearchTrees =>
      _location.taluka.trim().isNotEmpty ||
      _location.district.trim().isNotEmpty ||
      _kul.text.trim().isNotEmpty ||
      _gotra.text.trim().isNotEmpty;

  void _openVillageStep() {
    _step = _Step.village;
    _searchResult = null;
  }

  Future<void> _search() async {
    final result = await context.read<TreeRepository>().search(
      state: _location.state,
      region: _location.region,
      district: _location.district,
      taluka: _location.taluka,
      village: _location.village,
      kul: _kul.text,
      gotra: _gotra.text,
    );
    if (mounted) setState(() => _searchResult = result);
  }

  // Each of these changes the user's membership on the server, so the user is
  // re-read afterwards and the app moves on to the matching screen.

  Future<void> _claim(OnboardingMatch match) {
    final requests = context.read<JoinRequestRepository>();
    final auth = context.read<AuthController>();
    return _run(() async {
      await requests.createForPerson(match.personId);
      await auth.refresh();
    });
  }

  Future<void> _joinTree(TreeSearchSummary tree) {
    final requests = context.read<JoinRequestRepository>();
    final auth = context.read<AuthController>();
    return _run(() async {
      await requests.createForTree(
        treeId: tree.treeId,
        name: _name.text,
        gender: _gender,
        dateOfBirth: _dateOfBirth,
        birthplace: _birthplace.text,
      );
      await auth.refresh();
    });
  }

  Future<void> _createTree() {
    final people = context.read<PeopleRepository>();
    final auth = context.read<AuthController>();
    return _run(() async {
      await people.createSelf(
        PersonInput(
          name: _name.text,
          gender: _gender,
          dateOfBirth: _dateOfBirth,
          birthplace: _birthplace.text,
          contactNumber: _contactNumber.text,
          currentAddress: _currentAddress.text,
          nativeVillage: _location.village,
          kul: _kul.text,
          gotra: _gotra.text,
        ),
        TreeDetailsInput(
          kul: _kul.text,
          gotra: _gotra.text,
          state: _location.state,
          region: _location.region,
          district: _location.district,
          taluka: _location.taluka,
          nativeVillage: _location.village,
        ),
      );
      await auth.refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final auth = context.watch<AuthController>();
    final pending = auth.user?.membershipStatus == MembershipStatus.pending;
    return PopScope(
      canPop: pending || _step == _Step.profile,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _step = _Step.profile);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: const Center(child: AppLogo(size: 40)),
          title: Text(
            pending ? l10n.waitingForApproval : l10n.vanshavaliSetup,
          ),
          actions: [
            TextButton(
              onPressed: _busy ? null : () => _run(auth.logout),
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              child: Text(l10n.signOut),
            ),
          ],
        ),
        body: ListView(
          key: ValueKey(pending ? null : _step),
          padding: pagePadding(context),
          children: [
            ErrorBanner(_error),
            if (pending)
              ..._pendingView(l10n, auth)
            else
              ...switch (_step) {
                _Step.profile => _profileView(l10n),
                _Step.matches => _matchesView(l10n),
                _Step.village => _villageView(l10n),
              },
            const SizedBox(height: 12),
            AccountPolicyLinks(email: auth.user?.email),
          ],
        ),
      ),
    );
  }

  List<Widget> _pendingView(AppLocalizations l10n, AuthController auth) => [
    SectionCard(
      children: [
        const Icon(Icons.hourglass_top, size: 48),
        const SizedBox(height: 12),
        Text(l10n.pendingApprovalMessage, textAlign: TextAlign.center),
      ],
    ),
    BusyButton(
      label: l10n.checkApprovalStatus,
      busy: _busy,
      onPressed: () => _run(auth.refresh),
    ),
  ];

  List<Widget> _profileView(AppLocalizations l10n) => [
    Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionCard(
            title: l10n.aboutYou,
            children: [
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(labelText: l10n.fullNameRequired),
                validator: (v) => requiredName(v, l10n),
              ),
              const SizedBox(height: 12),
              GenderField(value: _gender, onChanged: (v) => _gender = v),
              const SizedBox(height: 12),
              DateField(
                label: l10n.dateOfBirth,
                value: _dateOfBirth,
                onChanged: (v) => setState(() => _dateOfBirth = v),
              ),
              const SizedBox(height: 12),
              _text(_birthplace, l10n.birthplace),
              const SizedBox(height: 12),
              TextFormField(
                controller: _contactNumber,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: l10n.contactNumber),
                validator: (v) => validateContactNumber(v, l10n),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _currentAddress,
                minLines: 2,
                maxLines: 3,
                keyboardType: TextInputType.streetAddress,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l10n.currentAddress),
              ),
            ],
          ),
          SectionCard(
            title: l10n.identifyFamilyChain,
            children: [
              Text(l10n.identifyFamilyChainHint),
              const SizedBox(height: 12),
              _text(_fatherName, l10n.fathersName),
            ],
          ),
          SectionCard(title: l10n.familyOrigin, children: _originFields(l10n)),
          BusyButton(
            label: l10n.continueLabel,
            busy: _busy,
            onPressed: _submitProfile,
          ),
        ],
      ),
    ),
  ];

  List<Widget> _originFields(AppLocalizations l10n) => [
    OriginLocationSelector(
      value: _location,
      enabled: !_busy,
      onChanged: (v) => setState(() => _location = v),
    ),
    const SizedBox(height: 12),
    SuggestionAutocompleteField(
      controller: _kul,
      label: l10n.kulSurname,
      suggestions: kKulSuggestions,
    ),
    const SizedBox(height: 12),
    SuggestionAutocompleteField(
      controller: _gotra,
      label: l10n.gotra,
      suggestions: kGotraSuggestions,
    ),
  ];

  Widget _text(TextEditingController controller, String label) => TextField(
    controller: controller,
    textCapitalization: TextCapitalization.words,
    decoration: InputDecoration(labelText: label),
  );

  List<Widget> _matchesView(AppLocalizations l10n) => [
    SectionCard(
      title: l10n.isThisYou,
      children: [Text(l10n.matchingRecordsFound)],
    ),
    for (final m in _matches)
      SectionCard(
        title: localizedText(context, m.name),
        children: [
          Text('${l10n.born}: ${formatDateOnly(m.dateOfBirth) ?? l10n.unknown}'),
          Text(
            '${l10n.birthplace}: ${m.birthplace.isEmpty ? l10n.unknown : m.birthplace}',
          ),
          if (m.fatherName != null)
            Text(l10n.fatherValue(localizedText(context, m.fatherName!))),
          if (m.kul.isNotEmpty) Text(l10n.kulValue(m.kul)),
          if (m.gotra.isNotEmpty) Text(l10n.gotraValue(m.gotra)),
          if (m.nativeVillage.isNotEmpty) Text(l10n.villageValue(m.nativeVillage)),
          const SizedBox(height: 12),
          BusyButton(
            label: l10n.yesThisIsMe,
            busy: _busy,
            onPressed: () => _claim(m),
          ),
        ],
      ),
    OutlinedButton(
      onPressed: _busy ? null : () => setState(_openVillageStep),
      child: Text(l10n.searchByVillage),
    ),
    ..._startOrBack(l10n),
  ];

  List<Widget> _villageView(AppLocalizations l10n) => [
    SectionCard(
      title: l10n.searchVanshavaliByVillage,
      children: [
        ..._originFields(l10n),
        const SizedBox(height: 12),
        BusyButton(
          label: l10n.search,
          busy: _busy,
          onPressed: _canSearchTrees ? () => _run(_search) : null,
        ),
      ],
    ),
    ..._searchResults(l10n),
    ..._startOrBack(l10n),
  ];

  List<Widget> _searchResults(AppLocalizations l10n) {
    final result = _searchResult;
    if (result == null) return const [];
    final exact = result.matches.isNotEmpty;
    final trees = exact ? result.matches : result.nearbyMatches;
    return [
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          exact
              ? l10n.matchingFamilies
              : trees.isEmpty
              ? l10n.noMatchingVanshavali
              : l10n.nearbyFamilies,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      for (final t in trees)
        SectionCard(
          title: t.kul.isEmpty
              ? l10n.familyVanshavali
              : l10n.familyNamedKul(t.kul),
          children: [
            Text(
              '${l10n.villageValue(t.nativeVillage.isEmpty ? '—' : t.nativeVillage)} '
              '(${t.taluka}, ${t.district})',
            ),
            Text(l10n.gotraValue(t.gotra.isEmpty ? '—' : t.gotra)),
            Text(l10n.generationsCount(t.generationCount)),
            const SizedBox(height: 12),
            BusyButton(
              label: l10n.requestToJoin,
              busy: _busy,
              onPressed: () => _joinTree(t),
            ),
          ],
        ),
    ];
  }

  List<Widget> _startOrBack(AppLocalizations l10n) => [
    const SizedBox(height: 8),
    FilledButton.tonal(
      onPressed: _busy ? null : _createTree,
      child: Text(l10n.startNewVanshavali),
    ),
    TextButton(
      onPressed: _busy ? null : () => setState(() => _step = _Step.profile),
      child: Text(l10n.back),
    ),
  ];
}
