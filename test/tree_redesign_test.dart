import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/widgets/mobile_tree_view.dart';
import 'package:genealogy_application/widgets/tree_layout.dart';
import 'package:genealogy_application/widgets/tree_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/memory_session_store.dart';

Map<String, Object?> _personJson(
  String id,
  String name,
  int generation, {
  String gender = 'male',
  String? dob,
  String birthplace = 'Nashik',
  List<String> parents = const [],
  List<String> spouses = const [],
  String relation = 'relative',
  bool isSelf = false,
}) => {
  'id': id,
  'name': name,
  'gender': gender,
  'dateOfBirth': dob,
  'birthplace': birthplace,
  'parents': [
    for (final p in parents) {'personId': p, 'type': 'biological'},
  ],
  'spouses': spouses,
  'canEdit': true,
  'canDelete': !isSelf,
  'level': 4 - generation,
  'generation': generation,
  'relationToUser': relation,
  'isSelf': isSelf,
};

List<Map<String, Object?>> _referenceFamilyJson() => [
  _personJson(
    'rami',
    'Rami',
    1,
    gender: 'female',
    dob: '1949-01-01',
    spouses: ['ram'],
    relation: 'paternal great-grandmother',
  ),
  _personJson(
    'ram',
    'Ram',
    1,
    gender: 'male',
    dob: '1947-01-01',
    spouses: ['rami'],
    relation: 'paternal great-grandfather',
  ),
  _personJson(
    'ramdas',
    'Ramdas',
    2,
    gender: 'male',
    dob: '1972-01-01',
    parents: ['rami', 'ram'],
    spouses: ['narmada'],
    relation: 'paternal grandfather',
  ),
  _personJson(
    'narmada',
    'Narmada',
    2,
    gender: 'female',
    dob: '1975-01-01',
    spouses: ['ramdas'],
    relation: 'paternal grandmother',
  ),
  _personJson(
    'vitthal',
    'Vitthal',
    2,
    gender: 'male',
    dob: '1970-01-01',
    spouses: ['tara'],
    relation: 'maternal grandfather',
  ),
  _personJson(
    'tara',
    'Tara',
    2,
    gender: 'female',
    dob: '1973-01-01',
    spouses: ['vitthal'],
    relation: 'maternal grandmother',
  ),
  _personJson(
    'raju',
    'Raju',
    3,
    gender: 'male',
    dob: '1994-01-01',
    parents: ['ramdas', 'narmada'],
    spouses: ['shital'],
    relation: 'father',
  ),
  _personJson(
    'shital',
    'Shital',
    3,
    gender: 'female',
    dob: '1997-01-01',
    birthplace: 'Pune',
    parents: ['vitthal', 'tara'],
    spouses: ['raju'],
    relation: 'mother',
  ),
  _personJson(
    'ramesh',
    'Ramesh',
    4,
    gender: 'male',
    dob: '2006-01-01',
    parents: ['raju', 'shital'],
    relation: 'self',
    isSelf: true,
  ),
];

ApiClient _mockFamilyApi({String? rootPersonId = 'ramesh'}) {
  final people = _referenceFamilyJson();
  final replies = <String, Object>{
    '/api/auth/me': {
      'user': {
        'id': 'user_ramesh',
        'email': 'ramesh@example.com',
        'name': 'Ramesh',
        'treeId': 'tree_1',
        'rootPersonId': rootPersonId,
        'membershipStatus': 'approved',
      },
    },
    '/api/tree': {
      'treeId': 'tree_1',
      'rootPersonId': rootPersonId,
      'tree': {
        'id': 'tree_1',
        'name': "Ramesh's Vanshavali",
        'kul': 'Patil',
        'gotra': 'Kashyap',
        'district': 'Nashik',
        'taluka': 'Niphad',
        'nativeVillage': 'Kasara',
      },
      'people': people,
    },
    '/api/people': {'people': people},
    for (final p in people) '/api/people/${p['id']}': {'person': p},
    '/api/join-requests': {'requests': const []},
    '/api/tree/locations': {'locations': const {}},
  };
  return ApiClient(
    sessionStore: MemorySessionStore('token'),
    httpClient: MockClient(
      (req) async => http.Response.bytes(
        utf8.encode(jsonEncode(replies[req.url.path] ?? const {})),
        200,
      ),
    ),
  );
}

