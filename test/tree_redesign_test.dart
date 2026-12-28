import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/state/tree_layout_controller.dart';
import 'package:genealogy_application/widgets/tree_layout.dart';
import 'package:genealogy_application/widgets/tree_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

      // Generation dropdown replaces horizontal chips with dynamic counts.
      expect(find.text('All Generations'), findsOneWidget);
      await tester.tap(find.text('All Generations'));
      await tester.pumpAndSettle();
      expect(find.text('Generation 1'), findsOneWidget);
      expect(find.text('Generation 2'), findsOneWidget);
      expect(find.text('Generation 3'), findsOneWidget);
      expect(find.text('Generation 4'), findsOneWidget);
      // Close popup menu back to All Generations.
      await tester.tap(find.text('All Generations').last);
      await tester.pumpAndSettle();

      // Expandable header search: no-match state, clear button, partial/first/last & localized match, selection.
      expect(find.byTooltip('Search'), findsOneWidget);
      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      expect(find.text('Search family member...'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'NobodyMatchingXYZ');
      await tester.pumpAndSettle();
      expect(find.text('No family members found'), findsOneWidget);

      // Clear search resets query cleanly; tapping close again collapses header bar.
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('No family members found'), findsNothing);
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('Search family member...'), findsNothing);

      // Re-open search and test localized transliterated query + partial match selection.
      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'राजू');
      await tester.pumpAndSettle();
      expect(find.text('Raju'), findsWidgets);

      await tester.enterText(find.byType(TextField), 'Raj');
      await tester.pumpAndSettle();
      expect(find.text('Raju'), findsWidgets);
      await tester.tap(find.text('Raju').last);
      await tester.pumpAndSettle();
      expect(find.text('Relationships'), findsOneWidget);
      expect(find.text('Search family member...'), findsNothing);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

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

      // Generation dropdown filter preserves relationship access & hides other generations cleanly.
      await tester.tap(find.text('All Generations'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generation 3').last);
      await tester.pumpAndSettle();
      expect(find.text('Raju'), findsOneWidget);
      expect(find.text('Shital'), findsOneWidget);
      expect(find.text('Ramesh'), findsNothing);

      // Restore All Generations via dropdown.
      await tester.tap(find.text('Generation 3'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('All Generations').last);
      await tester.pumpAndSettle();
      expect(find.text('Ramesh'), findsOneWidget);

      // Re-select Generation 3 before testing Filters sheet.
      await tester.tap(find.text('All Generations'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generation 3').last);
      await tester.pumpAndSettle();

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

      // Layout selector panel: choosing without Apply leaves layout unchanged;
      // choosing Horizontal, Radial, Compact, and Classic with Apply switches cleanly.
      await tester.tap(find.byTooltip('Layout'));
      await tester.pumpAndSettle();
      expect(find.text('Choose Family Tree Layout'), findsOneWidget);
      expect(
        find.text('View your family tree in different visual styles.'),
        findsOneWidget,
      );
      expect(find.text('Classic Family Tree'), findsOneWidget);
      expect(find.text('Horizontal Family Tree'), findsOneWidget);
      expect(find.text('Radial Family Tree'), findsOneWidget);
      expect(find.text('Compact Hierarchy'), findsOneWidget);
      expect(find.text('Generation Card Tree'), findsOneWidget);
      expect(
        find.text('Clear, card-based tree with generation-wise members.'),
        findsOneWidget,
      );

      // Tapping Horizontal then closing without Apply keeps Classic active.
      await tester.tap(find.text('Horizontal Family Tree'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Choose Family Tree Layout'), findsNothing);
      expect(find.text('YOU'), findsOneWidget);

      // Switching through all 5 layouts via Apply preserves data, YOU badge, and controls.
      for (final optionTitle in [
        'Horizontal Family Tree',
        'Radial Family Tree',
        'Compact Hierarchy',
        'Generation Card Tree',
        'Classic Family Tree',
      ]) {
        await tester.tap(find.byTooltip('Layout'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(optionTitle));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Apply'));
        await tester.pumpAndSettle();

        expect(find.text('YOU'), findsOneWidget);
        expect(find.text('Self'), findsOneWidget);
        expect(find.text('Raju'), findsOneWidget);
        expect(find.byTooltip('Zoom in'), findsOneWidget);
        expect(find.byTooltip('Zoom out'), findsOneWidget);
        expect(find.text('Fit All'), findsOneWidget);
        expect(find.byTooltip('Center on Me'), findsOneWidget);
      }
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

  testWidgets(
    'lays out and renders wide 5-generation multi-branch tree without clamp ArgumentError',
    (tester) async {
      final people = [
        for (final j in [
          _personJson('supdu', 'Supdu Aanand', 1),
          _personJson(
            'narayan',
            'Narayan Supdu',
            2,
            parents: ['supdu'],
            spouses: ['meenabai'],
          ),
          _personJson(
            'meenabai',
            'Meenabai Narayan',
            2,
            gender: 'female',
            spouses: ['narayan'],
          ),
          _personJson('damu', 'Damu Supdu', 2, parents: ['supdu']),
          _personJson('keshav', 'Keshav Supdu', 2, parents: ['supdu']),
          _personJson('kashinath', 'Kashinath Supdu', 2, parents: ['supdu']),
          _personJson('vasant', 'Vasant Supdu', 2, parents: ['supdu']),
          _personJson(
            'ramesh',
            'Ramesh Narayan',
            3,
            parents: ['narayan', 'meenabai'],
          ),
          _personJson(
            'ravindra',
            'Ravindra Narayan',
            3,
            parents: ['narayan', 'meenabai'],
          ),
          _personJson('chandrakant', 'Chandrakant Damu', 3, parents: ['damu']),
          _personJson('ramkrishna', 'Ramkrishna Keshav', 3, parents: ['keshav']),
          _personJson('prakash', 'Prakash Keshav', 3, parents: ['keshav']),
          _personJson('atul', 'Atul Vasant', 3, parents: ['vasant']),
          _personJson(
            'gaurav',
            'Gaurav Ramesh',
            4,
            parents: ['ramesh'],
            relation: 'self',
            isSelf: true,
          ),
          _personJson('akshay', 'Akshay Ramesh', 4, parents: ['ramesh']),
          _personJson('pushkar', 'Pushkar Ravindra', 4, parents: ['ravindra']),
          _personJson(
            'bhumeeka',
            'Bhumeeka Ravindra',
            4,
            gender: 'female',
            parents: ['ravindra'],
          ),
          _personJson('nilesh', 'Nilesh Ramkrishna', 4, parents: ['ramkrishna']),
          _personJson('chetan', 'Chetan Ramkrishna', 4, parents: ['ramkrishna']),
          _personJson('dinesh', 'Dinesh Prakash', 4, parents: ['prakash']),
          _personJson('tatva', 'Tatva Gaurav', 5, parents: ['gaurav']),
        ])
          Person.fromJson(j),
      ];

      final layout = layoutTree(people);
      expect(layout.positions, hasLength(21));

      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: TreeView(
              allPeople: people,
              people: people,
              currentUserPersonId: 'gaurav',
              onSelect: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('YOU'), findsOneWidget);
      expect(find.text('Supdu Aanand'), findsOneWidget);
      expect(find.text('Tatva Gaurav'), findsOneWidget);
    },
  );

  test('all four layouts place every member without overlaps and preserve relationships', () {
    final sample = [for (final j in _referenceFamilyJson()) Person.fromJson(j)];

    void expectNoOverlaps(TreeLayout layout, int expectedCount) {
      expect(layout.positions, hasLength(expectedCount));
      final rects = [for (final p in layout.positions.values) p & layout.cardSize];
      for (var i = 0; i < rects.length; i++) {
        expect(rects[i].left, greaterThanOrEqualTo(0));
        expect(rects[i].top, greaterThanOrEqualTo(0));
        for (var j = i + 1; j < rects.length; j++) {
          expect(
            rects[i].overlaps(rects[j]),
            isFalse,
            reason: 'Overlap in ${layout.mode} between card $i and $j',
          );
        }
      }
    }

    // 1. Classic
    final classic = layoutTreeForMode(sample, TreeLayoutMode.classic);
    expectNoOverlaps(classic, sample.length);
    expect(classic.positions['ramdas']!.dy, lessThan(classic.positions['raju']!.dy));
    expect(classic.spousePairs, hasLength(4));

    // 2. Horizontal: generations flow left to right; spouses stacked vertically.
    final horizontal = layoutTreeForMode(sample, TreeLayoutMode.horizontal);
    expectNoOverlaps(horizontal, sample.length);
    expect(horizontal.positions['rami']!.dx, lessThan(horizontal.positions['ramdas']!.dx));
    expect(horizontal.positions['ramdas']!.dx, lessThan(horizontal.positions['raju']!.dx));
    expect(horizontal.positions['raju']!.dx, lessThan(horizontal.positions['ramesh']!.dx));
    expect(horizontal.positions['raju']!.dx, equals(horizontal.positions['shital']!.dx));
    expect(
      (horizontal.positions['raju']!.dy - horizontal.positions['shital']!.dy).abs(),
      equals(horizontalNodeSize.height + horizontalSpouseGap),
    );

    // 3. Radial: centers on requested person and recalculates when focus changes.
    final radialRamesh = layoutTreeForMode(
      sample,
      TreeLayoutMode.radial,
      focusPersonId: 'ramesh',
    );
    expectNoOverlaps(radialRamesh, sample.length);
    expect(radialRamesh.radialCenterId, equals('ramesh'));
    final radialRaju = layoutTreeForMode(
      sample,
      TreeLayoutMode.radial,
      focusPersonId: 'raju',
    );
    expectNoOverlaps(radialRaju, sample.length);
    expect(radialRaju.radialCenterId, equals('raju'));
    expect(
      radialRaju.positions['raju'],
      isNot(equals(radialRamesh.positions['raju'])),
    );

    // 4. Compact: smaller cards and tighter bounding box than Classic.
    final compact = layoutTreeForMode(sample, TreeLayoutMode.compact);
    expectNoOverlaps(compact, sample.length);
    expect(compact.cardSize.width, lessThan(classic.cardSize.width));
    expect(compact.size.width, lessThan(classic.size.width));
    expect(compact.size.height, lessThan(classic.size.height));
  });

  test('radial layout places extended 21-member family without card overlap', () {
    final large = [
      for (final j in [
        _personJson('supdu', 'Supdu Aanand', 1),
        _personJson('narayan', 'Narayan Supdu', 2, parents: ['supdu'], spouses: ['meenabai']),
        _personJson('meenabai', 'Meenabai Narayan', 2, gender: 'female', spouses: ['narayan']),
        _personJson('damu', 'Damu Supdu', 2, parents: ['supdu']),
        _personJson('keshav', 'Keshav Supdu', 2, parents: ['supdu']),
        _personJson('kashinath', 'Kashinath Supdu', 2, parents: ['supdu']),
        _personJson('vasant', 'Vasant Supdu', 2, parents: ['supdu']),
        _personJson('ramesh', 'Ramesh Narayan', 3, parents: ['narayan', 'meenabai']),
        _personJson('ravindra', 'Ravindra Narayan', 3, parents: ['narayan', 'meenabai']),
        _personJson('chandrakant', 'Chandrakant Damu', 3, parents: ['damu']),
        _personJson('ramkrishna', 'Ramkrishna Keshav', 3, parents: ['keshav']),
        _personJson('prakash', 'Prakash Keshav', 3, parents: ['keshav']),
        _personJson('atul', 'Atul Vasant', 3, parents: ['vasant']),
        _personJson('gaurav', 'Gaurav Ramesh', 4, parents: ['ramesh'], relation: 'self', isSelf: true),
        _personJson('akshay', 'Akshay Ramesh', 4, parents: ['ramesh']),
        _personJson('pushkar', 'Pushkar Ravindra', 4, parents: ['ravindra']),
        _personJson('bhumeeka', 'Bhumeeka Ravindra', 4, gender: 'female', parents: ['ravindra']),
        _personJson('nilesh', 'Nilesh Ramkrishna', 4, parents: ['ramkrishna']),
        _personJson('chetan', 'Chetan Ramkrishna', 4, parents: ['ramkrishna']),
        _personJson('dinesh', 'Dinesh Prakash', 4, parents: ['prakash']),
        _personJson('tatva', 'Tatva Gaurav', 5, parents: ['gaurav']),
      ])
        Person.fromJson(j),
    ];

    for (final mode in TreeLayoutMode.values) {
      final layout = layoutTreeForMode(large, mode, focusPersonId: 'gaurav');
      expect(layout.positions, hasLength(21));
      final rects = [for (final p in layout.positions.values) p & layout.cardSize];
      for (var i = 0; i < rects.length; i++) {
        for (var j = i + 1; j < rects.length; j++) {
          expect(
            rects[i].overlaps(rects[j]),
            isFalse,
            reason: 'Overlap in $mode for 21-member tree ($i vs $j)',
          );
        }
      }
    }
  });

  testWidgets(
    'selected layout persists across restarts and avoids extra API calls on switch',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      var treeCalls = 0;
      final people = _referenceFamilyJson();
      ApiClient buildApi() => ApiClient(
        sessionStore: MemorySessionStore('token'),
        httpClient: MockClient((req) async {
          if (req.url.path == '/api/tree') treeCalls++;
          final replies = <String, Object>{
            '/api/auth/me': {
              'user': {
                'id': 'user_ramesh',
                'email': 'ramesh@example.com',
                'name': 'Ramesh',
                'treeId': 'tree_1',
                'rootPersonId': 'ramesh',
                'membershipStatus': 'approved',
              },
            },
            '/api/tree': {
              'treeId': 'tree_1',
              'rootPersonId': 'ramesh',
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
          return http.Response.bytes(
            utf8.encode(jsonEncode(replies[req.url.path] ?? const {})),
            200,
          );
        }),
      );

      final firstController = TreeLayoutController();
      await firstController.restore();
      expect(firstController.mode, TreeLayoutMode.classic);

      await tester.pumpWidget(
        GenealogyApp(api: buildApi(), treeLayoutController: firstController),
      );
      await tester.pumpAndSettle();

      final callsAfterLoad = treeCalls;
      expect(callsAfterLoad, equals(1));

      // Switch to Radial and tap Apply.
      await tester.tap(find.byTooltip('Layout'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Radial Family Tree'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(firstController.mode, TreeLayoutMode.radial);
      expect(treeCalls, equals(callsAfterLoad));

      // Tapping another person in Radial mode recalculates around them and opens details.
      await tester.tap(find.text('Raju').first);
      await tester.pumpAndSettle();
      expect(find.text('Relationships'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // Search & Generation filter work in Radial mode.
      await tester.tap(find.text('All Generations'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generation 3').last);
      await tester.pumpAndSettle();
      expect(find.text('Raju'), findsOneWidget);
      expect(find.text('Ramesh'), findsNothing);

      // Center on Me restores YOU in Radial mode.
      await tester.tap(find.byTooltip('Center on Me'));
      await tester.pumpAndSettle();
      expect(find.text('YOU'), findsOneWidget);
      expect(find.text('Ramesh'), findsOneWidget);

      // Simulate cold restart with a fresh TreeLayoutController reading SharedPreferences.
      final restoredController = TreeLayoutController();
      await restoredController.restore();
      expect(restoredController.mode, TreeLayoutMode.radial);

      await tester.pumpWidget(
        GenealogyApp(api: buildApi(), treeLayoutController: restoredController),
      );
      await tester.pumpAndSettle();
      expect(restoredController.mode, TreeLayoutMode.radial);
      expect(find.text('YOU'), findsOneWidget);
    },
  );

  test('Generation Card Tree lays out 9-member and 21-member trees accurately without overlaps', () {
    final samplePeople = [
      for (final j in _referenceFamilyJson()) Person.fromJson(j),
    ];
    final sampleLayout = layoutTreeForMode(
      samplePeople,
      TreeLayoutMode.generationCard,
    );
    expect(sampleLayout.mode, TreeLayoutMode.generationCard);
    expect(sampleLayout.cardSize, generationCardNodeSize);
    expect(sampleLayout.positions, hasLength(9));
    expect(sampleLayout.spousePairs, hasLength(4));
    expect([
      for (final row in sampleLayout.rows) row.people.length,
    ], [2, 4, 2, 1]);
    final ramdasMid =
        (sampleLayout.positions['ramdas']!.dx +
            sampleLayout.positions['narmada']!.dx) /
        2;
    final vitthalMid =
        (sampleLayout.positions['vitthal']!.dx +
            sampleLayout.positions['tara']!.dx) /
        2;
    expect(
      (sampleLayout.positions['raju']!.dx - ramdasMid).abs(),
      lessThan((sampleLayout.positions['raju']!.dx - vitthalMid).abs()),
    );
    expect(
      (sampleLayout.positions['shital']!.dx - vitthalMid).abs(),
      lessThan((sampleLayout.positions['shital']!.dx - ramdasMid).abs()),
    );
    expect(
      sampleLayout.positions['rami']!.dy,
      lessThan(sampleLayout.positions['ramdas']!.dy),
    );
    expect(
      sampleLayout.positions['ramdas']!.dy,
      lessThan(sampleLayout.positions['raju']!.dy),
    );
    expect(
      sampleLayout.positions['raju']!.dy,
      lessThan(sampleLayout.positions['ramesh']!.dy),
    );

    final sampleRects = [
      for (final p in samplePeople)
        Rect.fromLTWH(
          sampleLayout.positions[p.id]!.dx,
          sampleLayout.positions[p.id]!.dy,
          sampleLayout.cardSize.width,
          sampleLayout.cardSize.height,
        ),
    ];
    for (var i = 0; i < sampleRects.length; i++) {
      for (var j = i + 1; j < sampleRects.length; j++) {
        expect(sampleRects[i].overlaps(sampleRects[j]), isFalse);
      }
    }

    final widePeople = [
      for (final j in [
        _personJson('supdu', 'Supdu Aanand', 1),
        _personJson(
          'narayan',
          'Narayan Supdu',
          2,
          parents: ['supdu'],
          spouses: ['meenabai'],
        ),
        _personJson(
          'meenabai',
          'Meenabai Narayan',
          2,
          gender: 'female',
          spouses: ['narayan'],
        ),
        _personJson('damu', 'Damu Supdu', 2, parents: ['supdu']),
        _personJson('keshav', 'Keshav Supdu', 2, parents: ['supdu']),
        _personJson('kashinath', 'Kashinath Supdu', 2, parents: ['supdu']),
        _personJson('vasant', 'Vasant Supdu', 2, parents: ['supdu']),
        _personJson(
          'ramesh',
          'Ramesh Narayan',
          3,
          parents: ['narayan', 'meenabai'],
        ),
        _personJson(
          'ravindra',
          'Ravindra Narayan',
          3,
          parents: ['narayan', 'meenabai'],
        ),
        _personJson('chandrakant', 'Chandrakant Damu', 3, parents: ['damu']),
        _personJson('ramkrishna', 'Ramkrishna Keshav', 3, parents: ['keshav']),
        _personJson('prakash', 'Prakash Keshav', 3, parents: ['keshav']),
        _personJson('atul', 'Atul Vasant', 3, parents: ['vasant']),
        _personJson(
          'gaurav',
          'Gaurav Ramesh',
          4,
          parents: ['ramesh'],
          relation: 'self',
          isSelf: true,
        ),
        _personJson('akshay', 'Akshay Ramesh', 4, parents: ['ramesh']),
        _personJson('pushkar', 'Pushkar Ravindra', 4, parents: ['ravindra']),
        _personJson(
          'bhumeeka',
          'Bhumeeka Ravindra',
          4,
          gender: 'female',
          parents: ['ravindra'],
        ),
        _personJson('nilesh', 'Nilesh Ramkrishna', 4, parents: ['ramkrishna']),
        _personJson('chetan', 'Chetan Ramkrishna', 4, parents: ['ramkrishna']),
        _personJson('dinesh', 'Dinesh Prakash', 4, parents: ['prakash']),
        _personJson('tatva', 'Tatva Gaurav', 5, parents: ['gaurav']),
      ])
        Person.fromJson(j),
    ];

    final wideLayout = layoutTreeForMode(
      widePeople,
      TreeLayoutMode.generationCard,
    );
    expect(wideLayout.positions, hasLength(21));
    final wideRects = [
      for (final p in widePeople)
        Rect.fromLTWH(
          wideLayout.positions[p.id]!.dx,
          wideLayout.positions[p.id]!.dy,
          wideLayout.cardSize.width,
          wideLayout.cardSize.height,
        ),
    ];
    for (var i = 0; i < wideRects.length; i++) {
      for (var j = i + 1; j < wideRects.length; j++) {
        expect(wideRects[i].overlaps(wideRects[j]), isFalse);
      }
    }
  });

  testWidgets(
    'Generation Card Tree supports Apply workflow, generation headers, YOU badge, filters, zoom, search, and selection',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final layoutController = TreeLayoutController();
      await layoutController.restore();

      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        GenealogyApp(
          api: _mockFamilyApi(),
          treeLayoutController: layoutController,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Layout'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generation Card Tree'));
      await tester.pumpAndSettle();
      // Closing before Apply does not apply yet.
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(
        layoutController.modeFor(TreeLayoutScope.user),
        TreeLayoutMode.classic,
      );

      // Re-open, select Generation Card Tree, and tap Apply.
      await tester.tap(find.byTooltip('Layout'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generation Card Tree'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(
        layoutController.modeFor(TreeLayoutScope.user),
        TreeLayoutMode.generationCard,
      );
      expect(
        layoutController.modeFor(TreeLayoutScope.admin),
        TreeLayoutMode.classic,
      );
      expect(find.text('YOU'), findsOneWidget);
      expect(find.text('Self'), findsOneWidget);
      expect(find.text('Pune'), findsWidgets);

      // Generation dropdown filter and reset.
      await tester.tap(find.text('All Generations'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generation 2').last);
      await tester.pumpAndSettle();
      expect(find.text('Ramdas'), findsOneWidget);
      expect(find.text('Ramesh'), findsNothing);
      await tester.tap(find.text('Generation 2'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('All Generations').last);
      await tester.pumpAndSettle();

      // Fit All, Zoom In, Center on Me, Search, and Member selection all work.
      await tester.tap(find.text('Fit All'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Center on Me'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Shital');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Shital').last);
      await tester.pumpAndSettle();
      expect(find.text('Relationships'), findsOneWidget);
      expect(find.text('Pune'), findsWidgets);
    },
  );
}
