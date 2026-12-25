import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/widgets/family_sections.dart';
import 'package:genealogy_application/widgets/people_list_view.dart';

Person person(
  String id,
  int? generation, {
  List<String> parents = const [],
  List<String> spouses = const [],
  Gender gender = Gender.unspecified,
  String relation = 'relative',
  String birthplace = '',
}) => Person(
  id: id,
  name: 'Name $id',
  generation: generation,
  level: generation == null ? null : 3 - generation,
  gender: gender,
  relationToUser: relation,
  isSelf: id == 'self',
  birthplace: birthplace,
  spouses: spouses,
  parents: [
    for (final p in parents)
      ParentLink(personId: p, type: ParentType.biological),
  ],
);

List<GenerationSection> sections(List<Person> shown, [List<Person>? tree]) =>
    buildFamilySections(
      shown,
      (id) => [
        for (final p in tree ?? shown)
          if (p.parents.any((l) => l.personId == id)) p,
      ],
    );

List<List<String>> ids(FamilyGroup group) => [
  for (final unit in group.units) [for (final p in unit) p.id],
];

void main() {
  final family = [
    person('gf', 1, spouses: ['gm'], relation: 'paternal grandfather'),
    person('gm', 1, spouses: ['gf']),
    person('mother', 2, spouses: ['father'], gender: Gender.female),
    person('father', 2, spouses: ['mother'], parents: ['gm', 'gf']),
    person('uncle', 2, parents: ['gf', 'gm'], birthplace: 'Nashik'),
    person('self', 3, parents: ['father', 'mother']),
    person('x', null),
  ];

  test('a single line of descent is connected directly', () {
    final all = sections(family);
    expect([for (final s in all) s.generation], [1, 2, 3, null]);
    expect(all[0].soleParents!.map((p) => p.id), ['gf', 'gm']);
    expect(all[1].continuesPrevious, isTrue);

    // One family: the childless uncle, then the couple with children, with the
    // son of the family before the wife who married into it.
    final second = all[1].groups.single;
    expect(ids(second), [
      ['uncle'],
      ['father', 'mother'],
    ]);
    expect(second.isChild(family[3]), isTrue);
    expect(second.isChild(family[2]), isFalse);
    expect(all[1].soleParents!.map((p) => p.id), ['father', 'mother']);
    expect(all[2].continuesPrevious, isTrue);
    expect(all[2].soleParents, isNull);
    expect(all[3].groups.single.parentIds, isEmpty);
  });

  test('several families in a generation are never joined by one line', () {
    final cousins = [
      ...family,
      person('cousin', 3, parents: ['uncle']),
    ];
    final all = sections(cousins);
    expect(all[1].soleParents, isNull);
    expect(all[2].continuesPrevious, isFalse);
    expect(all[2].groups.map((g) => g.parentIds), [
      {'father', 'mother'},
      {'uncle'},
    ]);
  });

  test('parents without a recorded marriage stay side by side', () {
    final all = sections([
      person('gf', 1),
      person('father', 2, parents: ['gf']),
      person('mother', 2),
      person('self', 3, parents: ['father', 'mother']),
    ]);
    expect(ids(all[1].groups.single), [
      ['father', 'mother'],
    ]);
    expect(all[1].soleParents, hasLength(2));
    expect(all[2].continuesPrevious, isTrue);
  });

  test('one generation on its own still knows its parents', () {
    final only = sections([family[5]], family).single;
    expect(only.continuesPrevious, isFalse);
    expect(only.groups.single.parentIds, {'father', 'mother'});
  });

  test('names typed in small letters are shown with capitals', () {
    expect(capitalizeWords('asha patil'), 'Asha Patil');
    expect(capitalizeWords('great-grandfather'), 'Great-Grandfather');
    expect(capitalizeWords('Asha de Souza'), 'Asha de Souza');
    expect(capitalizeWords('सावित्री क्षीरसागर'), 'सावित्री क्षीरसागर');
  });

  test('search and filters work on the real records', () {
    List<String> found(String query, [PeopleFilter f = const PeopleFilter()]) =>
        [for (final p in findPeople(family, query, f)) p.id];

    // The signed-in member first, then the closest generations.
    expect(found(''), ['self', 'mother', 'father', 'uncle', 'gf', 'gm', 'x']);
    expect(found('grandfather'), ['gf']);
    expect(found('uncle NASHIK'), ['uncle']);
    expect(found('nobody'), isEmpty);
    expect(found('', const PeopleFilter(genders: {Gender.female})), ['mother']);
    expect(found('', const PeopleFilter(generations: {1, null})), [
      'gf',
      'gm',
      'x',
    ]);
    expect(found('', const PeopleFilter(relations: {'Paternal Grandfather'})), [
      'gf',
    ]);
    expect(const PeopleFilter(generations: {9}).within(family).count, 0);
  });
}
