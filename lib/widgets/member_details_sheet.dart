import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_languages.dart';
import '../core/json.dart';
import '../core/photo_cache.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import '../screens/edit_person_screen.dart';
import '../state/auth_controller.dart';
import '../state/tree_controller.dart';
import 'add_relative_sheet.dart';
import 'common.dart';
import 'photo_picker_sheet.dart';

/// Opens an animated bottom sheet showing full member profile, parents,
/// spouses, children, quick-add actions, edit, and delete.
Future<void> showMemberDetailsSheet(
  BuildContext context,
  String personId, {
  ValueChanged<String>? onPersonChanged,
}) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: AppLocalizations.of(context).close,
    barrierColor: Colors.black.withValues(alpha: 0.42),
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (context, animation, _) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return Material(
        type: MaterialType.transparency,
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () => Navigator.of(context).maybePop(),
                child: FadeTransition(
                  opacity: curved,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(curved),
                child: FadeTransition(
                  opacity: curved,
                  child: _MemberDetailsSheet(
                    initialPersonId: personId,
                    onPersonChanged: onPersonChanged,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _MemberDetailsSheet extends StatefulWidget {
  const _MemberDetailsSheet({
    required this.initialPersonId,
    this.onPersonChanged,
  });

  final String initialPersonId;
  final ValueChanged<String>? onPersonChanged;

  @override
  State<_MemberDetailsSheet> createState() => _MemberDetailsSheetState();
}

class _MemberDetailsSheetState extends State<_MemberDetailsSheet> {
  late String _personId = widget.initialPersonId;
  bool _deleting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
  }

  Future<void> _refresh() async {
    if (!mounted) return;
    try {
      await context.read<TreeController>().refreshPerson(_personId);
      if (mounted) setState(() => _error = null);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  void _selectRelative(String id) {
    setState(() {
      _personId = id;
      _error = null;
    });
    widget.onPersonChanged?.call(id);
    _refresh();
  }

  Future<void> _quickAdd(Person person, RelativeRelation relation) async {
    await showAddRelativeSheet(
      context,
      targetPersonId: person.id,
      relation: relation,
    );
  }

  Future<void> _edit(Person person) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => EditPersonScreen(person: person)),
    );
    if (mounted) _refresh();
  }

  Future<void> _delete(Person person) async {
    final l10n = AppLocalizations.of(context);
    final displayName = localizedPersonName(context, person, listen: false);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deletePersonTitle),
        content: Text(l10n.deletePersonBody(displayName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Brand.rose),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _deleting = true;
      _error = null;
    });
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    PhotoCache? cache;
    try {
      cache = context.read<PhotoCache?>();
    } on ProviderNotFoundException {
      cache = null;
    }
    try {
      await context.read<TreeController>().deletePerson(person.id, cache: cache);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.personDeleted(displayName))),
      );
      if (mounted) navigator.pop();
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _deleting = false;
          _error = e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tree = context.watch<TreeController>();
    final person = tree.person(_personId);
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;

    return SafeArea(
      bottom: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight, maxWidth: 640),
        child: Container(
          decoration: const BoxDecoration(
            color: Brand.ivory,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            boxShadow: [
              BoxShadow(
                color: Color(0x330B3B36),
                blurRadius: 28,
                offset: Offset(0, -6),
              ),
            ],
          ),
          child: person == null || _deleting
              ? Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_deleting)
                        const CircularProgressIndicator()
                      else ...[
                        Text(l10n.personNoLongerInTree),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(l10n.close),
                        ),
                      ],
                    ],
                  ),
                )
              : _buildBody(context, tree, person),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, TreeController tree, Person person) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final lang = appLanguageForLocale(locale);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final displayName = localizedPersonName(context, person);
    final parents = [
      for (final link in person.parents)
        (tree.person(link.personId), parentTypeLabel(link.type, l10n)),
    ];
    final spouses = [
      for (final id in person.spouses) (tree.person(id), l10n.spouse),
    ];
    final children = [
      for (final p in tree.childrenOf(person.id))
        (p, _byGender(p, l10n.son, l10n.daughter, l10n.child)),
    ];
    final siblings = [
      for (final p in tree.siblingsOf(person))
        (p, _byGender(p, l10n.brother, l10n.sister, l10n.sibling)),
    ];

    AuthController? auth;
    try {
      auth = context.watch<AuthController?>();
    } on ProviderNotFoundException {
      auth = null;
    }

    final profileEntries = buildProfileInfoEntries(
      context,
      person: person,
      l10n: l10n,
      lang: lang,
      dobText: displayDate(person.dateOfBirth),
      treeDetails: tree.tree?.details,
      authUser: auth?.user,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Deep teal sheet header
        Container(
          padding: const EdgeInsets.fromLTRB(18, 12, 12, 16),
          decoration: const BoxDecoration(
            gradient: Brand.headerGradient,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: person.canEdit
                        ? () => showManageMemberPhotoSheet(context, person)
                        : null,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        PersonAvatar(
                          person,
                          radius: 28,
                          borderColor: person.isSelf
                              ? Brand.emerald
                              : Brand.gold,
                          borderWidth: 2,
                        ),
                        if (person.canEdit)
                          Positioned(
                            right: -2,
                            bottom: -2,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Brand.emerald,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                              ),
                              child: const Icon(
                                Icons.camera_alt_rounded,
                                size: 11,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                displayName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: Brand.headingFont,
                                  fontFamilyFallback: Brand.fontFallbacks,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            _HeaderTag(
                              label: relationLabel(person, l10n),
                              color: Brand.goldBright,
                              textColor: Brand.tealDeep,
                            ),
                            _HeaderTag(
                              label: person.generation == null
                                  ? l10n.unlinked
                                  : l10n.generationN(person.generation!),
                              color: Colors.white.withValues(alpha: 0.16),
                              textColor: Colors.white,
                            ),
                            if (person.isSelf) const YouBadge(),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.close,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            // Another relative starts at the top again.
            key: ValueKey(person.id),
            padding: EdgeInsets.fromLTRB(
              16,
              14,
              16,
              22 + MediaQuery.paddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ErrorBanner(_error, onRetry: _refresh),
                // Profile Actions: Edit, Regional Spelling & Delete
                if (person.canEdit || person.canDelete || lang.code != 'en')
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        if (person.canEdit)
                          OutlinedButton.icon(
                            onPressed: () =>
                                showManageMemberPhotoSheet(context, person),
                            icon: const Icon(
                              Icons.photo_camera_outlined,
                              size: 18,
                            ),
                            label: Text(
                              person.hasPhoto
                                  ? l10n.changePhoto
                                  : l10n.uploadPhoto,
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Brand.tealDeep,
                              side: const BorderSide(color: Brand.goldBorder),
                            ),
                          ),
                        if (person.canEdit)
                          OutlinedButton.icon(
                            onPressed: () => _edit(person),
                            icon: const Icon(Icons.edit_rounded, size: 18),
                            label: Text(l10n.editProfileDetails),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Brand.emeraldDeep,
                              side: const BorderSide(color: Brand.mintBorder),
                            ),
                          ),
                        if (lang.code != 'en')
                          OutlinedButton.icon(
                            onPressed: () =>
                                showEditLocalizedSpellingDialog(context, person),
                            icon: const Icon(Icons.translate_rounded, size: 18),
                            label: Text(
                              l10n.editLocalizedSpelling(lang.nativeName),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Brand.softGreen,
                              foregroundColor: Brand.tealDeep,
                              side: const BorderSide(color: Brand.mintBorder),
                            ),
                          ),
                        if (person.canDelete)
                          OutlinedButton.icon(
                            onPressed: () => _delete(person),
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              size: 18,
                            ),
                            label: Text(
                              l10n.deletePersonTitle.replaceAll(
                                RegExp(r'[?\u061F]+$'),
                                '',
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFFFEF2F2),
                              foregroundColor: Brand.rose,
                              side: const BorderSide(color: Color(0xFFFECACA)),
                            ),
                          ),
                      ],
                    ),
                  ),

                // Quick Add Actions
                _SheetCard(
                  title: l10n.quickAddRelative,
                  icon: Icons.person_add_alt_1_rounded,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final relation in RelativeRelation.values)
                        ActionChip(
                          avatar: const Icon(
                            Icons.add_circle_outline_rounded,
                            size: 16,
                            color: Brand.emeraldDark,
                          ),
                          label: Text(
                            l10n.quickAddRelation(
                              relativeRelationLabel(relation, l10n),
                            ),
                          ),
                          backgroundColor: Brand.emeraldLight,
                          side: const BorderSide(color: Brand.mintBorder),
                          labelStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Brand.emeraldDeep,
                          ),
                          onPressed: () => _quickAdd(person, relation),
                        ),
                    ],
                  ),
                ),

                // Details
                _SheetCard(
                  title: l10n.profileInformation,
                  icon: Icons.badge_outlined,
                  child: ProfileInfoList(entries: profileEntries),
                ),

                // Relationships (Parents, Spouses, Children)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    l10n.relationshipsHeading,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: Brand.tealDeep,
                    ),
                  ),
                ),
                _relativesCard(
                  l10n,
                  isRtl,
                  l10n.parents,
                  Icons.supervisor_account_rounded,
                  parents,
                  emptyText: l10n.parentsNotRecorded,
                ),
                _relativesCard(
                  l10n,
                  isRtl,
                  l10n.spouses,
                  Icons.favorite_rounded,
                  spouses,
                ),
                _relativesCard(
                  l10n,
                  isRtl,
                  l10n.children,
                  Icons.child_care_rounded,
                  children,
                ),
                if (siblings.isNotEmpty)
                  _relativesCard(
                    l10n,
                    isRtl,
                    l10n.siblings,
                    Icons.group_rounded,
                    siblings,
                  ),

                if (!person.canEdit)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      l10n.readOnlyRecordNote,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Brand.slate500,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _relativesCard(
    AppLocalizations l10n,
    bool isRtl,
    String title,
    IconData icon,
    List<(Person?, String)> relatives, {
    String? emptyText,
  }) => _SheetCard(
    title: title,
    icon: icon,
    child: relatives.every((r) => r.$1 == null)
        ? Text(
            emptyText ?? l10n.noneRecorded,
            style: const TextStyle(fontSize: 13, color: Brand.slate500),
          )
        : Column(
            children: [
              for (final (person, label) in relatives)
                if (person != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: PersonAvatar(person, radius: 18),
                    title: PersonName(
                      person,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Brand.navy,
                      ),
                    ),
                    subtitle: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Brand.emeraldDark,
                      ),
                    ),
                    trailing: Icon(
                      isRtl
                          ? Icons.chevron_left_rounded
                          : Icons.chevron_right_rounded,
                      color: Brand.slate500,
                    ),
                    onTap: () => _selectRelative(person.id),
                  ),
            ],
          ),
  );

  String _byGender(Person p, String male, String female, String neutral) =>
      switch (p.gender) {
        Gender.male => male,
        Gender.female => female,
        _ => neutral,
      };
}

class _HeaderTag extends StatelessWidget {
  const _HeaderTag({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
    ),
  );
}

class _SheetCard extends StatelessWidget {
  const _SheetCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F0B3B36),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: Brand.mintBorder.withValues(alpha: 0.7)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(icon, size: 17, color: Brand.emeraldDark),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Brand.emeraldDeep,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              child,
            ],
          ),
        ),
      ),
    ),
  );
}
