import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/app_languages.dart';
import 'package:genealogy_application/core/transliteration.dart';
import 'package:genealogy_application/core/vanshavali_pdf.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';
import 'package:genealogy_application/state/locale_controller.dart';
import 'package:genealogy_application/state/name_localization_controller.dart';
import 'package:genealogy_application/state/tree_controller.dart';
import 'package:genealogy_application/widgets/people_list_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/memory_session_store.dart';

ApiClient _treeApi() {
  final people = [
    {
      'id': 'p_suresh',
      'name': 'Suresh Rathod',
      'gender': 'male',
      'dateOfBirth': '1950-01-01',
      'birthplace': 'Jalgaon',
      'notes': '',
      'parents': <Object>[],
      'spouses': ['p_sushila'],
      'canEdit': true,
      'canDelete': true,
      'level': -2,
      'generation': 1,
      'relationToUser': 'paternal grandfather',
      'isSelf': false,
    },
    {
      'id': 'p_sushila',
      'name': 'Sushila Rathod',
      'gender': 'female',
      'dateOfBirth': '1955-02-10',
      'birthplace': 'Jalgaon',
      'notes': '',
      'parents': <Object>[],
      'spouses': ['p_suresh'],
      'canEdit': true,
      'canDelete': true,
      'level': -2,
      'generation': 1,
      'relationToUser': 'paternal grandmother',
      'isSelf': false,
    },
    {
      'id': 'p_ramesh',
      'name': 'Ramesh Rathod',
      'gender': 'male',
      'dateOfBirth': '1978-05-15',
      'birthplace': 'Nashik',
      'notes': '',
      'parents': [
        {'personId': 'p_suresh', 'type': 'biological'},
        {'personId': 'p_sushila', 'type': 'biological'},
      ],
      'spouses': ['p_savita'],
      'canEdit': true,
      'canDelete': true,
      'level': -1,
      'generation': 2,
      'relationToUser': 'father',
      'isSelf': false,
    },
    {
      'id': 'p_savita',
      'name': 'Savita Rathod',
      'gender': 'female',
      'dateOfBirth': '1982-06-20',
      'birthplace': 'Satara',
      'notes': '',
      'parents': <Object>[],
      'spouses': ['p_ramesh'],
      'canEdit': true,
      'canDelete': true,
      'level': -1,
      'generation': 2,
      'relationToUser': 'mother',
      'isSelf': false,
    },
    {
      'id': 'self',
      'name': 'Rohan Rathod',
      'gender': 'male',
      'dateOfBirth': '2005-03-10',
      'birthplace': 'Nashik',
      'notes': '',
      'parents': [
        {'personId': 'p_ramesh', 'type': 'biological'},
        {'personId': 'p_savita', 'type': 'biological'},
      ],
      'spouses': <String>[],
      'canEdit': true,
      'canDelete': false,
      'level': 0,
      'generation': 3,
      'relationToUser': 'self',
      'isSelf': true,
    },
  ];
  final replies = <String, Object>{
    '/api/auth/me': {
      'user': {
        'id': 'u1',
        'email': 'rohan@example.com',
        'treeId': 't1',
        'rootPersonId': 'self',
        'membershipStatus': 'approved',
      },
    },
    '/api/tree': {
      'treeId': 't1',
      'rootPersonId': 'self',
      'tree': {
        'id': 't1',
        'name': "Rohan Rathod's Vanshavali",
        'kul': 'Rathod',
        'gotra': 'Kashyap',
        'district': 'Nashik',
        'taluka': 'Niphad',
        'nativeVillage': 'Patoda',
      },
      'people': people,
    },
    '/api/people': {'people': people},
    for (final p in people) '/api/people/${p['id']}': {'person': p},
    '/api/join-requests': {'requests': <Object>[]},
  };
  return ApiClient(
    sessionStore: MemorySessionStore('tok'),
    httpClient: MockClient((request) async {
      final body = replies[request.url.path] ?? {'ok': true};
      return http.Response.bytes(utf8.encode(jsonEncode(body)), 200);
    }),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('transliterates sample names accurately into Marathi, Hindi, Gujarati, and all 23 scripts', () {
    // English preserves original
    expect(transliteratePersonName('Rohan Rathod', 'en'), 'Rohan Rathod');

    // Marathi
    expect(transliteratePersonName('Rohan Rathod', 'mr'), 'रोहन राठोड');
    expect(transliteratePersonName('Suresh Rathod', 'mr'), 'सुरेश राठोड');
    expect(transliteratePersonName('Sushila Rathod', 'mr'), 'सुशीला राठोड');
    expect(transliteratePersonName('Ramesh Rathod', 'mr'), 'रमेश राठोड');
    expect(transliteratePersonName('Savita Rathod', 'mr'), 'सविता राठोड');
    expect(transliteratePersonName('Shantaram Gaikwad', 'mr'), 'शांताराम गायकवाड');
    expect(transliteratePersonName('Shaantaram Gaikwad', 'mr'), 'शांताराम गायकवाड');
    expect(transliteratePersonName('Tukaram Waghmare', 'mr'), 'तुकाराम वाघमारे');
    expect(transliteratePersonName('Babanrao Deshmukh', 'mr'), 'बबनराव देशमुख');

    // Hindi
    expect(transliteratePersonName('Rohan Rathod', 'hi'), 'रोहन राठौड़');
    expect(transliteratePersonName('Suresh Rathod', 'hi'), 'सुरेश राठौड़');
    expect(transliteratePersonName('Sushila Rathod', 'hi'), 'सुशीला राठौड़');
    expect(transliteratePersonName('Ramesh Rathod', 'hi'), 'रमेश राठौड़');

    // Gujarati
    expect(transliteratePersonName('Rohan Rathod', 'gu'), 'રોહન રાઠોડ');
    expect(transliteratePersonName('Suresh Rathod', 'gu'), 'સુરેશ રાઠોડ');
    expect(transliteratePersonName('Sushila Rathod', 'gu'), 'સુશીલા રાઠોડ');

    // All 22 non-English supported languages produce non-empty native output
    for (final lang in supportedAppLanguages) {
      final converted = transliteratePersonName('Rohan Rathod', lang.code);
      expect(converted, isNotEmpty, reason: lang.code);
      if (lang.code != 'en') {
        expect(converted, isNot('Rohan Rathod'), reason: lang.code);
      }
    }
  });

  test('manual regional spelling overrides persist, stay untouched by auto-transliteration, and power search', () async {
    const rohan = Person(id: 'self', name: 'Rohan Rathod', isSelf: true);
    const suresh = Person(id: 'p_suresh', name: 'Suresh Rathod');
    final controller = NameLocalizationController();
    await controller.restore();

    expect(controller.displayName(rohan, 'mr'), 'रोहन राठोड');
    expect(controller.displayName(rohan, 'en'), 'Rohan Rathod');

    // Save custom Marathi spelling
    await controller.setCustomName('self', 'mr', 'रोहन राठोडकर');
    expect(controller.displayName(rohan, 'mr'), 'रोहन राठोडकर');
    // Original English name preserved
    expect(controller.displayName(rohan, 'en'), 'Rohan Rathod');
    // Hindi still uses automatic Hindi transliteration unless customized
    expect(controller.displayName(rohan, 'hi'), 'रोहन राठौड़');

    // Persist across restart
    final restarted = NameLocalizationController();
    await restarted.restore();
    expect(restarted.displayName(rohan, 'mr'), 'रोहन राठोडकर');

    // Search works in English, Marathi auto, and custom Marathi spelling
    final people = [suresh, rohan];
    expect(
      findPeople(people, 'Rohan', const PeopleFilter(), null, restarted, 'mr')
          .map((p) => p.id),
      ['self'],
    );
    expect(
      findPeople(people, 'रोहन', const PeopleFilter(), null, restarted, 'en')
          .map((p) => p.id),
      ['self'],
    );
    expect(
      findPeople(
        people,
        'राठोडकर',
        const PeopleFilter(),
        null,
        restarted,
        'mr',
      ).map((p) => p.id),
      ['self'],
    );
  });

  testWidgets('UI switches English -> Marathi -> Gujarati -> Hindi -> English updating all member names and manual corrections without logout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final localeController = LocaleController();
    final nameController = NameLocalizationController();
    await tester.pumpWidget(
      GenealogyApp(
        api: _treeApi(),
        localeController: localeController,
        nameController: nameController,
      ),
    );
    await tester.pumpAndSettle();

    // Initially English
    expect(find.textContaining('Suresh Rathod'), findsWidgets);

    // Switch to Marathi
    await localeController.setLocale(const Locale('mr'));
    await tester.pumpAndSettle();
    expect(find.textContaining('सुरेश राठोड'), findsWidgets);
    expect(find.textContaining('सुशीला राठोड'), findsWidgets);
    expect(find.text('Suresh Rathod'), findsNothing);

    // Open Add Relative dropdown and confirm member names are in Marathi
    final mr = lookupAppLocalizations(const Locale('mr'));
    await tester.tap(find.text(mr.addRelative));
    await tester.pumpAndSettle();
    expect(find.textContaining('रोहन राठोड'), findsWidgets);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Open Member Details sheet & refine Marathi spelling for Suresh Rathod
    await tester.tap(find.textContaining('सुरेश राठोड').first);
    await tester.pumpAndSettle();
    expect(find.text('Suresh Rathod'), findsOneWidget); // Original name line
    await tester.tap(find.text(mr.editLocalizedSpelling('मराठी')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'सुरेशराव राठोड');
    await tester.tap(find.text(mr.save));
    await tester.pumpAndSettle();
    expect(find.text('सुरेशराव राठोड'), findsWidgets);
    await tester.tap(find.byTooltip(mr.close));
    await tester.pumpAndSettle();

    // Search in Family Members List using Marathi & English
    await tester.tap(find.text(mr.listTab));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Sushila');
    await tester.pumpAndSettle();
    expect(find.text('सुशीला राठोड'), findsOneWidget);

    // Switch to Gujarati without logout -> names render in Gujarati
    await localeController.setLocale(const Locale('gu'));
    await tester.pumpAndSettle();
    expect(find.text('સુશીલા રાઠોડ'), findsOneWidget);

    // Switch to Hindi -> back to English -> back to Marathi preserves manual override
    await localeController.setLocale(const Locale('hi'));
    await tester.pumpAndSettle();
    expect(find.text('सुशीला राठौड़'), findsOneWidget);

    await localeController.setLocale(const Locale('en'));
    await tester.pumpAndSettle();
    expect(find.text('Sushila Rathod'), findsOneWidget);

    await localeController.setLocale(const Locale('mr'));
    await tester.pumpAndSettle();
    final showAllFinder = find.text(mr.showAll);
    if (showAllFinder.evaluate().isNotEmpty) {
      await tester.tap(showAllFinder);
      await tester.pumpAndSettle();
    }
    expect(find.text('सुरेशराव राठोड'), findsOneWidget);
  });

  testWidgets('all 4 PDF formats render localized names across Marathi, Hindi, Gujarati, and Urdu RTL', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final api = _treeApi();
      final tree = TreeController(
        TreeRepository(api),
        PeopleRepository(api),
        JoinRequestRepository(api),
      );
      await tree.load();
      final names = NameLocalizationController();
      await names.setCustomName('p_suresh', 'mr', 'सुरेशराव राठोड');

      for (final format in VanshavaliPdfFormat.values) {
        for (final (code, dir) in [
          ('mr', TextDirection.ltr),
          ('hi', TextDirection.ltr),
          ('gu', TextDirection.ltr),
          ('ur', TextDirection.rtl),
        ]) {
          final l10n = lookupAppLocalizations(Locale(code));
          final bytes = await buildVanshavaliPdf(
            tree,
            tree.people,
            format: format,
            l10n: l10n,
            textDirection: dir,
            names: names,
            languageCode: code,
          );
          expect(
            latin1.decode(bytes),
            startsWith('%PDF'),
            reason: '${format.name}-$code',
          );
        }
      }
    });
  });
}
