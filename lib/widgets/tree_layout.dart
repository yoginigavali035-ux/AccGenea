import 'dart:math' as math;
import 'dart:ui';

import '../models/person.dart';
import '../state/tree_layout_controller.dart';

/// Card footprint used by the Classic 2D Family Tree diagram.
const nodeSize = Size(248, 134);

/// Card footprint used by the Horizontal Family Tree diagram.
const horizontalNodeSize = Size(240, 128);

/// Card footprint used by the Radial Family Tree diagram.
const radialNodeSize = Size(196, 106);

/// Card footprint used by the Compact Hierarchy diagram.
const compactNodeSize = Size(182, 98);

/// Card footprint used by the Generation Card Tree diagram.
const generationCardNodeSize = Size(210, 174);

/// Horizontal spacing between married spouses in Classic (hosts the gold heart).
const spouseGap = 46.0;

/// Horizontal spacing between married spouses in Compact.
const compactSpouseGap = 32.0;

/// Horizontal spacing between married spouses in Generation Card Tree.
const generationCardSpouseGap = 40.0;

/// Vertical spacing between stacked spouses in Horizontal.
const horizontalSpouseGap = 42.0;

/// Horizontal spacing between separate family units in the same generation.
const _unitGap = 22.0;

/// Vertical pitch between consecutive generation rows in Classic.
const _rowHeight = 226.0;

/// Top padding above Generation 1 cards in Classic (hosts Gen 1 banner pill).
const treeTopPadding = 56.0;

/// Top padding above cards in Horizontal (hosts generation column headers).
const horizontalTopPadding = 48.0;

/// Horizontal pitch between consecutive generation columns in Horizontal.
const horizontalColumnPitch = 324.0;

/// Top padding above Generation 1 cards in Compact.
const compactTopPadding = 44.0;

/// Top padding above Generation 1 cards in Generation Card Tree.
const generationCardTopPadding = 60.0;

class TreeRow {
  const TreeRow({
    required this.generation,
    required this.topY,
    required this.people,
    this.showBanner = true,
  });

  final int? generation;
  final double topY;
  final List<Person> people;
  final bool showBanner;
}

class TreeColumn {
  const TreeColumn({
    required this.generation,
    required this.leftX,
    required this.people,
    this.showBanner = true,
  });

  final int? generation;
  final double leftX;
  final List<Person> people;
  final bool showBanner;
}

class TreeLayout {
  const TreeLayout(
    this.positions,
    this.size, [
    this.rows = const [],
    this.spousePairs = const [],
    this.columns = const [],
    this.cardSize = nodeSize,
    this.mode = TreeLayoutMode.classic,
    this.radialCenterId,
    this.radialCenter,
    this.ringRadii = const [],
  ]);

  /// Top-left corner of each person's card.
  final Map<String, Offset> positions;
  final Size size;
  final List<TreeRow> rows;

  /// Explicit spouse pairs present in the visible tree (sorted [first, second]).
  final List<(String, String)> spousePairs;

  /// Generation columns used by [TreeLayoutMode.horizontal].
  final List<TreeColumn> columns;

  /// Card footprint used by this layout.
  final Size cardSize;

  final TreeLayoutMode mode;

  /// Center person ID when [mode] == [TreeLayoutMode.radial].
  final String? radialCenterId;

  /// Center point (middle of center person's card) in [TreeLayoutMode.radial].
  final Offset? radialCenter;

  /// Concentric ring radii around [radialCenter] in [TreeLayoutMode.radial].
  final List<double> ringRadii;
}

/// Shared relationship graph built strictly from saved [Person.parents] and
/// [Person.spouses] links among visible people. Never infers relationships
/// from card proximity, names, or gender.
class FamilyGraph {
  FamilyGraph(this.people)
    : byId = {for (final p in people) p.id: p},
      visibleIds = {for (final p in people) p.id},
      spousesOf = explicitSpouseMap(people) {
    for (final p in people) {
      final visibleParents = <ParentLink>[
        for (final link in p.parents)
          if (visibleIds.contains(link.personId)) link,
      ];
      parentsOf[p.id] = visibleParents;
      for (final link in visibleParents) {
        childrenOf.putIfAbsent(link.personId, () => []).add(p.id);
      }
      byGeneration.putIfAbsent(p.generation, () => []).add(p);
    }

    sortedGenerationKeys = byGeneration.keys.toList()
      ..sort((a, b) {
        if (a == null) return 1;
        if (b == null) return -1;
        return a.compareTo(b);
      });
  }

  final List<Person> people;
  final Map<String, Person> byId;
  final Set<String> visibleIds;
  final Map<String, List<String>> spousesOf;
  final Map<String, List<ParentLink>> parentsOf = {};
  final Map<String, List<String>> childrenOf = {};
  final Map<int?, List<Person>> byGeneration = {};
  late final List<int?> sortedGenerationKeys;

