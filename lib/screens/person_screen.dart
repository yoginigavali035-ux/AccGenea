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
import '../state/auth_controller.dart';
import '../state/tree_controller.dart';
import '../widgets/common.dart';
import '../widgets/photo_picker_sheet.dart';
import 'add_relative_screen.dart';
import 'edit_person_screen.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key, required this.personId});

  final String personId;

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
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
      await context.read<TreeController>().refreshPerson(widget.personId);
      if (mounted) setState(() => _error = null);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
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

  void _open(Widget screen) => openScreen(context, screen);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final tree = context.watch<TreeController>();
    final person = tree.person(widget.personId);
    if (person == null || _deleting) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: _deleting
              ? const CircularProgressIndicator()
              : Text(l10n.personNoLongerInTree),
        ),
      );
    }

    final text = Theme.of(context).textTheme;
    final lang = appLanguageForLocale(Localizations.localeOf(context));
    final displayName = localizedPersonName(context, person);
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
      dobText: formatDateOnly(person.dateOfBirth),
      treeDetails: tree.tree?.details,
      authUser: auth?.user,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(displayName),
        actions: [
          if (lang.code != 'en')
            IconButton(
              tooltip: l10n.editLocalizedSpelling(lang.nativeName),
              onPressed: () => showEditLocalizedSpellingDialog(context, person),
              icon: const Icon(Icons.translate_rounded),
            ),
          if (person.canEdit)
            IconButton(
              tooltip: l10n.edit,
              onPressed: () => _open(EditPersonScreen(person: person)),
              icon: const Icon(Icons.edit),
            ),
          if (person.canDelete)
            IconButton(
              tooltip: l10n.delete,
              onPressed: () => _delete(person),
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: pagePadding(context),
          children: [
            ErrorBanner(_error, onRetry: _refresh),
            SectionCard(
              borderColor: person.isSelf ? Brand.emerald : Brand.goldBorder,
              children: [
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
                            radius: 38,
                            borderColor: person.isSelf
                                ? Brand.emerald
                                : Brand.gold,
                            borderWidth: 2.2,
                          ),
                          if (person.canEdit)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Brand.tealDeep,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 1.8,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.camera_alt_rounded,
                                  size: 13,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PersonName(person, style: text.titleLarge),
                          Text(relationLabel(person, l10n)),
                          Text(
                            generationLabel(person.generation, l10n),
                            style: text.bodySmall,
                          ),
                          const SizedBox(height: 6),
                          LifeStatusBadge(
                            isAlive: person.isAlive,
                            light: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (person.canEdit) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () =>
                            showManageMemberPhotoSheet(context, person),
                        icon: const Icon(Icons.photo_camera_outlined, size: 18),
                        label: Text(
                          person.hasPhoto ? l10n.changePhoto : l10n.uploadPhoto,
                        ),
                      ),
                      if (person.hasPhoto)
                        OutlinedButton.icon(
                          onPressed: () async {
                            final confirmed = await confirmRemoveMemberPhoto(
                              context,
                            );
                            if (!confirmed || !context.mounted) return;
                            try {
                              final cache = context.read<PhotoCache?>();
                              await context
                                  .read<TreeController>()
                                  .deletePhoto(person.id, cache: cache);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.photoRemoved)),
                              );
                            } on ApiException catch (e) {
                              if (mounted) setState(() => _error = e.message);
                            }
                          },
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                          ),
                          label: Text(l10n.removePhoto),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Brand.rose,
                            side: const BorderSide(color: Color(0xFFFECACA)),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
            SectionCard(
              title: l10n.profileInformation,
              children: [
                ProfileInfoList(entries: profileEntries),
              ],
            ),
            SectionCard(
              title: l10n.quickAddRelative,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    for (final relation in RelativeRelation.values)
                      ActionChip(
                        avatar: const Icon(Icons.add, size: 16),
                        label: Text(relativeRelationLabel(relation, l10n)),
                        onPressed: () => _open(
                          AddRelativeScreen(
                            targetPersonId: person.id,
                            relation: relation,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            _relatives(l10n, isRtl, l10n.parents, [
              for (final link in person.parents)
                (tree.person(link.personId), parentTypeLabel(link.type, l10n)),
            ]),
            _relatives(l10n, isRtl, l10n.spouses, [
              for (final id in person.spouses) (tree.person(id), l10n.spouse),
            ]),
            _relatives(l10n, isRtl, l10n.siblings, [
              for (final p in tree.siblingsOf(person))
                (p, _byGender(p, l10n.brother, l10n.sister, l10n.sibling)),
            ]),
            _relatives(l10n, isRtl, l10n.children, [
              for (final p in tree.childrenOf(person.id))
                (p, _byGender(p, l10n.son, l10n.daughter, l10n.child)),
            ]),
            if (!person.canEdit)
              Text(
                l10n.readOnlyRecordNote,
                textAlign: TextAlign.center,
                style: text.bodySmall,
              ),
          ],
        ),
      ),
    );
  }

  String _byGender(Person p, String male, String female, String neutral) =>
      switch (p.gender) {
        Gender.male => male,
        Gender.female => female,
        _ => neutral,
      };

  Widget _relatives(
    AppLocalizations l10n,
    bool isRtl,
    String title,
    List<(Person?, String)> relatives,
  ) => SectionCard(
    title: title,
    children: [
      if (relatives.isEmpty) Text(l10n.noneRecorded),
      for (final (person, label) in relatives)
        if (person != null)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: PersonAvatar(person),
            title: Text(localizedPersonName(context, person)),
            subtitle: Text(label),
            trailing: Icon(
              isRtl ? Icons.chevron_left : Icons.chevron_right,
            ),
            onTap: () => _open(PersonScreen(personId: person.id)),
          ),
    ],
  );
}
