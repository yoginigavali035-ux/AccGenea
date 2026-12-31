import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_languages.dart';
import '../core/theme.dart';
import '../core/transliteration.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import '../state/name_localization_controller.dart';
import 'brand_art.dart';
import 'common.dart';

/// Which members the list shows. An empty set means no restriction.
class PeopleFilter {
  const PeopleFilter({
    this.generations = const {},
    this.genders = const {},
    this.relations = const {},
    this.lifeStatuses = const {},
  });

  /// Contains null for members that are not linked to the tree.
  final Set<int?> generations;
  final Set<Gender> genders;

  /// As returned by [relationLabel].
  final Set<String> relations;

  final Set<LifeStatus> lifeStatuses;

  int get count =>
      generations.length +
      genders.length +
      relations.length +
      lifeStatuses.length;

  /// Without values that nobody in [people] has any more.
  PeopleFilter within(List<Person> people, [AppLocalizations? l10n]) =>
      PeopleFilter(
        generations: generations.intersection({
          for (final p in people) p.generation,
        }),
        genders: genders.intersection({for (final p in people) p.gender}),
        relations: relations.intersection({
          for (final p in people) relationLabel(p, l10n),
        }),
        lifeStatuses: lifeStatuses.intersection({
          for (final p in people) p.lifeStatus,
        }),
      );

  bool matches(Person p, [AppLocalizations? l10n]) =>
      (generations.isEmpty || generations.contains(p.generation)) &&
      (genders.isEmpty || genders.contains(p.gender)) &&
      (relations.isEmpty || relations.contains(relationLabel(p, l10n))) &&
      (lifeStatuses.isEmpty || lifeStatuses.contains(p.lifeStatus));
}

/// Searches family members across original English names, localized and
/// manually corrected regional spellings, relationships, and places.
List<Person> findPeople(
  List<Person> people,
  String query,
  PeopleFilter filter, [
  AppLocalizations? l10n,
  NameLocalizationController? names,
  String languageCode = 'en',
]) {
  final words = query
      .trim()
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  final hasNonAscii = words.any((w) => w.runes.any((r) => r > 127));
  int distance(Person p) => p.isSelf ? -1 : p.level?.abs() ?? 1 << 20;

  String searchCorpus(Person p) {
    final activeLocalized =
        names?.displayName(p, languageCode) ??
        transliteratePersonName(p.displayName, languageCode);
    final autoActive = transliteratePersonName(p.displayName, languageCode);
    final terms = <String>{
      p.name,
      p.displayName,
      activeLocalized,
      autoActive,
      ...?names?.allSavedOverrides(p.id),
      relationLabel(p, l10n),
      p.birthplace,
      p.currentPlace,
      p.parentsVillage,
    };
    if (hasNonAscii) {
      // Allow cross-script queries (e.g. searching "रोहन" while in English UI).
      for (final lang in supportedAppLanguages) {
        if (lang.code != 'en') {
          terms.add(transliteratePersonName(p.displayName, lang.code));
        }
      }
    }
    return terms.join('\n').toLowerCase();
  }

  final found = [
    for (final (i, p) in people.indexed)
      if (filter.matches(p, l10n) &&
          (words.isEmpty || words.every(searchCorpus(p).contains)))
        (i, p),
  ];
  found.sort((a, b) {
    final byDistance = distance(a.$2).compareTo(distance(b.$2));
    return byDistance != 0 ? byDistance : a.$1.compareTo(b.$1);
  });
  return [for (final (_, p) in found) p];
}

class PeopleListView extends StatefulWidget {
  const PeopleListView({
    super.key,
    required this.people,
    required this.onSelect,
    required this.onRefresh,
  });

  final List<Person> people;
  final ValueChanged<Person> onSelect;
  final RefreshCallback onRefresh;

  @override
  State<PeopleListView> createState() => _PeopleListViewState();
}

