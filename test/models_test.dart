import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/core/contact_input.dart';
import 'package:genealogy_application/core/json.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/join_request.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/widgets/tree_layout.dart';

void main() {
  test('dates keep their calendar day', () {
    expect(formatDateOnly(parseDateOnly('1995-05-10')), '1995-05-10');
    expect(formatDateOnly(DateTime(987, 1, 2)), '0987-01-02');
    expect(parseDateOnly(null), isNull);
  });

  test('an update sends every field so emptied ones are cleared', () {
    expect(const PersonInput(name: ' Asha ').toJson(), {
      'name': 'Asha',
      'gender': '',
      'dateOfBirth': null,
      'birthplace': '',
      'marriageDate': null,
      'deathDate': null,
      'isAlive': true,
      'currentPlace': '',
      'contactNumber': '',
      'phone': '',
      'email': '',
      'currentAddress': '',
      'address': '',
      'notes': '',
      'maidenName': '',
      'parentsVillage': '',
      'nativeVillage': '',
      'kul': '',
      'gotra': '',
    });
  });

  test('Person parses and preserves contactNumber and currentAddress', () {
    final p = Person.fromJson({
      'id': 'p1',
      'name': 'Ramdas',
      'contactNumber': '+91 98765 43210',
      'currentAddress': 'A-102, Sai Residency, Nashik',
    });
    expect(p.contactNumber, '+91 98765 43210');
    expect(p.currentAddress, 'A-102, Sai Residency, Nashik');

    final merged = p.withTreeFieldsOf(
      const Person(id: 'p1', name: 'Ramdas', generation: 1, isSelf: false),
    );
    expect(merged.contactNumber, '+91 98765 43210');
    expect(merged.currentAddress, 'A-102, Sai Residency, Nashik');
    expect(merged.generation, 1);

    final fromUpstream = Person.fromJson({
      'id': 'p2',
      'name': 'Mahi',
      'phone': '+91 98230 11223',
      'address': 'Nashik, Maharashtra',
    });
    expect(fromUpstream.contactNumber, '+91 98230 11223');
    expect(fromUpstream.currentAddress, 'Nashik, Maharashtra');
    expect(fromUpstream.hasContactNumber, isTrue);
    expect(fromUpstream.hasCurrentAddress, isTrue);
  });

  test('parseContactInput parses email and WhatsApp numbers consistently with web', () {
    final email = parseContactInput('pooja@example.com');
    expect(email?.kind, RegistrationContactKind.email);
    expect(email?.email, 'pooja@example.com');

    final wa10 = parseContactInput('9823011223');
    expect(wa10?.kind, RegistrationContactKind.whatsapp);
    expect(wa10?.countryCode, '+91');
    expect(wa10?.mobileNumber, '9823011223');

    final waCode = parseContactInput('+91 98230 11223');
    expect(waCode?.kind, RegistrationContactKind.whatsapp);
    expect(waCode?.countryCode, '+91');
    expect(waCode?.mobileNumber, '9823011223');

    expect(parseContactInput('invalid-user'), isNull);
    expect(parseContactInput('123'), isNull);
  });

  test('a repeated join request is parsed from the raw document', () {
    final request = CreatedJoinRequest.fromJson({
      'joinRequest': {
        '_id': 'r1',
        'treeId': 't1',
        'personId': null,
        'status': 'pending',
      },
      'membershipStatus': 'pending',
    });
    expect(request.id, 'r1');
    expect(request.membershipStatus, MembershipStatus.pending);
  });

  test('tree layout: one row per generation, couples together, no overlap', () {
    ParentLink link(String id) =>
        ParentLink(personId: id, type: ParentType.biological);
    final people = [
      const Person(id: 'gf', name: 'GF', generation: 1, spouses: ['gm']),
      const Person(id: 'mgf', name: 'MGF', generation: 1),
      const Person(id: 'gm', name: 'GM', generation: 1, spouses: ['gf']),
      Person(
        id: 'mother',
        name: 'M',
        generation: 2,
        spouses: const ['father'],
        parents: [link('mgf')],
      ),
      Person(id: 'uncle', name: 'U', generation: 2, parents: [link('gf')]),
      Person(
        id: 'father',
        name: 'F',
        generation: 2,
        spouses: const ['mother'],
        parents: [link('gf'), link('gm')],
      ),
      Person(
        id: 'self',
        name: 'S',
        generation: 3,
        parents: [link('father'), link('mother')],
      ),
      const Person(id: 'unlinked', name: 'X'),
    ];
    final layout = layoutTree(people);
    final at = layout.positions;

    expect(at.length, people.length);
    expect(at['gf']!.dy, at['gm']!.dy);
    expect(at['gf']!.dy, lessThan(at['father']!.dy));
    expect(at['self']!.dy, lessThan(at['unlinked']!.dy));
    expect((at['gf']!.dx - at['gm']!.dx).abs(), nodeSize.width + spouseGap);
    expect(
      (at['father']!.dx - at['mother']!.dx).abs(),
      nodeSize.width + spouseGap,
    );

    final rects = [for (final p in at.values) p & nodeSize];
    for (final (i, a) in rects.indexed) {
      expect(a.left, greaterThanOrEqualTo(0));
      expect(a.right, lessThanOrEqualTo(layout.size.width));
      for (final b in rects.skip(i + 1)) {
        expect(a.overlaps(b), isFalse);
      }
    }
    expect(layoutTree(const []).positions, isEmpty);
  });

  test('Person life status, PersonInput.toJson, and exact calendar age calculations', () {
    final living = Person.fromJson({
      'id': 'a1',
      'name': 'Shantaram Kumbhare',
      'dateOfBirth': '1950-06-15',
      'isAlive': true,
      'currentAddress': 'Nashik, Maharashtra',
    });
    expect(living.isAlive, isTrue);
    expect(living.isDeceased, isFalse);
    expect(
      living.ageYears(now: DateTime(2026, 6, 14)),
      75,
    );
    expect(
      living.ageYears(now: DateTime(2026, 6, 15)),
      76,
    );

    final deceasedWithDates = Person.fromJson({
      'id': 'd1',
      'name': 'Kamal Kumbhare',
      'dateOfBirth': '1944-05-10',
      'deathDate': '2018-03-01',
      'isAlive': true, // deathDate takes precedence like backend formatPerson
    });
    expect(deceasedWithDates.isAlive, isFalse);
    expect(deceasedWithDates.isDeceased, isTrue);
    expect(deceasedWithDates.ageYears(now: DateTime(2026, 12, 28)), 73);

    final legacyDeceased = Person.fromJson({
      'id': 'd2',
      'name': 'Legacy Ancestor',
      'dateOfBirth': '1930-01-01',
      'isAlive': false,
    });
    expect(legacyDeceased.isAlive, isFalse);
    expect(legacyDeceased.deathDate, isNull);
    expect(legacyDeceased.ageYears(now: DateTime(2026, 12, 28)), isNull);

    final futureDob = Person.fromJson({
      'id': 'f1',
      'name': 'Future',
      'dateOfBirth': '2099-01-01',
    });
    expect(futureDob.ageYears(now: DateTime(2026, 12, 28)), isNull);

    final switchedToAlive = PersonInput(
      name: 'Edited',
      isAlive: true,
      deathDate: DateTime(2020, 1, 1),
    ).toJson();
    expect(switchedToAlive['isAlive'], isTrue);
    expect(switchedToAlive['deathDate'], isNull);
  });
}
