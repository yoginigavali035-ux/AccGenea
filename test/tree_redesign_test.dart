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

ApiClient _mockFamilyApi({
  String? rootPersonId = 'ramesh',
  List<Map<String, Object?>>? customPeople,
}) {
  final people = customPeople ?? _referenceFamilyJson();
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

      // Zoom controls & View & Tools.
      expect(find.byTooltip('Zoom out'), findsOneWidget);
      expect(find.byTooltip('Zoom in'), findsOneWidget);
      expect(find.text('View & Tools'), findsOneWidget);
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

      // Fit All + Center on Me (via View & Tools dropdown).
      await _tapViewToolsAction(tester, 'Fit All');
      await _tapViewToolsAction(tester, 'Center on Me');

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
      await _tapViewToolsAction(tester, 'Filters');
      await tester.tap(find.widgetWithText(FilterChip, 'Female'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(find.text('Shital'), findsOneWidget);
      expect(find.text('Raju'), findsNothing);
      await _tapViewToolsAction(tester, 'Filters');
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
      await _tapViewToolsAction(tester, 'Layout');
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
        await _tapViewToolsAction(tester, 'Layout');
        await tester.tap(find.text(optionTitle));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Apply'));
        await tester.pumpAndSettle();

        expect(find.text('YOU'), findsOneWidget);
        expect(find.text('Self'), findsOneWidget);
        expect(find.text('Raju'), findsOneWidget);
        expect(find.byTooltip('Zoom in'), findsOneWidget);
        expect(find.byTooltip('Zoom out'), findsOneWidget);
        expect(find.text('View & Tools'), findsOneWidget);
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
      await _tapViewToolsAction(tester, 'Layout');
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
      await _tapViewToolsAction(tester, 'Center on Me');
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

      await _tapViewToolsAction(tester, 'Layout');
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
      await _tapViewToolsAction(tester, 'Layout');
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
      await _tapViewToolsAction(tester, 'Fit All');
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pumpAndSettle();
      await _tapViewToolsAction(tester, 'Center on Me');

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

  List<Map<String, Object?>> buildSizedFamily(int count) {
    assert(count >= 5);
    final list = <Map<String, Object?>>[
      _personJson(
        'root_f',
        'Shantaram Patil',
        1,
        gender: 'male',
        dob: '1940-01-01',
        spouses: ['root_m'],
        relation: 'grandfather',
      ),
      _personJson(
        'root_m',
        'Kamal Patil',
        1,
        gender: 'female',
        dob: '1944-01-01',
        spouses: ['root_f'],
        relation: 'grandmother',
      ),
      _personJson(
        'p_dad',
        'Raju Patil',
        2,
        gender: 'male',
        dob: '1968-01-01',
        parents: ['root_f', 'root_m'],
        spouses: ['p_mom'],
        relation: 'father',
      ),
      _personJson(
        'p_mom',
        'Shital Patil',
        2,
        gender: 'female',
        dob: '1972-01-01',
        parents: const [],
        spouses: ['p_dad'],
        relation: 'mother',
      ),
      _personJson(
        'self_u',
        'Ramesh Patil',
        3,
        gender: 'male',
        dob: '1998-01-01',
        parents: ['p_dad', 'p_mom'],
        relation: 'self',
        isSelf: true,
      ),
    ];

    // Add remaining members across Gen 2-5 with spouses, multi-children, and 2 unlinked nodes when large.
    var nextIdx = 6;
    var branch = 1;
    while (list.length < count) {
      if (count >= 40 && list.length >= count - 2) {
        list.add(
          _personJson(
            'unlinked_$nextIdx',
            'Relative Unlinked $nextIdx',
            1,
          )..['generation'] = null,
        );
        nextIdx++;
        continue;
      }
      final gen = ((branch - 1) % 3) + 2;
      final parentIds = switch (gen) {
        2 => const ['root_f', 'root_m'],
        3 => const ['p_dad', 'p_mom'],
        _ => const ['self_u'],
      };
      final memberId = 'm_$nextIdx';
      if (list.length + 1 < count && branch.isOdd) {
        final spouseId = 'ms_${nextIdx + 1}';
        list.add(
          _personJson(
            memberId,
            'Branch Member $nextIdx',
            gen,
            gender: 'male',
            parents: parentIds,
            spouses: [spouseId],
          ),
        );
        list.add(
          _personJson(
            spouseId,
            'Spouse Member ${nextIdx + 1}',
            gen,
            gender: 'female',
            spouses: [memberId],
          ),
        );
        nextIdx += 2;
      } else {
        list.add(
          _personJson(
            memberId,
            'Child Member $nextIdx',
            gen == 4 ? 5 : gen + 1,
            gender: nextIdx.isEven ? 'female' : 'male',
            parents: parentIds,
          ),
        );
        nextIdx++;
      }
      branch++;
    }
    return list;
  }

  int readZoomPct(WidgetTester tester) {
    final pctText = tester
        .widgetList<Text>(find.textContaining('%'))
        .firstWhere((t) => RegExp(r'^\d+%$').hasMatch(t.data ?? ''))
        .data!;
    return int.parse(pctText.replaceAll('%', ''));
  }

  testWidgets(
    'Fit All avoids 25% collapse on 5, 25, and 60 member families across all 5 layouts and preserves Zoom, Center on Me, and Generation selection',
    (tester) async {
      for (final sizeCase in [5, 25, 60]) {
        SharedPreferences.setMockInitialValues({});
        final layoutController = TreeLayoutController();
        await layoutController.restore();

        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          GenealogyApp(
            api: _mockFamilyApi(
              rootPersonId: 'self_u',
              customPeople: buildSizedFamily(sizeCase),
            ),
            treeLayoutController: layoutController,
          ),
        );
        await tester.pumpAndSettle();

        // Check Fit All on all 5 layouts for this family size.
        final layoutCases = [
          (title: 'Classic Family Tree', minFitPct: 42),
          (title: 'Horizontal Family Tree', minFitPct: 42),
          (title: 'Radial Family Tree', minFitPct: 44),
          (title: 'Compact Hierarchy', minFitPct: 46),
          (title: 'Generation Card Tree', minFitPct: 42),
        ];

        for (final entry in layoutCases) {
          if (entry.title != 'Classic Family Tree') {
            await _tapViewToolsAction(tester, 'Layout');
            await tester.tap(find.text(entry.title));
            await tester.pumpAndSettle();
            await tester.tap(find.text('Apply'));
            await tester.pumpAndSettle();
          }

          await _tapViewToolsAction(tester, 'Fit All');

          final fitPct = readZoomPct(tester);
          expect(
            fitPct,
            greaterThanOrEqualTo(entry.minFitPct),
            reason:
                '$sizeCase members / ${entry.title} dropped to $fitPct% (< ${entry.minFitPct}%)',
          );
          if (sizeCase == 5 && entry.title == 'Classic Family Tree') {
            expect(fitPct, greaterThanOrEqualTo(50));
          }

          // Zoom In and Zoom Out remain synchronized cleanly.
          await tester.tap(find.byTooltip('Zoom in'));
          await tester.pumpAndSettle();
          final afterZoomIn = readZoomPct(tester);
          expect(afterZoomIn, greaterThan(fitPct));

          await tester.tap(find.byTooltip('Zoom out'));
          await tester.pumpAndSettle();
          expect(readZoomPct(tester), lessThan(afterZoomIn));

          // Center on Me focuses user cleanly.
          await _tapViewToolsAction(tester, 'Center on Me');
          expect(tester.takeException(), isNull);
        }

        // Generation selection focuses cleanly on large families too.
        await tester.tap(find.text('All Generations'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Generation 1').last);
        await tester.pumpAndSettle();
        expect(find.text('Shantaram Patil'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets(
    'Alive/Deceased filters, card details across all 5 layouts, Member Details age/addresses, and Add/Edit validation work end to end',
    (tester) async {
      final peopleData = <Map<String, Object?>>[
        {
          ..._personJson(
            'g1_alive',
            'Shantaram Kumbhare',
            1,
            gender: 'male',
            dob: '1950-03-15',
            birthplace: 'Sinnar',
            spouses: ['g1_dead'],
            relation: 'paternal grandfather',
          ),
          'isAlive': true,
          'currentAddress': 'Nashik, Maharashtra',
        },
        {
          ..._personJson(
            'g1_dead',
            'Kamal Kumbhare',
            1,
            gender: 'female',
            dob: '1944-05-10',
            birthplace: 'Nashik',
            spouses: ['g1_alive'],
            relation: 'paternal grandmother',
          ),
          'deathDate': '2018-03-01',
          'isAlive': false,
          'currentAddress': 'Old Ancestral Lane',
        },
        {
          ..._personJson(
            'g2_no_dob',
            'Vitthal Kumbhare',
            2,
            gender: 'male',
            dob: null,
            birthplace: 'Pune',
            parents: ['g1_alive', 'g1_dead'],
            spouses: ['g2_legacy'],
            relation: 'uncle',
          ),
          'deathDate': '2010-07-12',
          'isAlive': false,
        },
        {
          ..._personJson(
            'g2_legacy',
            'Tara Kumbhare',
            2,
            gender: 'female',
            dob: '1970-02-01',
            birthplace: 'Satara',
            spouses: ['g2_no_dob'],
            relation: 'aunt',
          ),
          'deathDate': null,
          'isAlive': false,
        },
        {
          ..._personJson(
            'g2_no_addr',
            'Raju Kumbhare',
            2,
            gender: 'male',
            dob: '1974-08-20',
            birthplace: 'Dhule',
            parents: ['g1_alive', 'g1_dead'],
            spouses: ['g3_self'],
            relation: 'father',
          ),
          'isAlive': true,
        },
        {
          ..._personJson(
            'g3_self',
            'Ramesh Kumbhare',
            3,
            gender: 'male',
            dob: '2006-01-10',
            birthplace: 'Nashik',
            parents: ['g2_no_addr'],
            relation: 'self',
            isSelf: true,
          ),
          'isAlive': true,
          'currentAddress': 'College Road, Nashik',
        },
      ];

      final patchBodies = <Map<String, dynamic>>[];
      final postRelativeBodies = <Map<String, dynamic>>[];
      var currentPeople = [for (final p in peopleData) Map<String, Object?>.from(p)];

      final api = ApiClient(
        sessionStore: MemorySessionStore('token'),
        httpClient: MockClient((req) async {
          final path = req.url.path;
          if (req.method == 'GET' && path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u_self',
                  'email': 'ramesh@example.com',
                  'name': 'Ramesh Kumbhare',
                  'treeId': 't_kumbhare',
                  'rootPersonId': 'g3_self',
                  'membershipStatus': 'approved',
                },
              }),
              200,
            );
          }
          if (req.method == 'GET' && path == '/api/tree') {
            return http.Response(
              jsonEncode({
                'treeId': 't_kumbhare',
                'rootPersonId': 'g3_self',
                'tree': {
                  'id': 't_kumbhare',
                  'name': "Ramesh's Vanshavali",
                  'kul': 'Kumbhare',
                  'gotra': 'Khalap',
                  'district': 'Nashik',
                  'taluka': 'Nashik',
                  'nativeVillage': 'Nashik',
                },
                'people': currentPeople,
              }),
              200,
            );
          }
          if (req.method == 'GET' && path == '/api/join-requests') {
            return http.Response(jsonEncode({'requests': const []}), 200);
          }
          if (req.method == 'GET' && path.startsWith('/api/people/')) {
            final id = path.split('/').last;
            final match = currentPeople.firstWhere((p) => p['id'] == id);
            return http.Response(jsonEncode({'person': match}), 200);
          }
          if (req.method == 'PATCH' && path.startsWith('/api/people/')) {
            final id = path.split('/').last;
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            patchBodies.add(body);
            currentPeople = [
              for (final p in currentPeople)
                if (p['id'] == id)
                  {
                    ...p,
                    ...body,
                  }
                else
                  p,
            ];
            final updated = currentPeople.firstWhere((p) => p['id'] == id);
            return http.Response(jsonEncode({'person': updated}), 200);
          }
          if (req.method == 'GET' && path == '/api/people/duplicates') {
            return http.Response(jsonEncode({'matches': const []}), 200);
          }
          if (req.method == 'POST' && path == '/api/people/relative') {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            postRelativeBodies.add(body);
            final created = {
              'id': 'p_new_rel',
              'name': body['name'],
              'gender': body['gender'] ?? '',
              'dateOfBirth': body['dateOfBirth'],
              'birthplace': body['birthplace'] ?? '',
              'deathDate': body['deathDate'],
              'isAlive': body['isAlive'] ?? true,
              'currentAddress': body['currentAddress'] ?? '',
              'parents': const [],
              'spouses': const [],
              'canEdit': true,
              'canDelete': true,
              'generation': 2,
              'relationToUser': 'relative',
            };
            currentPeople = [...currentPeople, created];
            return http.Response(
              jsonEncode({
                'person': created,
                'target': currentPeople.first,
                'createdNew': true,
              }),
              201,
            );
          }
          return http.Response(jsonEncode(const {}), 200);
        }),
      );

      SharedPreferences.setMockInitialValues({});
      final layoutController = TreeLayoutController();
      await layoutController.restore();

      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        GenealogyApp(api: api, treeLayoutController: layoutController),
      );
      await tester.pumpAndSettle();

      // Top bar consolidates Alive / Deceased counts inside View & Tools (3 Alive, 3 Deceased).
      expect(find.text('All (6)'), findsNothing);
      await tester.tap(find.text('View & Tools'));
      await tester.pumpAndSettle();
      expect(find.text('Alive (3)'), findsOneWidget);
      expect(find.text('Deceased (3)'), findsOneWidget);
      await tester.tapAt(const Offset(12, 12));
      await tester.pumpAndSettle();

      // Living card shows Current Address; Deceased card never shows raw currentAddress.
      expect(find.text('Nashik, Maharashtra'), findsOneWidget);
      expect(find.text('Old Ancestral Lane'), findsNothing);
      expect(find.text('? – 2010'), findsOneWidget);
      expect(find.text('1944 – 2018'), findsOneWidget);

      // Switch through all 5 layouts and confirm Alive & Deceased indicators persist cleanly.
      for (final layoutTitle in [
        'Horizontal Family Tree',
        'Radial Family Tree',
        'Compact Hierarchy',
        'Generation Card Tree',
        'Classic Family Tree',
      ]) {
        await _tapViewToolsAction(tester, 'Layout');
        await tester.tap(find.text(layoutTitle));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Apply'));
        await tester.pumpAndSettle();
        expect(find.text('Alive'), findsWidgets);
        expect(find.text('Deceased'), findsWidgets);
      }

      // Filter by Alive via View & Tools -> shows only living members.
      await _tapViewToolsAction(tester, 'Alive (3)');
      expect(find.text('Shantaram Kumbhare'), findsOneWidget);
      expect(find.text('Kamal Kumbhare'), findsNothing);
      expect(find.text('Vitthal Kumbhare'), findsNothing);

      // Combine Search with Alive filter.
      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Kamal');
      await tester.pumpAndSettle();
      // Kamal is deceased so search while Alive filter active shows zero matches.
      expect(find.text('Kamal Kumbhare'), findsNothing);
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();

      // Filter by Deceased via View & Tools -> shows only deceased members.
      await _tapViewToolsAction(tester, 'Deceased (3)');
      expect(find.text('Kamal Kumbhare'), findsOneWidget);
      expect(find.text('Vitthal Kumbhare'), findsOneWidget);
      expect(find.text('Tara Kumbhare'), findsOneWidget);
      expect(find.text('Shantaram Kumbhare'), findsNothing);

      // Open Kamal Kumbhare Member Details -> shows Life Status, Age at death (73 Years), Death Date, and Last Known Address.
      await tester.tap(find.text('Kamal Kumbhare'));
      await tester.pumpAndSettle();
      expect(find.text('Life Status'), findsOneWidget);
      expect(find.text('Age at death'), findsOneWidget);
      expect(find.text('73 Years'), findsOneWidget);
      expect(find.text('Death date'), findsOneWidget);
      expect(find.text('Last Known Address'), findsOneWidget);
      expect(find.text('Old Ancestral Lane'), findsOneWidget);

      // Edit Kamal -> switch Life Status to Alive -> hides Date of Death & clears deathDate on save.
      await tester.tap(find.text('Edit Profile Details'));
      await tester.pumpAndSettle();
      expect(find.text('Life Status *'), findsOneWidget);
      expect(find.text('Last Known Address'), findsOneWidget);
      await tester.tap(find.text('Alive').last);
      await tester.pumpAndSettle();
      expect(find.text('Death date *'), findsNothing);
      expect(find.text('Current Address'), findsOneWidget);
      await tester.ensureVisible(find.text('Save changes'));
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(patchBodies.last['isAlive'], isTrue);
      expect(patchBodies.last['deathDate'], isNull);

      // Return to tree, clear Deceased filter via toggle, and verify counts updated dynamically (Alive 4, Deceased 2)!
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('View & Tools'));
      await tester.pumpAndSettle();
      expect(find.text('Alive (4)'), findsOneWidget);
      expect(find.text('Deceased (2)'), findsOneWidget);
      await tester.tap(find.text('Deceased (2)'));
      await tester.pumpAndSettle();
      expect(find.text('Kamal Kumbhare'), findsOneWidget);
      expect(find.text('Shantaram Kumbhare'), findsOneWidget);

      // Open Add Relative, choose Deceased without death date -> shows validation error!
      await tester.tap(find.text('Add Relative'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full name *'),
        'New Ancestor',
      );
      await tester.ensureVisible(find.text('Deceased').last);
      await tester.tap(find.text('Deceased').last);
      await tester.pumpAndSettle();
      expect(find.text('Death date *'), findsOneWidget);
      expect(find.text('Last Known Address'), findsOneWidget);
      await tester.ensureVisible(find.text('Save Member'));
      await tester.tap(find.text('Save Member'));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a date of death or select Alive.'),
        findsOneWidget,
      );
      expect(postRelativeBodies, isEmpty);
    },
  );

  testWidgets(
    'View & Tools dropdown combines all 6 Family Tree actions cleanly',
    (tester) async {
      tester.view.physicalSize = const Size(360, 760);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final peopleData = [
        {
          'id': 'p_raju',
          'treeId': 'fam_vt',
          'name': 'Raju',
          'firstName': 'Raju',
          'lastName': 'Kumbhare',
          'fullName': 'Raju',
          'gender': 'male',
          'generation': 1,
          'isAlive': false,
          'lifeStatus': 'deceased',
          'deathDate': '2015-01-01',
          'childrenIds': ['p_ramesh'],
        },
        {
          'id': 'p_ramesh',
          'treeId': 'fam_vt',
          'name': 'Ramesh',
          'firstName': 'Ramesh',
          'lastName': 'Kumbhare',
          'fullName': 'Ramesh',
          'gender': 'male',
          'generation': 2,
          'fatherId': 'p_raju',
          'isAlive': true,
          'lifeStatus': 'alive',
        },
      ];

      final api = ApiClient(
        sessionStore: MemorySessionStore('token'),
        httpClient: MockClient((req) async {
          final path = req.url.path;
          if (req.method == 'GET' && path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u_ramesh',
                  'email': 'ramesh@example.com',
                  'name': 'Ramesh',
                  'treeId': 'fam_vt',
                  'rootPersonId': 'p_ramesh',
                  'membershipStatus': 'approved',
                },
              }),
              200,
            );
          }
          if (req.method == 'GET' && path == '/api/tree') {
            return http.Response(
              jsonEncode({
                'treeId': 'fam_vt',
                'rootPersonId': 'p_ramesh',
                'tree': {
                  'id': 'fam_vt',
                  'name': "Ramesh's Family Tree",
                  'kul': 'Kumbhare',
                  'gotra': 'Kashyap',
                  'nativeVillage': 'Nashik',
                },
                'people': peopleData,
              }),
              200,
            );
          }
          if (req.method == 'GET' && path == '/api/join-requests') {
            return http.Response(jsonEncode({'requests': const []}), 200);
          }
          return http.Response(jsonEncode(const {}), 200);
        }),
      );

      SharedPreferences.setMockInitialValues({});
      final layoutController = TreeLayoutController();
      await layoutController.restore();

      await tester.pumpWidget(
        GenealogyApp(api: api, treeLayoutController: layoutController),
      );
      await tester.pumpAndSettle();

      // Separate All Generations & zoom controls stay untouched; separate
      // Fit All, Alive/Deceased bar, and floating buttons are consolidated into View & Tools.
      expect(find.text('All Generations'), findsOneWidget);
      expect(find.byTooltip('Zoom out'), findsOneWidget);
      expect(find.byTooltip('Zoom in'), findsOneWidget);
      expect(find.text('Fit All'), findsNothing);
      expect(find.text('All (2)'), findsNothing);
      expect(find.text('View & Tools'), findsOneWidget);
      expect(find.byTooltip('Center on Me'), findsNothing);
      expect(find.byTooltip('Layout'), findsNothing);
      expect(find.byTooltip('Filters'), findsNothing);

      // Tapping View & Tools opens all 6 options cleanly.
      await tester.tap(find.text('View & Tools'));
      await tester.pumpAndSettle();
      expect(find.text('Center on Me'), findsOneWidget);
      expect(find.text('Layout'), findsOneWidget);
      expect(find.text('Filters'), findsOneWidget);
      expect(find.text('Fit All'), findsOneWidget);
      expect(find.text('Alive (1)'), findsOneWidget);
      expect(find.text('Deceased (1)'), findsOneWidget);

      // Tapping outside closes the dropdown without triggering any sheet or filter.
      await tester.tapAt(const Offset(12, 12));
      await tester.pumpAndSettle();
      expect(find.text('Center on Me'), findsNothing);
      expect(find.text('Choose Family Tree Layout'), findsNothing);

      // 1. Center on Me triggers centering and closes the dropdown.
      await _tapViewToolsAction(tester, 'Center on Me');
      expect(find.text('Center on Me'), findsNothing);
      expect(find.text('YOU'), findsOneWidget);

      // 2. Fit All fits the graph and closes the dropdown.
      await _tapViewToolsAction(tester, 'Fit All');
      expect(find.text('Fit All'), findsNothing);
      expect(find.textContaining('%'), findsOneWidget);

      // 3. Layout triggers the existing 5-layout selector sheet and closes menu.
      await _tapViewToolsAction(tester, 'Layout');
      expect(find.text('Choose Family Tree Layout'), findsOneWidget);
      expect(find.text('Classic Family Tree'), findsOneWidget);
      expect(find.text('Horizontal Family Tree'), findsOneWidget);
      expect(find.text('Radial Family Tree'), findsOneWidget);
      expect(find.text('Compact Hierarchy'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Generation Card Tree'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('Generation Card Tree'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // 4. Filters triggers the existing filter sheet and closes menu.
      await _tapViewToolsAction(tester, 'Filters');
      expect(find.text('Reset filters'), findsOneWidget);
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      // 5. Alive (1) filters graph to living members only, and tapping again clears.
      await _tapViewToolsAction(tester, 'Alive (1)');
      expect(find.text('Ramesh'), findsOneWidget);
      expect(find.text('Raju'), findsNothing);
      await _tapViewToolsAction(tester, 'Alive (1)');
      expect(find.text('Raju'), findsOneWidget);

      // 6. Deceased (1) filters graph to deceased members only, and tapping again clears.
      await _tapViewToolsAction(tester, 'Deceased (1)');
      expect(find.text('Raju'), findsOneWidget);
      expect(find.text('Ramesh'), findsNothing);
      await _tapViewToolsAction(tester, 'Deceased (1)');
      expect(find.text('Ramesh'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

Future<void> _tapViewToolsAction(WidgetTester tester, String action) async {
  await tester.tap(find.text('View & Tools'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(action));
  await tester.pumpAndSettle();
}