class _PeopleListViewState extends State<PeopleListView> {
  final _search = TextEditingController();
  PeopleFilter _filter = const PeopleFilter();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _openFilter(PeopleFilter current) async {
    FocusScope.of(context).unfocus();
    final chosen = await showModalBottomSheet<PeopleFilter>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Brand.ivory,
      builder: (_) => _FilterSheet(
        people: widget.people,
        query: _search.text,
        initial: current,
      ),
    );
    if (chosen != null && mounted) setState(() => _filter = chosen);
  }

  void _clearAll() => setState(() {
    _search.clear();
    _filter = const PeopleFilter();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    final names = context.watch<NameLocalizationController?>();
    final filter = _filter.within(widget.people, l10n);
    final found = findPeople(
      widget.people,
      _search.text,
      filter,
      l10n,
      names,
      languageCode,
    );
    final narrowed = filter.count > 0 || _search.text.trim().isNotEmpty;
    final padding = pagePadding(context, top: 14, bottom: 0);

    return RefreshIndicator(
      color: Brand.emerald,
      onRefresh: widget.onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverPadding(
            padding: padding,
            sliver: SliverList.list(
              children: [
                ScreenTitle(
                  icon: 'members_icon',
                  title: l10n.familyMembersTitle,
                  subtitle: l10n.familyMembersSubtitle,
                ),
                Row(
                  children: [
                    Expanded(child: _searchField(l10n)),
                    const SizedBox(width: 10),
                    _filterButton(l10n, filter),
                  ],
                ),
                if (narrowed)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.membersFilteredCount(
                            found.length,
                            widget.people.length,
                          ),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Brand.muted,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _clearAll,
                        child: Text(l10n.showAll),
                      ),
                    ],
                  )
                else
                  const SizedBox(height: 14),
                if (found.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      l10n.noMatchingMembers,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Brand.muted),
                    ),
                  ),
              ],
            ),
          ),
          SliverPadding(
            padding: padding.copyWith(top: 0, bottom: 24),
            sliver: SliverList.builder(
              itemCount: found.length,
              itemBuilder: (_, i) => MemberListCard(
                person: found[i],
                onTap: () => widget.onSelect(found[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchField(AppLocalizations l10n) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: Brand.cardShadow,
    ),
    child: TextField(
      controller: _search,
      onChanged: (_) => setState(() {}),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search_rounded, color: Brand.tealDeep),
        prefixIconConstraints: const BoxConstraints(minWidth: 42),
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        hintText: l10n.searchMembersHint,
        hintStyle: const TextStyle(fontSize: 13, color: Brand.muted),
        suffixIcon: _search.text.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.clearSearch,
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: () => setState(_search.clear),
              ),
      ),
    ),
  );

  Widget _filterButton(AppLocalizations l10n, PeopleFilter filter) => Badge(
    isLabelVisible: filter.count > 0,
    backgroundColor: Brand.emerald,
    label: Text('${filter.count}'),
    child: IconButton(
      tooltip: l10n.filterMembers,
      onPressed: () => _openFilter(filter),
      icon: const AssetIcon('filter_icon', width: 24),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        fixedSize: const Size.square(50),
        side: const BorderSide(color: Brand.mintBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}

class MemberListCard extends StatelessWidget {
  const MemberListCard({super.key, required this.person, required this.onTap});

  final Person person;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: Brand.cardShadow,
      ),
      child: Material(
        color: person.isSelf ? Brand.emeraldLight : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: person.isSelf ? Brand.emerald : Brand.mintBorder,
            width: person.isSelf ? 1.8 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
            child: Row(
              children: [
                PersonAvatar(person, radius: 30),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: PersonName(
                              person,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: Brand.navy,
                              ),
                            ),
                          ),
                          if (person.isSelf) const YouBadge(),
                        ],
                      ),
                      Text(
                        '${relationLabel(person, l10n)}  •  '
                        '${person.generation == null ? l10n.unlinked : l10n.genShort(person.generation!)}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Brand.muted,
                        ),
                      ),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          LifeStatusBadge(
                            isAlive: person.isAlive,
                            compact: true,
                            light: true,
                          ),
                          if (person.dateOfBirth != null ||
                              person.deathDate != null)
                            Text(
                              person.isDeceased
                                  ? '${person.dateOfBirth?.year ?? '?'} – ${person.deathDate?.year ?? '?'}'
                                  : l10n.bornYearLabel(person.dateOfBirth!.year),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Brand.navy,
                              ),
                            ),
                        ],
                      ),
                      if (person.isAlive &&
                          person.currentAddress.trim().isNotEmpty)
                        Text(
                          person.currentAddress.trim(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Brand.slate600,
                          ),
                        )
                      else if (person.birthplace.trim().isNotEmpty)
                        Text(
                          '${l10n.birthplace}: ${capitalizeWords(person.birthplace.trim())}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Brand.slate600,
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(
                  isRtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  color: Brand.navy,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({
    required this.people,
    required this.query,
    required this.initial,
  });

  final List<Person> people;
  final String query;
  final PeopleFilter initial;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late final _generations = {...widget.initial.generations};
  late final _genders = {...widget.initial.genders};
  late final _relations = {...widget.initial.relations};
  late final _lifeStatuses = {...widget.initial.lifeStatuses};

  PeopleFilter get _filter => PeopleFilter(
    generations: _generations,
    genders: _genders,
    relations: _relations,
    lifeStatuses: _lifeStatuses,
  );

  void _reset() => setState(() {
    _generations.clear();
    _genders.clear();
    _relations.clear();
    _lifeStatuses.clear();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    final names = context.watch<NameLocalizationController?>();
    final people = widget.people;
    final count = findPeople(
      people,
      widget.query,
      _filter,
      l10n,
      names,
      languageCode,
    ).length;
    final present = {for (final p in people) p.gender};
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            l10n.filterMembers,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Brand.navy,
            ),
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _chip(l10n.allMembers, _filter.count == 0, (_) => _reset()),
                _group(l10n.lifeStatusLabel, _lifeStatuses, {
                  LifeStatus.alive: l10n.aliveLabel,
                  LifeStatus.deceased: l10n.deceasedLabel,
                }),
                _group(l10n.generationHeading, _generations, {
                  for (final (g, _) in groupByGeneration(people))
                    g: g == null ? l10n.unlinked : l10n.genShort(g),
                }),
                _group(l10n.genderHeading, _genders, {
                  for (final g in Gender.values)
                    if (present.contains(g)) g: genderLabel(g, l10n),
                }),
                _group(l10n.relationshipHeading, _relations, {
                  for (final p in findPeople(
                    people,
                    '',
                    const PeopleFilter(),
                    l10n,
                  ))
                    relationLabel(p, l10n): relationLabel(p, l10n),
                }),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: FilledButton(
              onPressed: () => Navigator.pop(context, _filter),
              child: Text(l10n.showCountMembers(count)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _group<T>(String title, Set<T> selected, Map<T, String> options) =>
      Padding(
        padding: const EdgeInsets.only(top: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Brand.emeraldDeep,
              ),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              children: [
                for (final MapEntry(:key, value: label) in options.entries)
                  _chip(
                    label,
                    selected.contains(key),
                    (on) => setState(
                      () => on ? selected.add(key) : selected.remove(key),
                    ),
                  ),
              ],
            ),
          ],
        ),
      );

  Widget _chip(String label, bool selected, ValueChanged<bool> onSelected) =>
      FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: onSelected,
        backgroundColor: Colors.white,
        selectedColor: Brand.emerald,
        checkmarkColor: Colors.white,
        side: BorderSide(color: selected ? Brand.emerald : Brand.mintBorder),
        shape: const StadiumBorder(),
        labelStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : Brand.navy,
        ),
      );
}
