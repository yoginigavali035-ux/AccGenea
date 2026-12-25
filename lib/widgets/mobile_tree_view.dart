import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import '../state/tree_controller.dart';
import 'brand_art.dart';
import 'common.dart';
import 'family_sections.dart';

const _cardGap = 18.0;
const _stemHeight = 18.0;

/// The family tree for phones: one section per generation, scrolled
/// vertically at normal text size.
///
/// Every line stands for a recorded link. A bracket under a couple leads to
/// their children, and a child's card hangs from the bracket of its own
/// parents. When a direct line would have to cross other families, both ends
/// are labelled instead.
class MobileTreeView extends StatelessWidget {
  const MobileTreeView({
    super.key,
    required this.people,
    required this.onSelect,
    this.selectedPersonId,
    this.onRefresh,
  });

  final List<Person> people;
  final ValueChanged<Person> onSelect;
  final String? selectedPersonId;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    if (people.isEmpty) return const _EmptyTree();
    // Relatives are looked up in the whole tree, not just the shown generation.
    final tree = context.watch<TreeController>();
    final sections = buildFamilySections(people, tree.childrenOf);
    final list = LayoutBuilder(
      builder: (context, constraints) {
        final width = math.min(constraints.maxWidth - 20, 640.0);
        final side = (constraints.maxWidth - width) / 2;
        final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
        return ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(side, 12, side, 24),
          itemCount: sections.length,
          itemBuilder: (_, i) => _Section(
            section: sections[i],
            tree: tree,
            metrics: _Metrics(width, textScale),
            first: i == 0,
            selectedPersonId: selectedPersonId,
            onSelect: onSelect,
          ),
        );
      },
    );
    return onRefresh == null
        ? list
        : RefreshIndicator(
            color: Brand.emerald,
            onRefresh: onRefresh!,
            child: list,
          );
  }
}

