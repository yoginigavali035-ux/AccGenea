import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/models/family_tree.dart';
import 'package:genealogy_application/models/vanshavali_export_options.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';
import 'package:genealogy_application/screens/vanshavali/vanshavali_export_screen.dart';
import 'package:genealogy_application/screens/vanshavali/vanshavali_preview_screen.dart';
import 'package:genealogy_application/services/vanshavali_pdf_service.dart';
import 'package:genealogy_application/state/locale_controller.dart';
import 'package:genealogy_application/state/name_localization_controller.dart';
import 'package:genealogy_application/state/tree_controller.dart';
import 'package:genealogy_application/widgets/vanshavali_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/memory_session_store.dart';

ApiClient _sampleApi({int extraMembers = 0}) {
  final people = <Map<String, Object?>>[
    {
      'id': 'p1',
      'name': 'Shantaram Gaikwad',
      'gender': 'male',
      'dateOfBirth': '1950-07-22',
      'birthplace': 'Nashik',
      'currentPlace': 'Nashik',
      'notes': '',
      'parents': <Object>[],
      'spouses': ['p2'],
      'canEdit': true,
      'canDelete': true,
      'level': -1,
      'generation': 1,
      'relationToUser': 'father',
      'isSelf': false,
    },
    {
      'id': 'p2',
      'name': 'Kamal Gaikwad',
      'gender': 'female',
      'dateOfBirth': '1954-12-05',
      'birthplace': 'Nashik',
      'currentPlace': '',
      'notes': '',
      'parents': <Object>[],
      'spouses': ['p1'],
      'canEdit': true,
      'canDelete': true,
      'level': -1,
      'generation': 1,
      'relationToUser': 'mother',
      'isSelf': false,
    },
    {
      'id': 'p3',
      'name': 'Pooja Shantaram Gaikwad',
      'gender': 'female',
      'dateOfBirth': '2004-10-10',
      'birthplace': 'Odha',
      'currentPlace': 'Nashik',
      'notes': '',
      'parents': [
        {'personId': 'p1', 'type': 'biological'},
        {'personId': 'p2', 'type': 'biological'},
      ],
      'spouses': <String>[],
      'canEdit': true,
      'canDelete': false,
      'level': 0,
      'generation': 2,
      'relationToUser': 'self',
      'isSelf': true,
    },
    for (var i = 0; i < extraMembers; i++)
      {
        'id': 'extra_$i',
        'name': 'Long Family Relative Name Number $i Gaikwad',
        'gender': i.isEven ? 'male' : 'female',
        'dateOfBirth': i % 3 == 0 ? null : '198${i % 9}-01-15',
        'birthplace': i % 2 == 0 ? 'Gavre, Nashik' : '',
        'currentPlace': '',
        'notes': '',
        'parents': [
          {'personId': 'p1', 'type': 'biological'},
        ],
        'spouses': <String>[],
        'canEdit': true,
        'canDelete': true,
        'level': (i ~/ 6),
        'generation': 2 + (i ~/ 6),
        'relationToUser': 'sibling',
        'isSelf': false,
      },
  ];
  final replies = <String, Object>{
    '/api/auth/me': {
      'user': {
        'id': 'u1',
        'email': 'pooja@example.com',
        'treeId': 't1',
        'rootPersonId': 'p3',
        'membershipStatus': 'approved',
      },
    },
    '/api/tree': {
      'treeId': 't1',
      'rootPersonId': 'p3',
      'tree': {
        'id': 't1',
        'name': "Pooja Shantaram Gaikwad's Vanshavali",
        'kul': 'Gaikwad',
        'gotra': 'Kashyap',
        'district': 'Nashik',
        'taluka': 'Nashik',
        'nativeVillage': 'Gavre',
      },
      'people': people,
    },
    '/api/people': {'people': people},
    '/api/join-requests': {'requests': <Object>[]},
  };
  return ApiClient(
    sessionStore: MemorySessionStore('tok'),
    httpClient: MockClient((req) async {
      return http.Response.bytes(
        utf8.encode(jsonEncode(replies[req.url.path] ?? {'ok': true})),
        200,
      );
    }),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('buildFilename formats meaningful PDF names cleanly', () {
    const details = TreeDetails(
      id: 't1',
      name: "Pooja Gaikwad's Vanshavali",
      kul: 'Gaikwad',
      gotra: 'Kashyap',
      district: 'Nashik',
      taluka: 'Niphad',
      nativeVillage: 'Gavre',
    );
    expect(
      VanshavaliPdfService.buildFilename(details, 'Vanshavali'),
      'Gaikwad_Family_Vanshavali.pdf',
    );
    expect(
      VanshavaliPdfService.buildFilename(null, 'Rohan Family'),
      'Rohan_Family.pdf',
    );
  });

  testWidgets('generates all 12 format x color-mode combinations and paginates large families', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final api = _sampleApi();
      final tree = TreeController(
        TreeRepository(api),
        PeopleRepository(api),
        JoinRequestRepository(api),
      );
      await tree.load();
      final names = NameLocalizationController();
      final en = lookupAppLocalizations(const Locale('en'));

      // All 12 combinations (4 formats x 3 color modes)
      for (final format in VanshavaliPdfFormat.values) {
        for (final mode in PdfColorMode.values) {
          final bytes = await VanshavaliPdfService.generatePdf(
            tree,
            tree.people,
            options: VanshavaliExportOptions(format: format, colorMode: mode),
            l10n: en,
            names: names,
            languageCode: 'en',
          );
          final text = latin1.decode(bytes);
          expect(
            text,
            startsWith('%PDF'),
            reason: '${format.name}-${mode.name}',
          );
        }
      }

      // Large family multi-page pagination across all 4 formats (Black & White / Marathi)
      final largeApi = _sampleApi(extraMembers: 22);
      final largeTree = TreeController(
        TreeRepository(largeApi),
        PeopleRepository(largeApi),
        JoinRequestRepository(largeApi),
      );
      await largeTree.load();
      final mr = lookupAppLocalizations(const Locale('mr'));

      for (final format in VanshavaliPdfFormat.values) {
        final bytes = await VanshavaliPdfService.generatePdf(
          largeTree,
          largeTree.people,
          options: VanshavaliExportOptions(
            format: format,
            colorMode: PdfColorMode.blackAndWhite,
          ),
          l10n: mr,
          names: names,
          languageCode: 'mr',
        );
        final text = latin1.decode(bytes);
        final pages = RegExp(r'/Type\s*/Page\b').allMatches(text).length;
        expect(
          pages,
          greaterThan(1),
          reason: '${format.name} large family should paginate',
        );
      }
    });
  });

  testWidgets('Vanshavali export screen workflow navigates through formats, color modes, and live PDF preview', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final localeController = LocaleController();
    final nameController = NameLocalizationController();
    await tester.pumpWidget(
      GenealogyApp(
        api: _sampleApi(),
        localeController: localeController,
        nameController: nameController,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Vanshavali').last);
    await tester.pumpAndSettle();

    await tester.dragUntilVisible(
      find.text('Print / Save PDF'),
      find.byType(VanshavaliView),
      const Offset(0, -300),
    );
    await tester.ensureVisible(find.text('Print / Save PDF'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Print / Save PDF'));
    await tester.pumpAndSettle();

    expect(find.byType(VanshavaliExportScreen), findsOneWidget);
    expect(find.text('Print / Save Vanshavali'), findsOneWidget);
    expect(find.text('Card Layout (Portrait)'), findsOneWidget);
    expect(find.text('Line-by-Line'), findsOneWidget);
    expect(find.text('Letterhead'), findsOneWidget);
    expect(find.text('Tree Diagram'), findsOneWidget);
    expect(find.text('Color'), findsOneWidget);
    expect(find.text('Black & White'), findsOneWidget);
    expect(find.text('Grayscale'), findsOneWidget);

    // Pick Letterhead + Black & White and open Preview
    await tester.tap(find.text('Letterhead'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Black & White'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate PDF'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(VanshavaliPreviewScreen), findsOneWidget);
    expect(find.text('Letterhead  •  Black & White'), findsOneWidget);
    expect(find.text('Save PDF'), findsOneWidget);
    expect(find.text('Print'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  });
}
