import 'package:flutter/material.dart';

import '../core/json.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/admin_models.dart';
import '../models/enums.dart';
import '../models/person.dart';
import 'common.dart';

/// Read-only member inspection sheet for administrators, shared between
/// [AdminHierarchyGraphScreen] and [AdminTotalMembersScreen].
class AdminMemberDetailsSheet extends StatefulWidget {
  const AdminMemberDetailsSheet({
    super.key,
    required this.initialPerson,
    required this.people,
    this.hierarchy,
    this.onPersonSelected,
    this.onViewGraph,
  });

  final Person initialPerson;
  final List<Person> people;
  final AdminHierarchy? hierarchy;
  final ValueChanged<String>? onPersonSelected;
  final VoidCallback? onViewGraph;

  @override
  State<AdminMemberDetailsSheet> createState() =>
      _AdminMemberDetailsSheetState();
}

class _AdminMemberDetailsSheetState extends State<AdminMemberDetailsSheet> {
  late Person _person = widget.initialPerson;
  late final Map<String, Person> _byId = {
    for (final p in widget.people) p.id: p,
  };

  void _selectPerson(Person next) {
    setState(() => _person = next);
    widget.onPersonSelected?.call(next.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final parents = [
      for (final link in _person.parents)
        if (_byId[link.personId] case final p?)
          (p, parentTypeLabel(link.type, l10n)),
    ];
    final spouses = [
      for (final id in _person.spouses)
        if (_byId[id] case final s?) (s, l10n.spouse),
    ];
    final children = [
      for (final p in widget.people)
        if (p.parents.any((link) => link.personId == _person.id))
          (
            p,
            switch (p.gender) {
              Gender.male => l10n.son,
              Gender.female => l10n.daughter,
              _ => l10n.child,
            },
          ),
    ];

    final dob = displayDate(_person.dateOfBirth);
    final death = displayDate(_person.deathDate);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(18, 12, 10, 14),
            decoration: const BoxDecoration(gradient: Brand.headerGradient),
            child: Column(
              children: [
                Container(
                  width: 38,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                Row(
                  children: [
                    PersonAvatar(
                      _person,
                      radius: 26,
                      borderColor: Brand.gold,
                      borderWidth: 2,
                      isSelfOverride: false,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _person.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: Brand.headingFont,
                              fontFamilyFallback: Brand.fontFallbacks,
                              fontSize: 17.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              _SheetTag(
                                label: _person.generation == null
                                    ? l10n.unlinked
                                    : l10n.generationN(_person.generation!),
                                bg: Colors.white.withValues(alpha: 0.16),
                                fg: Colors.white,
                              ),
                              LifeStatusBadge(
                                isAlive: _person.isAlive,
                                compact: true,
                              ),
                              _SheetTag(
                                label: genderLabel(_person.gender, l10n),
                                bg: Brand.goldBright,
                                fg: Brand.tealDeep,
                              ),
                              if (widget.hierarchy != null)
                                _SheetTag(
                                  label: widget.hierarchy!.displayName,
                                  bg: Brand.softGreen,
                                  fg: Brand.emeraldDeep,
                                ),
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
              key: ValueKey(_person.id),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.onViewGraph != null) ...[
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onViewGraph!.call();
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Brand.emerald,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 44),
                      ),
                      icon: const Icon(Icons.account_tree_outlined, size: 18),
                      label: const Text('View Hierarchy Graph'),
                    ),
                    const SizedBox(height: 12),
                  ],
                  SectionCard(
                    title: l10n.profileInformation,
                    children: [
                      if (widget.hierarchy != null)
                        _infoRow(
                          Icons.account_tree_outlined,
                          'Hierarchy',
                          widget.hierarchy!.displayName,
                        ),
                      _infoRow(
                        Icons.diversity_3_outlined,
                        'Relationship',
                        relationLabel(_person, l10n),
                      ),
                      _infoRow(
                        Icons.wc_rounded,
                        l10n.genderHeading,
                        genderLabel(_person.gender, l10n),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              _person.isAlive
                                  ? Icons.favorite_outline_rounded
                                  : Icons.event_note_outlined,
                              size: 16,
                              color: Brand.emeraldDark,
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 112,
                              child: Text(
                                l10n.lifeStatusLabel,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Brand.slate500,
                                ),
                              ),
                            ),
                            LifeStatusBadge(
                              isAlive: _person.isAlive,
                              light: true,
                            ),
                          ],
                        ),
                      ),
                      if (dob != null)
                        _infoRow(
                          Icons.calendar_today_outlined,
                          l10n.dateOfBirth,
                          dob,
                        ),
                      if (_person.ageYears() case final age?)
                        _infoRow(
                          Icons.cake_outlined,
                          _person.isAlive
                              ? l10n.ageLabel
                              : l10n.ageAtDeathLabel,
                          l10n.yearsCount(age),
                        ),
                      if (death != null)
                        _infoRow(
                          Icons.event_note_outlined,
                          l10n.deathDate,
                          death,
                        )
                      else if (_person.isDeceased)
                        _infoRow(
                          Icons.event_note_outlined,
                          l10n.deathDate,
                          l10n.unknown,
                        ),
                      if (_person.birthplace.isNotEmpty)
                        _infoRow(
                          Icons.location_on_outlined,
                          l10n.birthplace,
                          _person.birthplace,
                        ),
                      if (_person.currentPlace.isNotEmpty)
                        _infoRow(
                          Icons.location_city_outlined,
                          l10n.currentPlace,
                          _person.currentPlace,
                        ),
                      if ((_person.isAlive || _person.contactNumber.isNotEmpty) &&
                          _person.contactNumber.isNotEmpty)
                        _infoRow(
                          Icons.phone_outlined,
                          l10n.contactNumber,
                          _person.contactNumber,
                        ),
                      if (_person.email.isNotEmpty)
                        _infoRow(
                          Icons.email_outlined,
                          l10n.emailLabel,
                          _person.email,
                        ),
                      if (_person.currentAddress.isNotEmpty)
                        _infoRow(
                          Icons.home_outlined,
                          _person.isAlive
                              ? l10n.currentAddress
                              : l10n.lastKnownAddressLabel,
                          _person.currentAddress,
                        ),
                      if (_person.maidenName.isNotEmpty)
                        _infoRow(
                          Icons.badge_outlined,
                          l10n.maidenName,
                          _person.maidenName,
                        ),
                      if (_person.notes.isNotEmpty)
                        _infoRow(Icons.notes_rounded, l10n.notes, _person.notes),
                    ],
                  ),
                  if (parents.isNotEmpty ||
                      spouses.isNotEmpty ||
                      children.isNotEmpty)
                    SectionCard(
                      title: l10n.relationshipsHeading,
                      children: [
                        if (parents.isNotEmpty)
                          _relGroup(l10n.parents, parents),
                        if (spouses.isNotEmpty)
                          _relGroup(l10n.spouses, spouses),
                        if (children.isNotEmpty)
                          _relGroup(l10n.children, children),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 17, color: Brand.emeraldDark),
          const SizedBox(width: 8),
          SizedBox(
            width: 108,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Brand.slate500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: Brand.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _relGroup(String heading, List<(Person, String)> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Brand.emeraldDeep,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (member, tag) in items)
                ActionChip(
                  avatar: PersonAvatar(
                    member,
                    radius: 12,
                    isSelfOverride: false,
                  ),
                  label: Text('${member.displayName} ($tag)'),
                  backgroundColor: Brand.softGreen,
                  side: const BorderSide(color: Brand.mintBorder),
                  onPressed: () => _selectPerson(member),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SheetTag extends StatelessWidget {
  const _SheetTag({required this.label, required this.bg, required this.fg});

  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}