class _EmptyTree extends StatelessWidget {
  const _EmptyTree();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const AssetIcon('family_illustration', width: 240, height: 144),
            const SizedBox(height: 12),
            Text(
              l10n.noFamilyMembersYet,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Brand.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// How many cards fit beside each other at a readable size.
class _Metrics {
  _Metrics(this.width, this.textScale)
    : columns = cardWidth(width, 2) >= 124 * textScale ? 2 : 1,
      fitsThree = cardWidth(width, 3) >= 92 * textScale;

  final double width;
  final double textScale;
  final int columns;

  /// Three small cards, for the odd one out of a family.
  final bool fitsThree;

  static double cardWidth(double width, int columns) =>
      (width - (columns - 1) * _cardGap) / columns;

  /// Cards with room for the avatar beside the name.
  bool isWide(double cardWidth) => cardWidth >= 148 * textScale;
}

class _Section extends StatelessWidget {
  const _Section({
    required this.section,
    required this.tree,
    required this.metrics,
    required this.first,
    required this.selectedPersonId,
    required this.onSelect,
  });

  final GenerationSection section;
  final TreeController tree;
  final _Metrics metrics;
  final bool first;
  final String? selectedPersonId;
  final ValueChanged<Person> onSelect;

  String _names(BuildContext context, Iterable<String> ids) => [
    for (final id in ids)
      if (tree.person(id) case final p?) localizedPersonName(context, p),
  ].join(' & ');

  /// As recorded on the first child, usually the father first.
  Iterable<String> _parentsInOrder(FamilyGroup group) => group.units
      .expand((unit) => unit)
      .firstWhere(group.isChild)
      .parents
      .map((link) => link.personId);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!first && !section.continuesPrevious) const SizedBox(height: 18),
        _GenerationHeading(section, decorated: first),
        for (final group in section.groups) ...[
          if (group.parentIds.isNotEmpty && !section.continuesPrevious)
            _GroupLabel(
              Icons.family_restroom,
              l10n.childrenOfNames(_names(context, _parentsInOrder(group))),
            )
          else if (group.parentIds.isEmpty && section.groups.length > 1)
            _GroupLabel(Icons.person_outline, l10n.parentsNotRecorded),
          ..._rows(context, l10n, group),
        ],
      ],
    );
  }

  List<Widget> _rows(
    BuildContext context,
    AppLocalizations l10n,
    FamilyGroup group,
  ) {
    final count = group.units.fold(0, (sum, unit) => sum + unit.length);
    final rows = _packRows(
      group.units,
      metrics.columns,
      first: count.isOdd && count > 1 && metrics.fitsThree ? 3 : null,
    );
    final lastChildRow = rows.lastIndexWhere((r) => r.any(group.isChild));
    // Children on several rows hang from a line along the left edge.
    final railed = rows.where((r) => r.any(group.isChild)).length > 1;
    final indent = railed ? 14.0 : 0.0;
    final usable = metrics.width - indent;

    // Couples that are visibly joined by a heart.
    final joined = <(String, String)>{
      for (final row in rows)
        for (var i = 0; i + 1 < row.length; i++)
          if (row[i].spouses.contains(row[i + 1].id)) ...{
            (row[i].id, row[i + 1].id),
            (row[i + 1].id, row[i].id),
          },
    };
    if (metrics.columns == 1) {
      for (var i = 0; i + 1 < rows.length; i++) {
        final (a, b) = (rows[i].single, rows[i + 1].single);
        if (a.spouses.contains(b.id)) {
          joined.addAll({(a.id, b.id), (b.id, a.id)});
        }
      }
    }

    return [
      for (final (i, row) in rows.indexed)
        _row(
          context,
          l10n,
          group,
          rows,
          i,
          row,
          usable,
          indent,
          railed,
          lastChildRow,
          joined,
        ),
    ];
  }

  Widget _row(
    BuildContext context,
    AppLocalizations l10n,
    FamilyGroup group,
    List<List<Person>> rows,
    int index,
    List<Person> row,
    double usable,
    double indent,
    bool railed,
    int lastChildRow,
    Set<(String, String)> joined,
  ) {
    final columns = metrics.columns;
    var cardWidth = (usable - (columns - 1) * _cardGap) / columns;
    if (row.length > columns) {
      cardWidth = _Metrics.cardWidth(usable, row.length);
    } else if (row.length == 1 && columns > 1) {
      cardWidth = math.min(usable, math.max(cardWidth, 220));
    }
    final total = row.length * cardWidth + (row.length - 1) * _cardGap;
    final left = indent + (usable - total) / 2;
    double center(int i) => left + i * (cardWidth + _cardGap) + cardWidth / 2;

    // A spouse on the previous row of a single-column layout.
    final belowSpouse =
        columns == 1 &&
        index > 0 &&
        joined.contains((rows[index - 1].last.id, row.first.id));

    final units = [
      for (final unit in group.units)
        if (row.contains(unit.last)) unit,
    ];

    bool married(FamilyUnit unit) =>
        unit.length == 2 && joined.contains((unit[0].id, unit[1].id));

    return CustomPaint(
      painter: _FamilyLinesPainter(
        top: _stemHeight,
        childCenters: [
          for (final (i, p) in row.indexed)
            if (group.isChild(p)) center(i),
        ],
        stemX: group.parentIds.isNotEmpty && index == 0
            ? metrics.width / 2
            : null,
        rail: railed && index <= lastChildRow,
        railEnds: index == lastChildRow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: _stemHeight,
            child: belowSpouse ? const Center(child: _Heart()) : null,
          ),
          Padding(
            padding: EdgeInsets.only(left: left),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, p) in row.indexed) ...[
                    if (i > 0)
                      SizedBox(
                        width: _cardGap,
                        child: joined.contains((row[i - 1].id, p.id))
                            ? _CoupleLink(
                                leadsDown:
                                    tree.childrenOf(p.id).isNotEmpty &&
                                    tree.childrenOf(row[i - 1].id).isNotEmpty,
                              )
                            : null,
                      ),
                    SizedBox(
                      width: cardWidth,
                      child: _MemberCard(
                        person: p,
                        wide: metrics.isWide(cardWidth),
                        selected: p.id == selectedPersonId,
                        notes: _notes(context, l10n, group, p, joined),
                        onTap: () => onSelect(p),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          for (final unit in units)
            if (identical(unit, section.soleParents))
              _ParentBracket(
                parents: [
                  for (final (i, p) in row.indexed)
                    if (unit.contains(p) && tree.childrenOf(p.id).isNotEmpty)
                      center(i),
                ],
                target: metrics.width / 2,
                married: married(unit),
              ),
          if (section.soleParents == null &&
              units.any((u) => u.any((p) => tree.childrenOf(p.id).isNotEmpty)))
            _childCounts(context, l10n, units, row, center, cardWidth, married),
        ],
      ),
    );
  }

  /// Links that the lines around this card do not show.
  List<String> _notes(
    BuildContext context,
    AppLocalizations l10n,
    FamilyGroup group,
    Person person,
    Set<(String, String)> joined,
  ) {
    final special = person.parents.any((l) => l.type != ParentType.biological);
    final spouses = _names(context, [
      for (final id in person.spouses)
        if (!joined.contains((person.id, id))) id,
    ]);
    return [
      if (person.parents.isNotEmpty && (special || !group.isChild(person)))
        l10n.parentsLabel([
          for (final link in person.parents)
            if (tree.person(link.personId) case final parent?)
              link.type == ParentType.biological
                  ? localizedPersonName(context, parent)
                  : '${localizedPersonName(context, parent)} (${parentTypeLabel(link.type, l10n)})',
        ].join(', ')),
      if (spouses.isNotEmpty) l10n.spouseLabel(spouses),
    ];
  }

  Widget _childCounts(
    BuildContext context,
    AppLocalizations l10n,
    List<FamilyUnit> units,
    List<Person> row,
    double Function(int) center,
    double cardWidth,
    bool Function(FamilyUnit) married,
  ) {
    final marks = <Widget>[];
    var cursor = 0.0;
    for (final unit in units) {
      final parents = [
        for (final p in unit)
          if (tree.childrenOf(p.id).isNotEmpty) p,
      ];
      if (parents.isEmpty) continue;
      final count = {
        for (final p in parents)
          for (final c in tree.childrenOf(p.id)) c.id,
      }.length;
      final onRow = [
        for (final (i, p) in row.indexed)
          if (unit.contains(p)) i,
      ];
      final from = center(onRow.first) - cardWidth / 2;
      final to = center(onRow.last) + cardWidth / 2;
      final drops = [
        for (final i in onRow)
          if (parents.contains(row[i])) center(i) - from,
      ];
      // Naming the parents is only needed when some are on another row.
      final complete = drops.length == parents.length;
      marks
        ..add(SizedBox(width: from - cursor))
        ..add(
          SizedBox(
            width: to - from,
            child: Column(
              children: [
                _ParentBracket(
                  parents: drops,
                  target: (to - from) / 2,
                  married: married(unit),
                ),
                TextPill(
                  complete
                      ? l10n.childCount(count)
                      : l10n.childOfParents(
                          count,
                          parents
                              .map((p) => localizedPersonName(context, p))
                              .join(' & '),
                        ),
                ),
              ],
            ),
          ),
        );
      cursor = to;
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: marks);
  }
}