  /// IDs of visible siblings sharing at least one visible parent with [id].
  List<String> siblingsOf(String id) {
    final pLinks = parentsOf[id] ?? const <ParentLink>[];
    if (pLinks.isEmpty) return const [];
    final parentIds = {for (final l in pLinks) l.personId};
    final result = <String>[];
    final seen = <String>{id};
    for (final p in people) {
      if (seen.contains(p.id)) continue;
      final sharesParent = (parentsOf[p.id] ?? const <ParentLink>[]).any(
        (l) => parentIds.contains(l.personId),
      );
      if (sharesParent) {
        seen.add(p.id);
        result.add(p.id);
      }
    }
    return result;
  }

  /// Deduplicated explicit spouse pairs ordered using [positions] on [primaryAxis].
  List<(String, String)> orderedSpousePairs(
    Map<String, Offset> positions, {
    bool vertical = false,
  }) {
    final drawnPairs = <String>{};
    final pairs = <(String, String)>[];
    for (final p in people) {
      final pPos = positions[p.id];
      if (pPos == null) continue;
      for (final sId in spousesOf[p.id] ?? const <String>[]) {
        final sPos = positions[sId];
        if (sPos == null) continue;
        final key = p.id.compareTo(sId) < 0 ? '${p.id}:$sId' : '$sId:${p.id}';
        if (!drawnPairs.add(key)) continue;
        final firstIsP = vertical ? pPos.dy <= sPos.dy : pPos.dx <= sPos.dx;
        pairs.add(firstIsP ? (p.id, sId) : (sId, p.id));
      }
    }
    return pairs;
  }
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

/// Resolves missing `generation` values from recorded `parents` and `spouses`
/// links using BFS (`parent = -1 gen`, `child = +1 gen`, `spouse = 0 gen`, with
/// Generation 1 = oldest known ancestor). Existing server-computed generations
/// are preserved whenever present; truly isolated members remain `null`.
List<Person> resolveMissingGenerations(List<Person> people) {
  if (people.isEmpty) return people;

  final visibleIds = {for (final p in people) p.id};
  final adj = <String, List<(String, int)>>{
    for (final p in people) p.id: <(String, int)>[],
  };

  for (final p in people) {
    for (final link in p.parents) {
      if (!visibleIds.contains(link.personId)) continue;
      // Moving from child -> parent goes up 1 level (+1 relative level, -1 gen).
      adj[p.id]!.add((link.personId, 1));
      adj[link.personId]!.add((p.id, -1));
    }
    for (final sId in p.spouses) {
      if (!visibleIds.contains(sId)) continue;
      adj[p.id]!.add((sId, 0));
      adj[sId]!.add((p.id, 0));
    }
  }

  final needsResolution = people.any(
    (p) => p.generation == null && adj[p.id]!.isNotEmpty,
  );
  if (!needsResolution) return people;

  final byId = {for (final p in people) p.id: p};
  final resolvedGen = <String, int?>{
    for (final p in people) p.id: p.generation,
  };
  final visited = <String>{};

  for (final start in people) {
    if (visited.contains(start.id)) continue;
    // Collect connected component.
    final component = <String>[];
    final queue = <String>[start.id];
    visited.add(start.id);
    for (var qi = 0; qi < queue.length; qi++) {
      final cur = queue[qi];
      component.add(cur);
      for (final (next, _) in adj[cur]!) {
        if (visited.add(next)) {
          queue.add(next);
        }
      }
    }

    if (component.length == 1 && adj[start.id]!.isEmpty) {
      continue;
    }

    final hasExisting = component.any((id) => byId[id]!.generation != null);
    if (hasExisting) {
      // Propagate from members that already have server-computed generations.
      final propQueue = <String>[
        for (final id in component)
          if (byId[id]!.generation != null) id,
      ];
      for (var qi = 0; qi < propQueue.length; qi++) {
        final cur = propQueue[qi];
        final curGen = resolvedGen[cur]!;
        for (final (next, levelDelta) in adj[cur]!) {
          if (resolvedGen[next] == null) {
            resolvedGen[next] = curGen - levelDelta;
            propQueue.add(next);
          }
        }
      }
      var minGen = 1;
      for (final id in component) {
        final g = resolvedGen[id];
        if (g != null && g < minGen) minGen = g;
      }
      if (minGen < 1) {
        final shift = 1 - minGen;
        for (final id in component) {
          if (resolvedGen[id] != null) {
            resolvedGen[id] = resolvedGen[id]! + shift;
          }
        }
      }
    } else {
      // Compute relative levels from scratch via BFS (levelService.js logic).
      final levels = <String, int>{component.first: 0};
      final bfsQueue = <String>[component.first];
      for (var qi = 0; qi < bfsQueue.length; qi++) {
        final cur = bfsQueue[qi];
        final curLvl = levels[cur]!;
        for (final (next, delta) in adj[cur]!) {
          if (!levels.containsKey(next)) {
            levels[next] = curLvl + delta;
            bfsQueue.add(next);
          }
        }
      }
      final maxLvl = levels.values.reduce(math.max);
      for (final entry in levels.entries) {
        resolvedGen[entry.key] = maxLvl - entry.value + 1;
      }
    }
  }

  return [
    for (final p in people)
      resolvedGen[p.id] == p.generation
          ? p
          : p.withGeneration(resolvedGen[p.id]),
  ];
}

/// Computes the Classic top-to-bottom family tree layout.
TreeLayout layoutTree(List<Person> people) =>
    layoutTreeForMode(people, TreeLayoutMode.classic);

/// Computes a [TreeLayout] for the requested [mode] using a shared [FamilyGraph].
TreeLayout layoutTreeForMode(
  List<Person> people,
  TreeLayoutMode mode, {
  String? focusPersonId,
}) {
  if (people.isEmpty) {
    return TreeLayout(
      const {},
      Size.zero,
      const [],
      const [],
      const [],
      _cardSizeForMode(mode),
      mode,
    );
  }

  final normalized = resolveMissingGenerations(people);
  final graph = FamilyGraph(normalized);
  return switch (mode) {
    TreeLayoutMode.classic => _layoutHierarchy(
      graph,
      mode: TreeLayoutMode.classic,
      cardSize: nodeSize,
      spouseSpacing: spouseGap,
      unitSpacing: _unitGap,
      rowHeight: _rowHeight,
      topPadding: treeTopPadding,
    ),
    TreeLayoutMode.compact => _layoutHierarchy(
      graph,
      mode: TreeLayoutMode.compact,
      cardSize: compactNodeSize,
      spouseSpacing: compactSpouseGap,
      unitSpacing: 16.0,
      rowHeight: 160.0,
      topPadding: compactTopPadding,
    ),
    TreeLayoutMode.generationCard => _layoutHierarchy(
      graph,
      mode: TreeLayoutMode.generationCard,
      cardSize: generationCardNodeSize,
      spouseSpacing: generationCardSpouseGap,
      unitSpacing: 20.0,
      rowHeight: 274.0,
      topPadding: generationCardTopPadding,
    ),
    TreeLayoutMode.horizontal => _layoutHorizontal(graph),
    TreeLayoutMode.radial => _layoutRadial(
      graph,
      focusPersonId: focusPersonId,
    ),
  };
}

Size _cardSizeForMode(TreeLayoutMode mode) => switch (mode) {
  TreeLayoutMode.classic => nodeSize,
  TreeLayoutMode.horizontal => horizontalNodeSize,
  TreeLayoutMode.radial => radialNodeSize,
  TreeLayoutMode.compact => compactNodeSize,
  TreeLayoutMode.generationCard => generationCardNodeSize,
};

// ---------------------------------------------------------------------------
// 1. Classic & Compact Top-to-Bottom Hierarchical Layout
// ---------------------------------------------------------------------------

TreeLayout _layoutHierarchy(
  FamilyGraph graph, {
  required TreeLayoutMode mode,
  required Size cardSize,
  required double spouseSpacing,
  required double unitSpacing,
  required double rowHeight,
  required double topPadding,
}) {
  final linkedKeys = [
    for (final k in graph.sortedGenerationKeys) ?k,
  ];
  final unlinkedPeople = graph.byGeneration[null] ?? const <Person>[];
  final units = [
    for (final key in linkedKeys)
      _buildSpouseUnits(graph.byGeneration[key]!, graph.byId, graph.spousesOf),
  ];

  final x = <String, double>{};
  for (final row in units) {
    _placeAxisCompact(
      row,
      x,
      cardSpan: cardSize.width,
      spouseSpacing: spouseSpacing,
      unitSpacing: unitSpacing,
    );
  }

  _runHierarchicalSweeps(
    graph: graph,
    units: units,
    coord: x,
    cardSpan: cardSize.width,
    spouseSpacing: spouseSpacing,
    unitSpacing: unitSpacing,
  );

  // Wrap unlinked members into compact sub-rows of at most 4 cards so they
  // never force the tree into an overly wide horizontal strip.
  final unlinkedRows = <List<List<Person>>>[];
  if (unlinkedPeople.isNotEmpty) {
    final unlinkedUnits = _buildSpouseUnits(
      unlinkedPeople,
      graph.byId,
      graph.spousesOf,
    );
    var currentRow = <List<Person>>[];
    var currentCards = 0;
    for (final unit in unlinkedUnits) {
      if (currentRow.isNotEmpty && currentCards + unit.length > 4) {
        unlinkedRows.add(currentRow);
        currentRow = [unit];
        currentCards = unit.length;
      } else {
        currentRow.add(unit);
        currentCards += unit.length;
      }
    }
    if (currentRow.isNotEmpty) unlinkedRows.add(currentRow);

    final hasLinked = x.isNotEmpty;
    final linkedCenterX = !hasLinked
        ? 0.0
        : (x.values.reduce(math.min) +
                  x.values.reduce(math.max) +
                  cardSize.width) /
              2;
    for (final subRow in unlinkedRows) {
      _placeAxisCompact(
        subRow,
        x,
        cardSpan: cardSize.width,
        spouseSpacing: spouseSpacing,
        unitSpacing: unitSpacing,
      );
      if (hasLinked) {
        final subMin = [
          for (final u in subRow)
            for (final p in u) x[p.id]!,
        ].reduce(math.min);
        final subMax = [
          for (final u in subRow)
            for (final p in u) x[p.id]!,
        ].reduce(math.max);
        final subCenter = (subMin + subMax + cardSize.width) / 2;
        final shift = linkedCenterX - subCenter;
        for (final u in subRow) {
          for (final p in u) {
            x[p.id] = x[p.id]! + shift;
          }
        }
      }
    }
  }

  final minX = x.values.fold(double.infinity, math.min);
  final maxX = x.values.fold(double.negativeInfinity, math.max);
  final positions = <String, Offset>{};
  final rowInfos = <TreeRow>[];

  for (final (i, row) in units.indexed) {
    final topY = topPadding + i * rowHeight;
    final rowPeople = <Person>[];
    for (final unit in row) {
      for (final p in unit) {
        positions[p.id] = Offset(x[p.id]! - minX, topY);
        rowPeople.add(p);
      }
    }
    rowInfos.add(
      TreeRow(generation: linkedKeys[i], topY: topY, people: rowPeople),
    );
  }

  var maxBottom = units.isEmpty
      ? topPadding
      : topPadding + (units.length - 1) * rowHeight + cardSize.height;
  if (unlinkedRows.isNotEmpty) {
    final unlinkedBaseY = units.isEmpty
        ? topPadding
        : topPadding + units.length * rowHeight;
    final unlinkedStepY = cardSize.height + 28.0;
    for (final (j, subRow) in unlinkedRows.indexed) {
      final topY = unlinkedBaseY + j * unlinkedStepY;
      final rowPeople = <Person>[];
      for (final unit in subRow) {
        for (final p in unit) {
          positions[p.id] = Offset(x[p.id]! - minX, topY);
          rowPeople.add(p);
        }
      }
      rowInfos.add(
        TreeRow(
          generation: null,
          topY: topY,
          people: rowPeople,
          showBanner: j == 0,
        ),
      );
      maxBottom = math.max(maxBottom, topY + cardSize.height);
    }
  }

  final spousePairs = graph.orderedSpousePairs(positions);

  return TreeLayout(
    positions,
    Size(
      math.max(0.0, maxX - minX) + cardSize.width,
      maxBottom,
    ),
    rowInfos,
    spousePairs,
    const [],
    cardSize,
    mode,
  );
}

// ---------------------------------------------------------------------------
// 2. Horizontal Left-to-Right Family Tree Layout
// ---------------------------------------------------------------------------

TreeLayout _layoutHorizontal(FamilyGraph graph) {
  const cardSize = horizontalNodeSize;
  const spouseSpacing = horizontalSpouseGap;
  const unitSpacing = 22.0;

  final keys = graph.sortedGenerationKeys;
  final units = [
    for (final key in keys)
      _buildSpouseUnits(graph.byGeneration[key]!, graph.byId, graph.spousesOf),
  ];

  final y = <String, double>{};
  for (final col in units) {
    _placeAxisCompact(
      col,
      y,
      cardSpan: cardSize.height,
      spouseSpacing: spouseSpacing,
      unitSpacing: unitSpacing,
    );
  }

  _runHierarchicalSweeps(
    graph: graph,
    units: units,
    coord: y,
    cardSpan: cardSize.height,
    spouseSpacing: spouseSpacing,
    unitSpacing: unitSpacing,
  );

  final minY = y.values.fold(double.infinity, math.min);
  final maxY = y.values.fold(double.negativeInfinity, math.max);
  final positions = <String, Offset>{};
  final columnInfos = <TreeColumn>[];

  for (final (i, col) in units.indexed) {
    final leftX = i * horizontalColumnPitch;
    final colPeople = <Person>[];
    for (final unit in col) {
      for (final p in unit) {
        positions[p.id] = Offset(leftX, horizontalTopPadding + (y[p.id]! - minY));
        colPeople.add(p);
      }
    }
    columnInfos.add(
      TreeColumn(generation: keys[i], leftX: leftX, people: colPeople),
    );
  }

  final spousePairs = graph.orderedSpousePairs(positions, vertical: true);

  return TreeLayout(
    positions,
    Size(
      math.max(0, units.length - 1) * horizontalColumnPitch + cardSize.width,
      horizontalTopPadding + math.max(0.0, maxY - minY) + cardSize.height,
    ),
    const [],
    spousePairs,
    columnInfos,
    cardSize,
    TreeLayoutMode.horizontal,
  );
}

// ---------------------------------------------------------------------------
// 3. Radial Family Tree Layout (centered on selected person)
// ---------------------------------------------------------------------------

TreeLayout _layoutRadial(FamilyGraph graph, {String? focusPersonId}) {
  const cardSize = radialNodeSize;
  final centerId =
      (focusPersonId != null && graph.visibleIds.contains(focusPersonId))
      ? focusPersonId
      : (resolveCurrentUserPersonId(graph.people) ?? graph.people.first.id);

  final placedRing = <String, int>{centerId: 0};
  final targetAngle = <String, double>{centerId: 0.0};
  final ringMembers = <int, List<String>>{
    0: [centerId],
  };

  void addToRing(int ring, String id, double angle) {
    if (placedRing.containsKey(id) || !graph.visibleIds.contains(id)) return;
    placedRing[id] = ring;
    targetAngle[id] = _normalizeAngle(angle);
    ringMembers.putIfAbsent(ring, () => []).add(id);
  }

  void assignSector(
    int ring,
    List<String> ids,
    double centerAngle,
    double maxSpread,
  ) {
    final unplaced = [
      for (final id in ids)
        if (!placedRing.containsKey(id) && graph.visibleIds.contains(id)) id,
    ];
    if (unplaced.isEmpty) return;
    if (unplaced.length == 1) {
      addToRing(ring, unplaced.single, centerAngle);
      return;
    }
    final step = math.min(maxSpread / (unplaced.length - 1), 0.56);
    final total = step * (unplaced.length - 1);
    for (var i = 0; i < unplaced.length; i++) {
      addToRing(ring, unplaced[i], centerAngle - total / 2 + i * step);
    }
  }

  // Ring 1: Immediate family around centerId in clear directional sectors.
  // - Parents: North (-pi / 2)
  // - Spouses: East (0)
  // - Children: South (+pi / 2)
  // - Siblings: West (pi)
  final parents = [
    for (final link in graph.parentsOf[centerId] ?? const <ParentLink>[])
      link.personId,
  ];
  final spouses = graph.spousesOf[centerId] ?? const <String>[];
  final children = graph.childrenOf[centerId] ?? const <String>[];
  final siblings = graph.siblingsOf(centerId);

  assignSector(1, parents, -math.pi / 2, math.pi * 0.42);
  assignSector(1, spouses, 0.0, math.pi * 0.34);
  assignSector(1, children, math.pi / 2, math.pi * 0.52);
  assignSector(1, siblings, math.pi, math.pi * 0.52);

  // Ring 2: 2nd-degree relatives placed around their connecting Ring 1 anchor.
  // Grandparents sit directly outside their child parent on the North arc.
  for (final pId in parents) {
    final pAngle = targetAngle[pId]!;
    final gpIds = [
      for (final link in graph.parentsOf[pId] ?? const <ParentLink>[])
        link.personId,
    ];
    assignSector(2, gpIds, pAngle, math.pi * 0.24);
  }

  // Parents-in-law sit near the spouse on the East/Northeast sector.
  for (final sId in spouses) {
    final sAngle = targetAngle[sId]!;
    final inLawIds = [
      for (final link in graph.parentsOf[sId] ?? const <ParentLink>[])
        link.personId,
    ];
    assignSector(2, inLawIds, sAngle - 0.32, math.pi * 0.26);
  }

  // Grandchildren sit directly outside their parent child on the South arc.
  for (final cId in children) {
    final cAngle = targetAngle[cId]!;
    final gcIds = graph.childrenOf[cId] ?? const <String>[];
    assignSector(2, gcIds, cAngle, math.pi * 0.28);
  }

  // Aunts/uncles (siblings of parents) flank the upper outer arc.
  for (final pId in parents) {
    final pAngle = targetAngle[pId]!;
    final sign = pAngle <= -math.pi / 2 ? -1.0 : 1.0;
    final auntsUncles = graph.siblingsOf(pId);
    assignSector(2, auntsUncles, pAngle + sign * 0.38, math.pi * 0.28);
  }

  // Spouses & children of siblings, and spouses of children.
  for (final sibId in siblings) {
    final sibAngle = targetAngle[sibId]!;
    assignSector(2, graph.spousesOf[sibId] ?? const [], sibAngle + 0.16, 0.22);
    assignSector(
      2,
      graph.childrenOf[sibId] ?? const [],
      sibAngle - 0.16,
      0.28,
    );
  }
  for (final cId in children) {
    final cAngle = targetAngle[cId]!;
    assignSector(2, graph.spousesOf[cId] ?? const [], cAngle + 0.18, 0.22);
  }

  // Ring 3+: BFS outward from all placed nodes for deeper ancestors/cousins/etc.
  final queue = <String>[
    for (final ring in (ringMembers.keys.toList()..sort()))
      ...ringMembers[ring]!,
  ];
  var qIdx = 0;
  while (qIdx < queue.length) {
    final currentId = queue[qIdx++];
    final curRing = placedRing[currentId]!;
    final curAngle = targetAngle[currentId]!;

    final nextRing = math.max(2, curRing + 1);
    final neighborOffsets = <(String, double)>[
      for (final (i, l)
          in (graph.parentsOf[currentId] ?? const <ParentLink>[]).indexed)
        (l.personId, (i - 0.5) * 0.24 - 0.08),
      for (final (i, sId)
          in (graph.spousesOf[currentId] ?? const <String>[]).indexed)
        (sId, (i + 1) * 0.20),
      for (final (i, cId)
          in (graph.childrenOf[currentId] ?? const <String>[]).indexed)
        (cId, (i - 0.5) * 0.24 + 0.08),
    ];

    for (final (nId, delta) in neighborOffsets) {
      if (!placedRing.containsKey(nId)) {
        addToRing(nextRing, nId, curAngle + delta);
        queue.add(nId);
      }
    }
  }

  // Collect any completely disconnected / unlinked members.
  final disconnected = [
    for (final p in graph.people)
      if (!placedRing.containsKey(p.id)) p.id,
  ];

  // Compute ring radii and resolve angular spacing + 2D AABB collisions.
  final maxRing = ringMembers.keys.fold(0, math.max);
  final ringRadii = <double>[];
  final placedCenters = <String, Offset>{centerId: Offset.zero};
  final placedRects = <Rect>[
    Rect.fromCenter(
      center: Offset.zero,
      width: cardSize.width,
      height: cardSize.height,
    ),
  ];

  const cardPadding = 18.0;
  final arcPerNode = cardSize.width + 26.0;

  for (var r = 1; r <= maxRing; r++) {
    final members = ringMembers[r];
    if (members == null || members.isEmpty) {
      final prevR = ringRadii.isEmpty ? 0.0 : ringRadii.last;
      ringRadii.add(prevR + 185.0);
      continue;
    }

    final prevR = ringRadii.isEmpty ? 0.0 : ringRadii.last;
    final minStepR = r == 1 ? 195.0 : prevR + 170.0;
    final circumferenceR = (members.length * arcPerNode) / (2 * math.pi);
    final ringR = math.max(minStepR, circumferenceR);
    ringRadii.add(ringR);

    // Sort members by target angle and enforce minimum angular gap on the ring.
    final sorted = [...members]
      ..sort((a, b) => targetAngle[a]!.compareTo(targetAngle[b]!));
    final angles = [for (final id in sorted) targetAngle[id]!];
    final minAngle = arcPerNode / ringR;
    _separateCircularAngles(angles, minAngle);

    for (var i = 0; i < sorted.length; i++) {
      final id = sorted[i];
      final theta = angles[i];
      final dir = Offset(math.cos(theta), math.sin(theta));
      var radius = ringR;
      var center = dir * radius;

      // Push radially outward in small steps if an AABB overlap remains.
      while (_overlapsAny(center, cardSize, cardPadding, placedRects)) {
        radius += 22.0;
        center = dir * radius;
      }

      placedCenters[id] = center;
      placedRects.add(
        Rect.fromCenter(
          center: center,
          width: cardSize.width,
          height: cardSize.height,
        ),
      );
    }
  }

  // Place disconnected/unlinked members neatly in wrapped rows (max 4 per row)
  // below the radial rings.
  if (disconnected.isNotEmpty) {
    final bottomY = placedRects.fold(0.0, (m, r) => math.max(m, r.bottom)) + 74;
    const hGap = 24.0;
    const vGap = 24.0;
    const maxPerRow = 4;
    for (var start = 0; start < disconnected.length; start += maxPerRow) {
      final rowIds = disconnected.sublist(
        start,
        math.min(start + maxPerRow, disconnected.length),
      );
      final rowIdx = start ~/ maxPerRow;
      final totalW =
          rowIds.length * cardSize.width + math.max(0, rowIds.length - 1) * hGap;
      var cursorX = -totalW / 2 + cardSize.width / 2;
      final rowCenterY =
          bottomY + rowIdx * (cardSize.height + vGap) + cardSize.height / 2;
      for (final id in rowIds) {
        placedCenters[id] = Offset(cursorX, rowCenterY);
        cursorX += cardSize.width + hGap;
      }
    }
  }

  // Shift all coordinates so top-left starts cleanly at >= (0, 0).
  var minLeft = double.infinity;
  var minTop = double.infinity;
  var maxRight = double.negativeInfinity;
  var maxBottom = double.negativeInfinity;

  for (final center in placedCenters.values) {
    minLeft = math.min(minLeft, center.dx - cardSize.width / 2);
    minTop = math.min(minTop, center.dy - cardSize.height / 2);
    maxRight = math.max(maxRight, center.dx + cardSize.width / 2);
    maxBottom = math.max(maxBottom, center.dy + cardSize.height / 2);
  }

  const outerPad = 8.0;
  final shift = Offset(-minLeft + outerPad, -minTop + outerPad);
  final positions = <String, Offset>{
    for (final entry in placedCenters.entries)
      entry.key:
          entry.value - Offset(cardSize.width / 2, cardSize.height / 2) + shift,
  };

  final spousePairs = graph.orderedSpousePairs(positions);

  return TreeLayout(
    positions,
    Size(
      math.max(0.0, maxRight - minLeft) + outerPad * 2,
      math.max(0.0, maxBottom - minTop) + outerPad * 2,
    ),
    const [],
    spousePairs,
    const [],
    cardSize,
    TreeLayoutMode.radial,
    centerId,
    placedCenters[centerId]! + shift,
    ringRadii,
  );
}

double _normalizeAngle(double angle) {
  var a = angle % (2 * math.pi);
  if (a < 0) a += 2 * math.pi;
  return a;
}

/// Adjusts sorted [angles] in `[0, 2*pi)` so consecutive elements (including
/// wrap-around) are separated by at least [minGap], while staying close to their
/// desired positions.
void _separateCircularAngles(List<double> angles, double minGap) {
  final n = angles.length;
  if (n <= 1) return;
  if (n * minGap >= 2 * math.pi - 1e-6) {
    final start = angles.first;
    final evenGap = (2 * math.pi) / n;
    for (var i = 0; i < n; i++) {
      angles[i] = start + i * evenGap;
    }
    return;
  }

  // Forward pass around the circle (3 iterations settle wrap-around).
  for (var iter = 0; iter < 4; iter++) {
    for (var i = 1; i < n; i++) {
      if (angles[i] < angles[i - 1] + minGap) {
        angles[i] = angles[i - 1] + minGap;
      }
    }
    final wrapLimit = angles.first + 2 * math.pi - minGap;
    if (angles.last > wrapLimit) {
      final excess = angles.last - wrapLimit;
      angles[0] += excess / 2;
      for (var i = 1; i < n; i++) {
        angles[i] = math.max(angles[i] - excess / 2, angles[i - 1] + minGap);
      }
    }
  }
}

bool _overlapsAny(
  Offset center,
  Size size,
  double padding,
  List<Rect> others,
) {
  final candidate = Rect.fromCenter(
    center: center,
    width: size.width + padding,
    height: size.height + padding,
  );
  for (final r in others) {
    if (candidate.overlaps(r)) return true;
  }
  return false;
}

// ---------------------------------------------------------------------------
// Shared Hierarchical Sweeps & Unit Placement Helpers
// ---------------------------------------------------------------------------

void _runHierarchicalSweeps({
  required FamilyGraph graph,
  required List<List<List<Person>>> units,
  required Map<String, double> coord,
  required double cardSpan,
  required double spouseSpacing,
  required double unitSpacing,
}) {
  double? avgCenter(Iterable<String> ids) {
    final vals = [
      for (final id in ids)
        if (coord[id] case final c?) c + cardSpan / 2,
    ];
    if (vals.isEmpty) return null;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  void orientUnits(
    List<List<Person>> row,
    Iterable<String> Function(Person) anchors,
  ) {
    for (final unit in row) {
      if (unit.length == 2) {
        final a = unit[0];
        final b = unit[1];
        final aPos = avgCenter(anchors(a));
        final bPos = avgCenter(anchors(b));
        var shouldSwap = false;
        if (aPos != null && bPos != null) {
          shouldSwap = aPos > bPos + 1;
        } else if (aPos == null && bPos != null) {
          final unitCenter =
              ((coord[a.id]! + cardSpan / 2) + (coord[b.id]! + cardSpan / 2)) /
              2;
          shouldSwap = bPos < unitCenter;
        } else if (aPos != null && bPos == null) {
          final unitCenter =
              ((coord[a.id]! + cardSpan / 2) + (coord[b.id]! + cardSpan / 2)) /
              2;
          shouldSwap = aPos > unitCenter;
        }
        if (shouldSwap) {
          unit[0] = b;
          unit[1] = a;
        }
      } else if (unit.length >= 3) {
        unit.sort((a, b) {
          final degCmp = (graph.spousesOf[b.id]?.length ?? 0).compareTo(
            graph.spousesOf[a.id]?.length ?? 0,
          );
          if (degCmp != 0) return degCmp;
          final aPos = avgCenter(anchors(a)) ?? (coord[a.id]! + cardSpan / 2);
          final bPos = avgCenter(anchors(b)) ?? (coord[b.id]! + cardSpan / 2);
          return aPos.compareTo(bPos);
        });
        if (unit.length == 3 &&
            (graph.spousesOf[unit[0].id]?.length ?? 0) >= 2 &&
            graph.spousesOf[unit[0].id]!.contains(unit[1].id) &&
            graph.spousesOf[unit[0].id]!.contains(unit[2].id)) {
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
        for (final id in primary(p))
          if (coord[id] case final c?) c + cardSpan / 2,
    ];
    if (pVals.isNotEmpty) {
      return pVals.reduce((a, b) => a + b) / pVals.length;
    }
    final sVals = [
      for (final p in unit)
        for (final id in secondary(p))
          if (coord[id] case final c?) c + cardSpan / 2,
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
                avgCenter([for (final p in unit) p.id])!,
            i,
          ),
      ]..sort((a, b) {
          final cmp = a.$2.compareTo(b.$2);
          return cmp != 0 ? cmp : a.$3.compareTo(b.$3);
        });
      row.setAll(0, [for (final r in ranked) r.$1]);
      _placeAxisNearTargets(
        row,
        ranked.map((e) => e.$2).toList(),
        coord,
        cardSpan: cardSpan,
        spouseSpacing: spouseSpacing,
        unitSpacing: unitSpacing,
      );
    }
  }

  Iterable<String> parentsOf(Person p) =>
      p.parents.map((l) => l.personId).where(graph.visibleIds.contains);
  Iterable<String> childrenOf(Person p) => graph.childrenOf[p.id] ?? const [];

  relaxPass(units, parentsOf, childrenOf);
  relaxPass(units.reversed, childrenOf, parentsOf);
  relaxPass(units, parentsOf, childrenOf);
  relaxPass(units.reversed, childrenOf, parentsOf);

  if (units.length > 1) {
    relaxPass([units.first], childrenOf, parentsOf);
    relaxPass(units.skip(1), parentsOf, childrenOf);
  }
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

double _unitSpan(int count, double cardSpan, double spouseSpacing) =>
    count * cardSpan + math.max(0, count - 1) * spouseSpacing;

void _placeAxisCompact(
  List<List<Person>> row,
  Map<String, double> coord, {
  required double cardSpan,
  required double spouseSpacing,
  required double unitSpacing,
}) {
  var cursor = 0.0;
  for (final unit in row) {
    for (var i = 0; i < unit.length; i++) {
      coord[unit[i].id] = cursor;
      if (i + 1 < unit.length) {
        cursor += cardSpan + spouseSpacing;
      } else {
        cursor += cardSpan;
      }
    }
    cursor += unitSpacing;
  }
  final totalSpan = math.max(0.0, cursor - unitSpacing);
  final shift = totalSpan / 2;
  for (final unit in row) {
    for (final p in unit) {
      coord[p.id] = coord[p.id]! - shift;
    }
  }
}

void _placeAxisNearTargets(
  List<List<Person>> row,
  List<double> targetCenters,
  Map<String, double> coord, {
  required double cardSpan,
  required double spouseSpacing,
  required double unitSpacing,
}) {
  if (row.isEmpty) return;
  if (row.length == 1) {
    final unit = row.single;
    final span = _unitSpan(unit.length, cardSpan, spouseSpacing);
    final start = targetCenters.single - span / 2;
    for (var i = 0; i < unit.length; i++) {
      coord[unit[i].id] = start + i * (cardSpan + spouseSpacing);
    }
    return;
  }

  final spans = [
    for (final u in row) _unitSpan(u.length, cardSpan, spouseSpacing),
  ];
  final starts = <double>[
    for (var i = 0; i < row.length; i++) targetCenters[i] - spans[i] / 2,
  ];

  for (var i = 1; i < row.length; i++) {
    final minStart = starts[i - 1] + spans[i - 1] + unitSpacing;
    if (starts[i] < minStart) {
      starts[i] = minStart;
    }
  }

  for (var i = row.length - 1; i >= 0; i--) {
    final desired = targetCenters[i] - spans[i] / 2;
    final minAllowed = i == 0
        ? double.negativeInfinity
        : starts[i - 1] + spans[i - 1] + unitSpacing;
    final maxAllowed = i == row.length - 1
        ? double.infinity
        : starts[i + 1] - spans[i] - unitSpacing;
    // Guard against 1-ULP floating-point inversion between forward and
    // backward pass bounds, which would otherwise make clamp() throw.
    final safeMax = math.max(minAllowed, maxAllowed);
    starts[i] = desired.clamp(minAllowed, safeMax);
  }

  for (var i = 0; i < row.length; i++) {
    final unit = row[i];
    for (var j = 0; j < unit.length; j++) {
      coord[unit[j].id] = starts[i] + j * (cardSpan + spouseSpacing);
    }
  }
}
