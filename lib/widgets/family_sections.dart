import '../models/person.dart';
import 'common.dart';

/// People of one generation who are married or have a child together, drawn
/// side by side.
typedef FamilyUnit = List<Person>;

/// The children of one set of parents, together with their spouses.
class FamilyGroup {
  const FamilyGroup(this.parentIds, this.units);

  /// Empty when none of these people have recorded parents.
  final Set<String> parentIds;
  final List<FamilyUnit> units;

  /// False for someone who only married into this family.
  bool isChild(Person person) =>
      parentIds.isNotEmpty && _parentKey(person) == parentIds.join('|');
}

class GenerationSection {
  GenerationSection(this.generation, this.memberCount, this.groups);

  final int? generation;
  final int memberCount;
  final List<FamilyGroup> groups;

  /// The only couple here with children, when every connected person of the next
  /// section is their child. One line then links the two sections directly.
  FamilyUnit? soleParents;

  /// True when the previous section has [soleParents].
  bool continuesPrevious = false;
}

/// Sorted, so that siblings always share the same key.
String _parentKey(Person person) =>
    (person.parents.map((link) => link.personId).toList()..sort()).join('|');

/// Groups [people] for the vertical family tree. [childrenOf] looks in the
/// whole tree, also when [people] is only one generation of it.
List<GenerationSection> buildFamilySections(
  List<Person> people,
  List<Person> Function(String id) childrenOf,
) {
  bool isParent(Person p) => childrenOf(p.id).isNotEmpty;

  final sections = [
    for (final (generation, members) in groupByGeneration(people))
      GenerationSection(
        generation,
        members.length,
        _groups(_units(members, childrenOf), isParent),
      ),
  ];

  for (var i = 0; i + 1 < sections.length; i++) {
    final section = sections[i];
    final next = sections[i + 1];
    if (next.generation == null) continue;
    final families = next.groups.where((g) => g.parentIds.isNotEmpty);
    final parents = section.groups
        .expand((g) => g.units)
        .where((unit) => unit.any(isParent));
    final last = section.groups.last.units.last;
    if (families.length != 1 ||
        parents.length != 1 ||
        !identical(parents.single, last) ||
        last.length > 2 ||
        !last.map((p) => p.id).toSet().containsAll(families.single.parentIds)) {
      continue;
    }
    section.soleParents = last;
    next.continuesPrevious = true;
  }
  return sections;
}

List<FamilyUnit> _units(
  List<Person> members,
  List<Person> Function(String id) childrenOf,
) {
  final byId = {for (final p in members) p.id: p};
  final placed = <String>{};
  final units = <FamilyUnit>[];
  for (final person in members) {
    if (!placed.add(person.id)) continue;
    final unit = [person];
    for (var i = 0; i < unit.length; i++) {
      final partners = {
        ...unit[i].spouses,
        // The other parent, when no marriage is recorded.
        for (final child in childrenOf(unit[i].id))
          for (final link in child.parents) link.personId,
      };
      for (final id in partners) {
        if (byId[id] != null && placed.add(id)) unit.add(byId[id]!);
      }
    }
    units.add(unit);
  }
  return units;
}

List<FamilyGroup> _groups(
  List<FamilyUnit> units,
  bool Function(Person) isParent,
) {
  final byParents = <String, List<FamilyUnit>>{};
  for (final unit in units) {
    // The one born into the family comes first, then the spouse.
    final heir = unit.indexWhere((p) => p.parents.isNotEmpty);
    if (heir > 0 && unit.length == 2) unit.insert(0, unit.removeAt(heir));
    final key = heir < 0 ? '' : _parentKey(unit[unit.length == 2 ? 0 : heir]);
    byParents.putIfAbsent(key, () => []).add(unit);
  }
  final keys = byParents.keys.toList();
  // People without recorded parents go last.
  if (keys.remove('')) keys.add('');
  return [
    for (final key in keys)
      FamilyGroup(key.isEmpty ? const {} : key.split('|').toSet(), [
        // Those with children last, next to the generation that follows.
        ...byParents[key]!.where((unit) => !unit.any(isParent)),
        ...byParents[key]!.where((unit) => unit.any(isParent)),
      ]),
  ];
}