/// Fills rows with whole families; a couple is never split when it fits.
///
/// The [first] row may hold more cards than the others.
List<List<Person>> _packRows(
  List<FamilyUnit> units,
  int columns, {
  int? first,
}) {
  final rows = <List<Person>>[];
  final waiting = [...units];
  while (waiting.isNotEmpty) {
    final space = rows.isEmpty ? first ?? columns : columns;
    final unit = waiting.removeAt(0);
    if (unit.length > space) {
      for (var i = 0; i < unit.length; i += columns) {
        rows.add(unit.sublist(i, math.min(i + columns, unit.length)));
      }
      continue;
    }
    final row = [...unit];
    while (row.length < space) {
      final next = waiting.indexWhere((u) => u.length <= space - row.length);
      if (next < 0) break;
      row.addAll(waiting.removeAt(next));
    }
    rows.add(row);
  }
  return rows;
}

final _linePaint = Paint()
  ..color = Brand.emerald
  ..style = PaintingStyle.stroke
  ..strokeWidth = 2
  ..strokeCap = StrokeCap.round;

void _dot(Canvas canvas, Offset at) =>
    canvas.drawCircle(at, 3, Paint()..color = Brand.gold);

/// Lines from the parents down to each child's card on one row.
class _FamilyLinesPainter extends CustomPainter {
  const _FamilyLinesPainter({
    required this.top,
    required this.childCenters,
    required this.stemX,
    required this.rail,
    required this.railEnds,
  });

  static const _railX = 4.0;

  final double top;
  final List<double> childCenters;

  /// Where the line from the parents arrives, on the first row.
  final double? stemX;
  final bool rail;
  final bool railEnds;

  @override
  void paint(Canvas canvas, Size size) {
    if (childCenters.isEmpty && !rail) return;
    final busY = top / 2;
    final stem = stemX;
    if (stem != null) {
      canvas.drawLine(Offset(stem, 0), Offset(stem, busY), _linePaint);
    }
    if (rail) {
      canvas.drawLine(
        Offset(_railX, stem == null ? 0 : busY),
        Offset(_railX, railEnds ? busY : size.height),
        _linePaint,
      );
    }
    if (childCenters.isEmpty) return;
    final xs = [...childCenters, ?stem, if (rail) _railX];
    canvas.drawLine(
      Offset(xs.reduce(math.min), busY),
      Offset(xs.reduce(math.max), busY),
      _linePaint,
    );
    for (final x in childCenters) {
      canvas.drawLine(Offset(x, busY), Offset(x, top), _linePaint);
      _dot(canvas, Offset(x, top - 3));
    }
  }

  @override
  bool shouldRepaint(_FamilyLinesPainter old) => true;
}

/// Joins the cards of a couple and leads down to their children.
class _ParentBracket extends StatelessWidget {
  const _ParentBracket({
    required this.parents,
    required this.target,
    required this.married,
  });

  /// Centers of the parents' cards.
  final List<double> parents;
  final double target;

  /// Whether a line comes down from a heart between them.
  final bool married;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(double.infinity, _stemHeight),
    painter: _BracketPainter(parents, target, married),
  );
}

