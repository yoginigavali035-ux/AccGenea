import 'dart:math' as math;
import 'dart:ui';

import '../models/person.dart';

/// Card footprint used by the 2D Family Tree diagram.
const nodeSize = Size(242, 116);

/// Horizontal spacing between married spouses (hosts the gold heart badge).
const spouseGap = 46.0;

/// Horizontal spacing between separate family units in the same generation.
const _unitGap = 32.0;

/// Vertical pitch between consecutive generation rows (leaves space for parent
/// couple bracket, centered generation banner pill, and child branch bus).
const _rowHeight = 250.0;

/// Top padding above Generation 1 cards (hosts the Gen 1 banner pill).
const treeTopPadding = 66.0;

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
  const TreeLayout(
    this.positions,
    this.size, [
    this.rows = const [],
    this.spousePairs = const [],
  ]);

  /// Top-left corner of each person's card.
  final Map<String, Offset> positions;
  final Size size;
  final List<TreeRow> rows;

  /// Explicit spouse pairs present in the visible tree (sorted [leftId, rightId]).
  final List<(String, String)> spousePairs;
}

/// Resolves the logged-in user's [Person.id] strictly from authenticated user /
/// tree metadata without falling back to names, initials, or hardcoded IDs.
///
/// When both [authRootPersonId] and [treeRootPersonId] are omitted (`null`),
/// falls back to the backend-provided [Person.isSelf] flag for standalone use.
String? resolveCurrentUserPersonId(
  List<Person> people, {
  String? authRootPersonId,
  String? treeRootPersonId,
}) {
  final hasExplicitContext =
      authRootPersonId != null || treeRootPersonId != null;
  if (hasExplicitContext) {
    final targetId = (authRootPersonId != null && authRootPersonId.isNotEmpty)
        ? authRootPersonId
        : (treeRootPersonId != null && treeRootPersonId.isNotEmpty
              ? treeRootPersonId
              : null);
    if (targetId == null) return null;
    for (final p in people) {
      if (p.id == targetId) return p.id;
    }
    return null;
  }
  for (final p in people) {
    if (p.isSelf) return p.id;
  }
  return null;
}

/// Symmetric explicit spouse adjacency strictly from saved `person.spouses` IDs.
/// Never infers spouses from card proximity or shared children.
Map<String, List<String>> explicitSpouseMap(List<Person> people) {
  final visibleIds = {for (final p in people) p.id};
  final map = <String, List<String>>{for (final p in people) p.id: <String>[]};
  void addLink(String a, String b) {
    if (a == b || !visibleIds.contains(a) || !visibleIds.contains(b)) return;
    final list = map[a]!;
    if (!list.contains(b)) list.add(b);
  }

  for (final p in people) {
    for (final sId in p.spouses) {
      addLink(p.id, sId);
      addLink(sId, p.id);
    }
  }
  return map;
}