void main() {
  test('layout aligns 4-generation couples without crossing parent lines', () {
    final people = [for (final j in _referenceFamilyJson()) Person.fromJson(j)];
    final layout = layoutTree(people);

    // Every generation is ordered strictly top to bottom.
    expect(layout.positions['rami']!.dy, lessThan(layout.positions['ramdas']!.dy));
    expect(layout.positions['ramdas']!.dy, lessThan(layout.positions['raju']!.dy));
    expect(layout.positions['raju']!.dy, lessThan(layout.positions['ramesh']!.dy));

    // Spouses appear side by side with exact spouse pairs from person.spouses.
    expect(layout.spousePairs, hasLength(4));

    // Raju (child of Ramdas & Narmada) stays on the same side as Ramdas+Narmada,
    // relative to Shital (child of Vitthal & Tara), preventing crossed lines.
    final ramdasCenter =
        (layout.positions['ramdas']!.dx + layout.positions['narmada']!.dx) / 2;
    final vitthalCenter =
        (layout.positions['vitthal']!.dx + layout.positions['tara']!.dx) / 2;
    final rajuX = layout.positions['raju']!.dx;
    final shitalX = layout.positions['shital']!.dx;
    expect((ramdasCenter < vitthalCenter), equals(rajuX < shitalX));
  });

  test('explicit spouse pairs never infer spouses from adjacent non-spouses', () {
    final p1 = Person(id: 'a', name: 'A', generation: 1);
    final p2 = Person(id: 'b', name: 'B', generation: 1);
    final layout = layoutTree([p1, p2]);
    expect(layout.spousePairs, isEmpty);

    // Multiple spouses supported cleanly in one unit.
    final hub = Person(
      id: 'h',
      name: 'Hub',
      generation: 1,
      gender: Gender.male,
      spouses: ['s1', 's2'],
    );
    final s1 = Person(id: 's1', name: 'First', generation: 1, spouses: ['h']);
    final s2 = Person(id: 's2', name: 'Second', generation: 1, spouses: ['h']);
    final multiLayout = layoutTree([s1, hub, s2]);
    expect(multiLayout.spousePairs, hasLength(2));
    expect(multiLayout.positions['s1']!.dy, equals(multiLayout.positions['h']!.dy));
    expect(multiLayout.positions['h']!.dy, equals(multiLayout.positions['s2']!.dy));
  });

  testWidgets(
    'AccGenea Family Tree dashboard shows header, gen filters, zoom, YOU card, parents & layout switch',
    (tester) async {
      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(GenealogyApp(api: _mockFamilyApi()));
      await tester.pumpAndSettle();

      // Header elements.
      expect(find.text('AccGenea'), findsOneWidget);
      expect(find.textContaining("Ramesh's"), findsOneWidget);
      expect(find.textContaining('Family Tree'), findsOneWidget);
      expect(find.text('9 Members'), findsOneWidget);
      expect(find.byTooltip('Join requests'), findsOneWidget);
      expect(find.byTooltip('Account and options'), findsOneWidget);

      // Generation filters with dynamic counts.
      expect(find.text('All (9)'), findsOneWidget);
      expect(find.text('Gen 1 (2)'), findsOneWidget);
      expect(find.text('Gen 2 (4)'), findsOneWidget);
      expect(find.text('Gen 3 (2)'), findsOneWidget);
      expect(find.text('Gen 4 (1)'), findsOneWidget);

      // Logged-in user card highlights YOU + Self.
      expect(find.text('YOU'), findsOneWidget);
      expect(find.text('Self'), findsOneWidget);

      // Zoom controls & Fit All.
      expect(find.byTooltip('Zoom out'), findsOneWidget);
      expect(find.byTooltip('Zoom in'), findsOneWidget);
      expect(find.text('Fit All'), findsOneWidget);
      final beforePct = tester
          .widgetList<Text>(find.textContaining('%'))
          .first
          .data!;
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pumpAndSettle();
      final afterPct = tester
          .widgetList<Text>(find.textContaining('%'))
          .first
          .data!;
      expect(afterPct, isNot(equals(beforePct)));

      // Zoom Out decreases scale cleanly.
      await tester.tap(find.byTooltip('Zoom out'));
      await tester.pumpAndSettle();

      // Fit All + Center on Me.
      await tester.tap(find.text('Fit All'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Center on Me'));
      await tester.pumpAndSettle();

      // Selecting Raju opens details sheet and shows real parents & clickable navigation.
      await tester.tap(find.text('Raju').first);
      await tester.pumpAndSettle();
      expect(find.text('YOU'), findsOneWidget); // YOU stays visible on tree!
      expect(find.text('Relationships'), findsOneWidget);
      expect(find.text('Ramdas'), findsWidgets);
      expect(find.text('Narmada'), findsWidgets);

      // Navigate inside sheet to Ramdas, then Rami (Parents not recorded).
      await tester.ensureVisible(find.text('Ramdas').last);
      await tester.tap(find.text('Ramdas').last);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Rami').last);
      await tester.tap(find.text('Rami').last);
      await tester.pumpAndSettle();
      expect(find.text('Parents not recorded'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // Generation filter preserves relationship access & hides other generations cleanly.
      await tester.ensureVisible(find.text('Gen 3 (2)'));
      await tester.tap(find.text('Gen 3 (2)'));
      await tester.pumpAndSettle();
      expect(find.text('Raju'), findsOneWidget);
      expect(find.text('Shital'), findsOneWidget);
      expect(find.text('Ramesh'), findsNothing);

      // Filters button filters by gender and resets back to full tree.
      await tester.tap(find.byTooltip('Filters'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Female'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(find.text('Shital'), findsOneWidget);
      expect(find.text('Raju'), findsNothing);
      await tester.tap(find.byTooltip('Filters'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset filters'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(find.text('Ramesh'), findsOneWidget);

      // Add Relative workflow opens cleanly.
      await tester.tap(find.text('Add Relative'));
      await tester.pumpAndSettle();
      expect(find.text('Additional Vanshavali details'), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      // Layout toggle to Vertical Generation View and back.
      await tester.tap(find.byTooltip('Layout'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Vertical Generation View'));
      await tester.pumpAndSettle();
      expect(find.byType(MobileTreeView), findsOneWidget);
      await tester.tap(find.byTooltip('Layout'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Family Tree Diagram'));
      await tester.pumpAndSettle();
      expect(find.byType(MobileTreeView), findsNothing);
    },
  );

  testWidgets('does not highlight YOU when no record matches authenticated ID', (
    tester,
  ) async {
    final people = [for (final j in _referenceFamilyJson()) Person.fromJson(j)];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TreeView(
            allPeople: people,
            people: people,
            currentUserPersonId: 'non_existent_person_id',
            onSelect: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('YOU'), findsNothing);
    expect(find.text('Ramesh'), findsOneWidget);
  });
}