class _BracketPainter extends CustomPainter {
  const _BracketPainter(this.parents, this.target, this.married);

  final List<double> parents;
  final double target;
  final bool married;

  @override
  void paint(Canvas canvas, Size size) {
    if (parents.isEmpty) return;
    final y = size.height / 2;
    const r = 7.0;
    for (final x in parents) {
      final distance = target - x;
      final path = Path()..moveTo(x, 0);
      if (distance.abs() < r) {
        path
          ..lineTo(x, y)
          ..lineTo(target, y);
      } else {
        path
          ..lineTo(x, y - r)
          ..quadraticBezierTo(x, y, x + r * distance.sign, y)
          ..lineTo(target, y);
      }
      canvas.drawPath(path, _linePaint);
    }
    // Meets the line that comes down from the heart.
    if (married && parents.length == 2) {
      final heart = (parents[0] + parents[1]) / 2;
      canvas.drawLine(Offset(heart, 0), Offset(heart, y), _linePaint);
    }
    canvas.drawLine(Offset(target, y), Offset(target, size.height), _linePaint);
    _dot(canvas, Offset(target, y));
  }

  @override
  bool shouldRepaint(_BracketPainter old) => true;
}

/// The heart between a couple, with a line down to the bracket of their
/// children.
class _CoupleLink extends StatelessWidget {
  const _CoupleLink({required this.leadsDown});

  final bool leadsDown;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Spacer(),
      const _Heart(),
      Expanded(
        child: leadsDown
            ? const VerticalDivider(
                width: 2,
                thickness: 2,
                color: Brand.emerald,
              )
            : const SizedBox.shrink(),
      ),
    ],
  );
}

/// Joins two married people.
class _Heart extends StatelessWidget {
  const _Heart();

  @override
  Widget build(BuildContext context) => AssetIcon(
    'spouse_heart',
    width: 18,
    label: AppLocalizations.of(context).marriedTo,
  );
}

class _GenerationHeading extends StatelessWidget {
  const _GenerationHeading(this.section, {required this.decorated});

  final GenerationSection section;
  final bool decorated;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final count = section.memberCount;
    final generation = section.generation;
    const rule = Expanded(
      child: Divider(color: Brand.goldBorder, thickness: 1, height: 1),
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (decorated) ...const [
          Positioned(left: -8, top: -6, child: LeafSprig(size: 44)),
          Positioned(
            right: -8,
            top: -6,
            child: LeafSprig(right: true, size: 44),
          ),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            children: [
              rule,
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: math.min(
                    MediaQuery.sizeOf(context).width - 120,
                    480,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFFDEDC0), Color(0xFFF8DC92)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Brand.goldBorder),
                  ),
                  child: Text.rich(
                    TextSpan(
                      text: generation == null
                          ? l10n.unlinkedMembers
                          : l10n.generationN(generation),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                      children: [
                        TextSpan(
                          text: '  •  ${l10n.memberCount(count)}',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12.5, color: Brand.navy),
                  ),
                ),
              ),
              rule,
            ],
          ),
        ),
      ],
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 16),
    child: Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: Brand.emeraldLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Brand.mintBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: Brand.emeraldDark),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Brand.emeraldDeep,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({
    required this.person,
    required this.wide,
    required this.selected,
    required this.notes,
    required this.onTap,
  });

  final Person person;
  final bool wide;
  final bool selected;
  final List<String> notes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final highlighted = person.isSelf || selected;
    final generation = person.generation;
    final avatar = Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: person.isSelf ? 9 : 0),
          child: PersonAvatar(person, radius: wide ? 25 : 23),
        ),
        if (person.isSelf) const YouBadge(),
      ],
    );
    final identity = Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 5,
      children: [
        PersonName(
          person,
          inline: true,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: Brand.navy,
            height: 1.2,
          ),
        ),
        RelationPill(person, fontSize: 10),
      ],
    );
    final facts = Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 5,
      runSpacing: 4,
      children: [
        TextPill(
          generation == null ? l10n.unlinked : l10n.genShort(generation),
          fontSize: 10,
        ),
        if (BirthFacts.any(person)) BirthFacts(person, compact: true),
      ],
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: highlighted
            ? const [
                BoxShadow(
                  color: Color(0x3307966E),
                  blurRadius: 14,
                  offset: Offset(0, 4),
                ),
              ]
            : Brand.cardShadow,
      ),
      child: Material(
        color: person.isSelf ? Brand.emeraldLight : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: highlighted ? Brand.emerald : Brand.mintBorder,
            width: highlighted ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                if (wide)
                  Row(
                    children: [
                      avatar,
                      const SizedBox(width: 6),
                      Expanded(child: identity),
                    ],
                  )
                else ...[
                  avatar,
                  identity,
                ],
                facts,
                for (final note in notes)
                  Text(
                    note,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Brand.emeraldDeep,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
