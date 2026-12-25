import 'package:flutter/material.dart';

import '../core/json.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../models/person.dart';
import '../screens/vanshavali/vanshavali_export_screen.dart';
import 'brand_art.dart';
import 'common.dart';

/// Generation-by-generation record of the family, in expandable sections.
class VanshavaliView extends StatefulWidget {
  const VanshavaliView({
    super.key,
    required this.details,
    required this.people,
    required this.onSelect,
    required this.onEdit,
    required this.onRefresh,
  });

  final TreeDetails? details;
  final List<Person> people;
  final ValueChanged<Person> onSelect;
  final VoidCallback? onEdit;
  final RefreshCallback onRefresh;

  @override
  State<VanshavaliView> createState() => _VanshavaliViewState();
}

class _VanshavaliViewState extends State<VanshavaliView> {
  /// Sections the user opened or closed; at first only the oldest is open.
  final _expanded = <int?, bool>{};

  void _openExport() {
    openScreen(context, VanshavaliExportScreen(people: widget.people));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RefreshIndicator(
      color: Brand.emerald,
      onRefresh: widget.onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: pagePadding(context, top: 14, bottom: 24),
        children: [
          ScreenTitle(
            icon: 'vanshavali_icon',
            title: l10n.vanshavali,
            subtitle: l10n.vanshavaliSubtitle,
          ),
          for (final (i, (generation, members)) in groupByGeneration(
            widget.people,
          ).indexed)
            _GenerationCard(
              generation: generation,
              members: members,
              expanded: _expanded[generation] ?? i == 0,
              onToggle: (open) => setState(() => _expanded[generation] = open),
              onSelect: widget.onSelect,
            ),
          _familyDetails(l10n),
        ],
      ),
    );
  }

  Widget _familyDetails(AppLocalizations l10n) {
    final details = widget.details;
    final rows = {
      l10n.familyField: blankToNull(details?.name) == null
          ? null
          : localizedText(context, details!.name),
      l10n.kulSurname: details?.kul,
      l10n.gotra: details?.gotra,
      l10n.nativeVillage: details?.location,
    };
    return SectionCard(
      title: l10n.familyDetailsTitle,
      borderColor: Brand.goldBorder,
      children: [
        for (final MapEntry(:key, :value) in rows.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    key,
                    style: const TextStyle(fontSize: 13, color: Brand.muted),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: Text(
                    blankToNull(value) ?? '—',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Brand.navy,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: _openExport,
              icon: const Icon(Icons.print_rounded, size: 18),
              label: Text(l10n.printSavePdf),
            ),
            OutlinedButton.icon(
              onPressed: widget.onEdit,
              icon: const Icon(Icons.edit_rounded, size: 18),
              label: Text(l10n.editDetails),
            ),
          ],
        ),
      ],
    );
  }
}

class _GenerationCard extends StatelessWidget {
  const _GenerationCard({
    required this.generation,
    required this.members,
    required this.expanded,
    required this.onToggle,
    required this.onSelect,
  });

  final int? generation;
  final List<Person> members;
  final bool expanded;
  final ValueChanged<bool> onToggle;
  final ValueChanged<Person> onSelect;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      boxShadow: Brand.cardShadow,
    ),
    child: Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Brand.mintBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: expanded,
            child: Material(
              color: const Color(0xFFEAF1DD),
              child: InkWell(
                onTap: () => onToggle(!expanded),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.groups, color: Brand.tealDeep),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${generation == null ? AppLocalizations.of(context).unlinkedMembers : AppLocalizations.of(context).generationN(generation!)}'
                          ' (${members.length})',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Brand.tealDeep,
                          ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: expanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 220),
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Brand.tealDeep,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: expanded
                ? Column(
                    children: [
                      for (final (i, p) in members.indexed) ...[
                        if (i > 0)
                          const Divider(
                            height: 1,
                            indent: 14,
                            endIndent: 14,
                            color: Brand.mintBorder,
                          ),
                        _MemberRow(person: p, onTap: () => onSelect(p)),
                      ],
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    ),
  );
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.person, required this.onTap});

  final Person person;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final identity = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        PersonName(
          person,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: Brand.navy,
          ),
        ),
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [RelationPill(person), if (person.isSelf) const YouBadge()],
        ),
      ],
    );
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
        child: Row(
          children: [
            PersonAvatar(person, radius: 26),
            const SizedBox(width: 12),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Beside the name when there is room, otherwise below it.
                  final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
                  if (!BirthFacts.any(person)) return identity;
                  if (constraints.maxWidth < 200 * scale) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [identity, BirthFacts(person)],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(flex: 5, child: identity),
                      Container(
                        width: 1,
                        height: 44,
                        margin: const EdgeInsets.symmetric(horizontal: 9),
                        color: Brand.mintBorder,
                      ),
                      Expanded(
                        flex: 4,
                        child: BirthFacts(person, vertical: true),
                      ),
                    ],
                  );
                },
              ),
            ),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left_rounded
                  : Icons.chevron_right_rounded,
              color: Brand.navy,
            ),
          ],
        ),
      ),
    );
  }
}