/// One row per generation (oldest at top, unlinked members at the bottom).
///
/// Married couples (`person.spouses`) stay side by side. Multiple generations are
/// ordered hierarchically with intra-couple orientation flipping and gentle
/// constraint centering so branches sit below their actual parents without
/// crossing lines.
TreeLayout layoutTree(List<Person> people) {
  if (people.isEmpty) {
    return const TreeLayout({}, Size.zero, [], []);
  }

  final byId = {for (final p in people) p.id: p};
  final visibleIds = byId.keys.toSet();
  final spousesOf = explicitSpouseMap(people);
  final children = <String, List<String>>{};
  for (final p in people) {
    for (final link in p.parents) {
      if (visibleIds.contains(link.personId)) {
        children.putIfAbsent(link.personId, () => []).add(p.id);
      }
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

  // Group each generation into connected spouse components only.
  final units = [
    for (final key in keys) _buildSpouseUnits(rows[key]!, byId, spousesOf),
  ];

  // Initial x coordinates centered at 0 per row.
  final x = <String, double>{};
  for (final row in units) {
    _placeRowCompact(row, x);
  }

  double? avgX(Iterable<String> ids) {
    final vals = [for (final id in ids) ?x[id]];
    if (vals.isEmpty) return null;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  // Flip members inside a 2-spouse unit so the spouse whose parents sit on
  // the left takes the left slot and the other takes the right slot.
  void orientUnits(
    List<List<Person>> row,
    Iterable<String> Function(Person) anchors,
  ) {
    for (final unit in row) {
      if (unit.length == 2) {
        final a = unit[0];
        final b = unit[1];
        final aX = avgX(anchors(a));
        final bX = avgX(anchors(b));
        var shouldSwap = false;
        if (aX != null && bX != null) {
          shouldSwap = aX > bX + 1;
        } else if (aX == null && bX != null) {
          // Only b has anchors in adjacent row: orient b toward center/anchor side.
          final unitCenter = (x[a.id]! + x[b.id]!) / 2;
          shouldSwap = bX < unitCenter;
        } else if (aX != null && bX == null) {
          final unitCenter = (x[a.id]! + x[b.id]!) / 2;
          shouldSwap = aX > unitCenter;
        }
        if (shouldSwap) {
          unit[0] = b;
          unit[1] = a;
        }
      } else if (unit.length >= 3) {
        // Keep a multi-spouse hub person between their spouses so horizontal
        // spouse connectors connect cleanly where possible.
        unit.sort((a, b) {
          final degCmp = (spousesOf[b.id]?.length ?? 0).compareTo(
            spousesOf[a.id]?.length ?? 0,
          );
          if (degCmp != 0) return degCmp;
          final aX = avgX(anchors(a)) ?? x[a.id] ?? 0;
          final bX = avgX(anchors(b)) ?? x[b.id] ?? 0;
          return aX.compareTo(bX);
        });
        if (unit.length == 3 &&
            (spousesOf[unit[0].id]?.length ?? 0) >= 2 &&
            spousesOf[unit[0].id]!.contains(unit[1].id) &&
            spousesOf[unit[0].id]!.contains(unit[2].id)) {
          final hub = unit.removeAt(0);
          unit.insert(1, hub);
        }
      }
    }
  }

  double? unitTargetCenter(
    List<Person> unit,
    Iterable<String> Function(Person) primary,
    Iterable<String> Function(Person) secondary,
  ) {
    final pVals = [
      for (final p in unit)
        for (final id in primary(p)) ?x[id],
    ];
    if (pVals.isNotEmpty) {
      return pVals.reduce((a, b) => a + b) / pVals.length;
    }
    final sVals = [
      for (final p in unit)
        for (final id in secondary(p)) ?x[id],
    ];
    if (sVals.isNotEmpty) {
      return sVals.reduce((a, b) => a + b) / sVals.length;
    }
    return null;
  }

  void relaxPass(
    Iterable<List<List<Person>>> order,
    Iterable<String> Function(Person) primary,
    Iterable<String> Function(Person) secondary,
  ) {
    for (final row in order) {
      orientUnits(row, primary);
      final ranked = [
        for (final (i, unit) in row.indexed)
          (
            unit,
            unitTargetCenter(unit, primary, secondary) ??
                avgX([for (final p in unit) p.id])!,
            i,
          ),
      ]..sort((a, b) {
          final cmp = a.$2.compareTo(b.$2);
          return cmp != 0 ? cmp : a.$3.compareTo(b.$3);
        });
      row.setAll(0, [for (final r in ranked) r.$1]);
      _placeRowNearTargets(row, ranked.map((e) => e.$2).toList(), x);
    }
  }

  Iterable<String> parentsOf(Person p) =>
      p.parents.map((l) => l.personId).where(visibleIds.contains);
  Iterable<String> childrenOf(Person p) => children[p.id] ?? const [];

  // Two full sweeps (top-down -> bottom-up -> top-down -> bottom-up) converge
  // cleanly for multi-branch families like Rami+Ram -> Ramdas+Narmada /
  // Vitthal+Tara -> Raju+Shital -> Ramesh.
  relaxPass(units, parentsOf, childrenOf);
  relaxPass(units.reversed, childrenOf, parentsOf);
  relaxPass(units, parentsOf, childrenOf);
  relaxPass(units.reversed, childrenOf, parentsOf);

  // Ensure every unit in the top row also ends up well-aligned to its children.
  if (units.length > 1) {
    relaxPass([units.first], childrenOf, parentsOf);
    relaxPass(units.skip(1), parentsOf, childrenOf);
  }

  final minX = x.values.fold(double.infinity, math.min);
  final maxX = x.values.fold(double.negativeInfinity, math.max);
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

  final drawnPairs = <String>{};
  final spousePairs = <(String, String)>[];
  for (final p in people) {
    final pPos = positions[p.id];
    if (pPos == null) continue;
    for (final sId in spousesOf[p.id] ?? const <String>[]) {
      final sPos = positions[sId];
      if (sPos == null) continue;
      final key = p.id.compareTo(sId) < 0 ? '${p.id}:$sId' : '$sId:${p.id}';
      if (!drawnPairs.add(key)) continue;
      final (String, String) ordered = pPos.dx <= sPos.dx
          ? (p.id, sId)
          : (sId, p.id);
      spousePairs.add(ordered);
    }
  }

  return TreeLayout(
    positions,
    Size(
      math.max(0.0, maxX - minX) + nodeSize.width,
      treeTopPadding +
          math.max(0, units.length - 1) * _rowHeight +
          nodeSize.height,
    ),
    rowInfos,
    spousePairs,
  );
}

List<List<Person>> _buildSpouseUnits(
  List<Person> row,
  Map<String, Person> byId,
  Map<String, List<String>> spousesOf,
) {
  final inRow = {for (final p in row) p.id};
  final placed = <String>{};
  final units = <List<Person>>[];
  for (final person in row) {
    if (!placed.add(person.id)) continue;
    final unit = [person];
    for (var i = 0; i < unit.length; i++) {
      for (final id in spousesOf[unit[i].id] ?? const []) {
        if (inRow.contains(id) && placed.add(id)) {
          unit.add(byId[id]!);
        }
      }
    }
    units.add(unit);
  }
  return units;
}

double _unitSpanWidth(int count) =>
    count * nodeSize.width + math.max(0, count - 1) * spouseGap;

void _placeRowCompact(List<List<Person>> row, Map<String, double> x) {
  var cursor = 0.0;
  for (final unit in row) {
    for (var i = 0; i < unit.length; i++) {
      x[unit[i].id] = cursor;
      if (i + 1 < unit.length) {
        cursor += nodeSize.width + spouseGap;
      } else {
        cursor += nodeSize.width;
      }
    }
    cursor += _unitGap;
  }
  final totalWidth = math.max(0.0, cursor - _unitGap);
  final shift = totalWidth / 2;
  for (final unit in row) {
    for (final p in unit) {
      x[p.id] = x[p.id]! - shift;
    }
  }
}

void _placeRowNearTargets(
  List<List<Person>> row,
  List<double> targetCenters,
  Map<String, double> x,
) {
  if (row.isEmpty) return;
  if (row.length == 1) {
    final unit = row.single;
    final span = _unitSpanWidth(unit.length);
    var left = targetCenters.single - span / 2;
    for (var i = 0; i < unit.length; i++) {
      x[unit[i].id] = left + i * (nodeSize.width + spouseGap);
    }
    return;
  }

  final spans = [for (final u in row) _unitSpanWidth(u.length)];
  final lefts = <double>[
    for (var i = 0; i < row.length; i++) targetCenters[i] - spans[i] / 2,
  ];

  // Forward pass: push overlapping units rightwards keeping _unitGap.
  for (var i = 1; i < row.length; i++) {
    final minLeft = lefts[i - 1] + spans[i - 1] + _unitGap;
    if (lefts[i] < minLeft) {
      lefts[i] = minLeft;
    }
  }

  // Backward nudge toward target centers without creating overlaps, so the
  // left unit doesn't drift off-center when right neighbors pushed forward.
  for (var i = row.length - 1; i >= 0; i--) {
    final desiredLeft = targetCenters[i] - spans[i] / 2;
    final minAllowed = i == 0
        ? double.negativeInfinity
        : lefts[i - 1] + spans[i - 1] + _unitGap;
    final maxAllowed = i == row.length - 1
        ? double.infinity
        : lefts[i + 1] - spans[i] - _unitGap;
    lefts[i] = desiredLeft.clamp(minAllowed, maxAllowed);
  }

  // Re-center whole row if average shifted far from 0 when all targets are 0.
  for (var i = 0; i < row.length; i++) {
    final unit = row[i];
    for (var j = 0; j < unit.length; j++) {
      x[unit[j].id] = lefts[i] + j * (nodeSize.width + spouseGap);
    }
  }
}
