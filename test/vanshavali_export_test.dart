import 'dart:convert';
import 'dart:io';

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
import 'package:genealogy_application/screens/edit_tree_screen.dart';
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
      find.byTooltip('PDF format & preview'),
      find.byType(VanshavaliView),
      const Offset(0, -300),
    );
    await tester.ensureVisible(find.byTooltip('PDF format & preview'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('PDF format & preview'));
    await tester.pumpAndSettle();

    expect(find.byType(VanshavaliExportScreen), findsOneWidget);
    expect(find.text('Print / Save Vanshavali'), findsOneWidget);
    expect(find.text('Family Tree (Graph)'), findsOneWidget);
    expect(find.text('Member List (Detailed)'), findsOneWidget);
    expect(find.text('Generation Wise Report'), findsOneWidget);
    expect(find.text('Family Summary (Compact)'), findsOneWidget);
    expect(find.text('Complete Vanshavali (PDF)'), findsOneWidget);
    expect(find.text('Color'), findsOneWidget);
    expect(find.text('Black & White'), findsOneWidget);
    expect(find.text('Grayscale'), findsOneWidget);

    // Pick Family Summary (Compact) + Black & White and open Preview
    await tester.ensureVisible(find.text('Family Summary (Compact)'));
    await tester.tap(find.text('Family Summary (Compact)'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Black & White'));
    await tester.tap(find.text('Black & White'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate PDF'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(VanshavaliPreviewScreen), findsOneWidget);
    expect(
      find.text('Family Summary (Compact)  •  Black & White'),
      findsOneWidget,
    );
    expect(find.text('Save PDF'), findsOneWidget);
    expect(find.text('Print'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  });

  testWidgets(
    'Family Details shows 2x2 Share, Edit Details, Print Options, Download PDF, expands 5 Print Options + 3 Color Modes, and wires Share/Download/Preview/Edit',
    (tester) async {
      var sharedFile = '';
      var sharedPdfHeader = '';
      var printedDoc = '';
      VanshavaliPdfFormat? printedFormat;
      var savedFile = '';
      var failDownload = false;
      var downloadFailedAttempted = false;

      VanshavaliPdfService.debugSharePdfOverride = (bytes, fileName) async {
        sharedFile = fileName;
        sharedPdfHeader = latin1.decode(bytes.sublist(0, 4));
        return true;
      };
      VanshavaliPdfService.debugPrintPdfOverride =
          (documentName, format, onLayout) async {
            printedDoc = documentName;
            printedFormat = format;
            await onLayout(VanshavaliPdfService.pageFormatFor(format));
            return true;
          };
      VanshavaliPdfService.debugSavePdfOverride = (bytes, fileName) async {
        if (failDownload) {
          downloadFailedAttempted = true;
          throw const FileSystemException('Permission denied');
        }
        savedFile = fileName;
        return SavedPdfResult(
          filePath: '/storage/emulated/0/Download/$fileName',
          fileName: fileName,
        );
      };
      addTearDown(() {
        VanshavaliPdfService.debugSharePdfOverride = null;
        VanshavaliPdfService.debugPrintPdfOverride = null;
        VanshavaliPdfService.debugSavePdfOverride = null;
      });

      var treeName = "Pooja Shantaram Gaikwad's Vanshavali";
      var gotra = 'Kashyap';
      final api = ApiClient(
        sessionStore: MemorySessionStore('tok'),
        httpClient: MockClient((req) async {
          if (req.method == 'PATCH' && req.url.path == '/api/tree/details') {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            treeName = body['name'] as String? ?? treeName;
            gotra = body['gotra'] as String? ?? gotra;
            return http.Response(
              jsonEncode({
                'tree': {
                  'id': 't1',
                  'name': treeName,
                  'kul': 'Gaikwad',
                  'gotra': gotra,
                  'district': 'Nashik',
                  'taluka': 'Nashik',
                  'nativeVillage': 'Gavre',
                },
              }),
              200,
            );
          }
          if (req.url.path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u1',
                  'email': 'pooja@example.com',
                  'treeId': 't1',
                  'rootPersonId': 'p3',
                  'membershipStatus': 'approved',
                },
              }),
              200,
            );
          }
          if (req.url.path == '/api/tree') {
            return http.Response(
              jsonEncode({
                'treeId': 't1',
                'rootPersonId': 'p3',
                'tree': {
                  'id': 't1',
                  'name': treeName,
                  'kul': 'Gaikwad',
                  'gotra': gotra,
                  'district': 'Nashik',
                  'taluka': 'Nashik',
                  'nativeVillage': 'Gavre',
                },
                'people': [
                  {
                    'id': 'p1',
                    'name': 'Shantaram Gaikwad',
                    'gender': 'male',
                    'generation': 1,
                    'parents': const [],
                    'spouses': const ['p2'],
                    'relationToUser': 'father',
                    'isSelf': false,
                  },
                  {
                    'id': 'p2',
                    'name': 'Kamal Gaikwad',
                    'gender': 'female',
                    'generation': 1,
                    'parents': const [],
                    'spouses': const ['p1'],
                    'relationToUser': 'mother',
                    'isSelf': false,
                  },
                  {
                    'id': 'p3',
                    'name': 'Pooja Shantaram Gaikwad',
                    'gender': 'female',
                    'generation': 2,
                    'parents': const [
                      {'personId': 'p1', 'type': 'biological'},
                      {'personId': 'p2', 'type': 'biological'},
                    ],
                    'spouses': const [],
                    'relationToUser': 'self',
                    'isSelf': true,
                  },
                ],
              }),
              200,
            );
          }
          if (req.url.path == '/api/join-requests') {
            return http.Response(jsonEncode({'requests': const []}), 200);
          }
          return http.Response(jsonEncode(const {'ok': true}), 200);
        }),
      );

      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        GenealogyApp(
          api: api,
          localeController: LocaleController(),
          nameController: NameLocalizationController(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Vanshavali').last);
      await tester.pumpAndSettle();

      await tester.dragUntilVisible(
        find.text('Download PDF'),
        find.byType(VanshavaliView),
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();

      // Verify exact 2x2 button arrangement matching reference:
      // Row 1: Share | Edit Details
      // Row 2: Print Options | Download PDF
      final shareRect = tester.getRect(find.text('Share'));
      final editRect = tester.getRect(find.text('Edit Details'));
      final printOptsRect = tester.getRect(find.text('Print Options'));
      final downloadRect = tester.getRect(find.text('Download PDF'));

      expect(shareRect.left, lessThan(editRect.left));
      expect((shareRect.center.dy - editRect.center.dy).abs(), lessThan(8));
      expect(printOptsRect.left, lessThan(downloadRect.left));
      expect((printOptsRect.center.dy - downloadRect.center.dy).abs(), lessThan(8));
      expect(printOptsRect.top, greaterThan(shareRect.bottom));
      expect(downloadRect.top, greaterThan(editRect.bottom));
      expect(tester.takeException(), isNull);

      Future<void> waitUntil(bool Function() ready) async {
        for (var i = 0; i < 100 && !ready(); i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          await tester.pump(const Duration(milliseconds: 50));
        }
      }

      // 1. Share generates complete PDF immediately and shares via native sheet.
      await tester.tap(find.text('Share'));
      await tester.pump();
      await waitUntil(() => sharedFile.isNotEmpty);
      await tester.pumpAndSettle();
      expect(sharedFile, 'Gaikwad_Family_Vanshavali.pdf');
      expect(sharedPdfHeader, '%PDF');

      // 2. Download PDF when no format chosen yet expands Select Print Option prompt cleanly.
      await tester.tap(find.text('Download PDF'));
      await tester.pumpAndSettle();
      expect(find.text('Select Print Option'), findsOneWidget);
      expect(
        find.textContaining('Choose a print format and color mode below'),
        findsOneWidget,
      );

      // Close Print Options via X, then re-open via Print Options button.
      await tester.ensureVisible(find.byTooltip('Close'));
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Select Print Option'), findsNothing);

      await tester.ensureVisible(find.text('Print Options'));
      await tester.tap(find.text('Print Options'));
      await tester.pumpAndSettle();
      expect(find.text('Select Print Option'), findsOneWidget);
      expect(find.text('Family Tree (Graph)'), findsOneWidget);
      expect(find.text('Member List (Detailed)'), findsOneWidget);
      expect(find.text('Generation Wise Report'), findsOneWidget);
      expect(find.text('Family Summary (Compact)'), findsOneWidget);
      expect(find.text('Complete Vanshavali (PDF)'), findsOneWidget);
      expect(find.text('Color'), findsOneWidget);
      expect(find.text('Black & White'), findsOneWidget);
      expect(find.text('Grayscale'), findsOneWidget);

      // Select Family Summary (Compact) + Black & White.
      await tester.scrollUntilVisible(
        find.text('Family Summary (Compact)'),
        150,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Family Summary (Compact)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Black & White'));
      await tester.pumpAndSettle();

      // 3. Download PDF with selected format saves file directly and shows feedback.
      await tester.ensureVisible(find.text('Download PDF').first);
      await tester.tap(find.text('Download PDF').first);
      await tester.pump();
      await waitUntil(() => savedFile.isNotEmpty);
      await tester.pumpAndSettle();
      expect(savedFile, 'Gaikwad_Family_Vanshavali.pdf');
      expect(
        find.text('PDF saved to /storage/emulated/0/Download/Gaikwad_Family_Vanshavali.pdf'),
        findsOneWidget,
      );

      // Download error shows error banner.
      failDownload = true;
      await tester.tap(find.text('Download PDF').first);
      await tester.pump();
      await waitUntil(() => downloadFailedAttempted);
      await tester.pumpAndSettle();
      expect(
        find.text('Could not download the Vanshavali PDF.'),
        findsOneWidget,
      );

      // 4. Preview & Print opens preview with selected format & color mode, and Print invokes printPdf.
      await tester.ensureVisible(find.text('Preview & Print'));
      await tester.tap(find.text('Preview & Print'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(VanshavaliPreviewScreen), findsOneWidget);
      expect(
        find.text('Family Summary (Compact)  •  Black & White'),
        findsOneWidget,
      );
      await tester.tap(find.text('Print'));
      await tester.pump();
      await waitUntil(() => printedDoc.isNotEmpty);
      await tester.pump();
      expect(printedDoc, 'Gaikwad_Family_Vanshavali.pdf');
      expect(printedFormat, VanshavaliPdfFormat.familySummary);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();

      // 5. Edit Details opens EditTreeScreen and updates Family Details on save.
      await tester.ensureVisible(find.text('Edit Details'));
      await tester.tap(find.text('Edit Details'));
      await tester.pumpAndSettle();
      expect(find.byType(EditTreeScreen), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, 'Gaikwad Lineage');
      await tester.ensureVisible(find.text('Save details'));
      await tester.tap(find.text('Save details'));
      await tester.pumpAndSettle();
      expect(find.text('Gaikwad Lineage'), findsOneWidget);
    },
  );
}
