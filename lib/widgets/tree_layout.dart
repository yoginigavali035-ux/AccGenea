import 'dart:math' as math;
import 'dart:ui';

import '../models/person.dart';

const nodeSize = Size(166, 120);
const _spouseGap = 40.0;
const _gap = 22.0;
const _rowHeight = 226.0;
const treeTopPadding = 46.0;

class TreeRow {
  const TreeRow({
    required this.generation,
    required this.topY,
    required this.people,
  });

  final int? generation;
  final double topY;
  final List<Person> people;
}

class TreeLayout {
  const TreeLayout(this.positions, this.size, [this.rows = const []]);

  /// Top-left corner of each person's card.
  final Map<String, Offset> positions;
  final Size size;
  final List<TreeRow> rows;
}

/// One row per generation (oldest on top, unlinked members last). Couples stay
/// side by side, and rows are ordered so that families line up vertically.
TreeLayout layoutTree(List<Person> people) {
  if (people.isEmpty) {
    return const TreeLayout({}, Size.zero, []);
  }

  final byId = {for (final p in people) p.id: p};
  final children = <String, List<String>>{};
  for (final p in people) {
    for (final link in p.parents) {
      children.putIfAbsent(link.personId, () => []).add(p.id);
    }
  }

  final rows = <int?, List<Person>>{};
  for (final p in people) {
    rows.putIfAbsent(p.generation, () => []).add(p);
  }
  final keys = rows.keys.toList()
    ..sort((a, b) {
      if (a == null) return 1;
      if (b == null) return -1;
      return a.compareTo(b);
    });

  // Group each row into units of people connected by marriage.
  final units = [for (final key in keys) _couples(rows[key]!, byId)];
  final x = <String, double>{};
  for (final row in units) {
    _place(row, x);
  }

  void sortRows(
    Iterable<List<List<Person>>> order,
    Iterable<String> Function(Person) relatives,
  ) {
    for (final row in order) {
      double? center(List<Person> unit) {
        final xs = [
          for (final p in unit)
            for (final id in relatives(p)) ?x[id],
        ];
        if (xs.isEmpty) return null;
        return xs.reduce((a, b) => a + b) / xs.length;
      }

      final ranked =
          [
            for (final (i, unit) in row.indexed)
              (unit, center(unit) ?? x[unit.first.id]!, i),
          ]..sort((a, b) {
            final byCenter = a.$2.compareTo(b.$2);
            return byCenter != 0 ? byCenter : a.$3.compareTo(b.$3);
          });
      row.setAll(0, [for (final r in ranked) r.$1]);
      _place(row, x);
    }
  }

  Iterable<String> parentsOf(Person p) => p.parents.map((l) => l.personId);
  Iterable<String> childrenOf(Person p) => children[p.id] ?? const [];
  sortRows(units, parentsOf);
  sortRows(units.reversed, childrenOf);
  sortRows(units, parentsOf);

  final minX = x.values.fold(0.0, math.min);
  final maxX = x.values.fold(0.0, math.max);
  final positions = <String, Offset>{};
  final rowInfos = <TreeRow>[];

  for (final (i, row) in units.indexed) {
    final topY = treeTopPadding + i * _rowHeight;
    final rowPeople = <Person>[];
    for (final unit in row) {
      for (final p in unit) {
        positions[p.id] = Offset(x[p.id]! - minX, topY);
        rowPeople.add(p);
      }
    }
    rowInfos.add(TreeRow(generation: keys[i], topY: topY, people: rowPeople));
  }

  return TreeLayout(
    positions,
    Size(
      maxX - minX + nodeSize.width,
      treeTopPadding +
          math.max(0, units.length - 1) * _rowHeight +
          nodeSize.height,
    ),
    rowInfos,
  );
}

List<List<Person>> _couples(List<Person> row, Map<String, Person> byId) {
  final inRow = {for (final p in row) p.id};
  final placed = <String>{};
  final units = <List<Person>>[];
  for (final person in row) {
    if (!placed.add(person.id)) continue;
    final unit = [person];
    for (var i = 0; i < unit.length; i++) {
      for (final id in unit[i].spouses) {
        if (inRow.contains(id) && placed.add(id)) unit.add(byId[id]!);
      }
    }
    units.add(unit);
  }
  return units;
}

/// Assigns x positions to a row, centred around zero.
void _place(List<List<Person>> row, Map<String, double> x) {
  var cursor = 0.0;
  for (final unit in row) {
    for (final p in unit) {
      x[p.id] = cursor;
      cursor += nodeSize.width + _spouseGap;
    }
    cursor += _gap - _spouseGap;
  }
  final width = cursor - _gap;
  for (final unit in row) {
    for (final p in unit) {
      x[p.id] = x[p.id]! - width / 2;
    }
  }
}
