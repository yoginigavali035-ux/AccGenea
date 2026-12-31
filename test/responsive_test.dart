import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/vanshavali_pdf.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';
import 'package:genealogy_application/screens/about_screen.dart';
import 'package:genealogy_application/screens/splash_screen.dart';
import 'package:genealogy_application/state/tree_controller.dart';
import 'package:genealogy_application/widgets/brand_art.dart';
import 'package:genealogy_application/widgets/mobile_tree_view.dart';
import 'package:genealogy_application/widgets/people_list_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/memory_session_store.dart';

Map<String, Object?> _person(
  String id,
  String name,
  int generation, {
  String gender = 'male',
  List<String> parents = const [],
  List<String> spouses = const [],
  String notes = '',
}) => {
  'id': id,
  'name': name,
  'gender': gender,
  'dateOfBirth': '1960-01-31',
  'deathDate': generation == 1 ? '2010-02-01' : null,
  'birthplace': 'Pimpalgaon Baswant, Niphad, Nashik',
  'notes': notes,
  'parents': [
    for (final p in parents) {'personId': p, 'type': 'biological'},
  ],
  'spouses': spouses,
  'canEdit': true,
  'canDelete': id != 'self',
  'level': 2 - generation,
  'generation': generation,
  'relationToUser': id == 'self' ? 'self' : 'maternal great-grandfather',
  'isSelf': id == 'self',
};

ApiClient _api({String notes = ''}) {
  final people = [
    _person('f', 'Rajendraprasad Venkatanarasimha Sharma', 1, spouses: ['m']),
    _person('m', 'सावित्री क्षीरसागर', 1, gender: 'female', spouses: ['f']),
    _person('self', 'Aarav Sharma', 2, parents: ['f', 'm'], notes: notes),
  ];
  final replies = <String, Object>{
    '/api/auth/me': {
      'user': {
        'id': 'u',
        'email': 'a.very.long.address.for.testing@example.com',
        'treeId': 't',
        'rootPersonId': 'self',
        'membershipStatus': 'approved',
      },
    },
    '/api/tree': {
      'treeId': 't',
      'rootPersonId': 'self',
      'tree': {
        'id': 't',
        'name': "Rajendraprasad Venkatanarasimha Sharma's Vanshavali",
        'kul': 'Sharma',
        'gotra': 'Bharadwaj',
        'district': 'Nashik',
        'taluka': 'Niphad',
        'nativeVillage': 'Pimpalgaon Baswant',
      },
      'people': people,
    },
    '/api/people': {'people': people},
    for (final p in people) '/api/people/${p['id']}': {'person': p},
    '/api/tree/locations': {
      'locations': {
        'Nashik': {
          'Niphad': ['Pimpalgaon Baswant'],
        },
      },
    },
    '/api/join-requests': {
      'requests': [
        {
          'id': 'r',
          'personId': null,
          'personName': 'Someone',
          'requesterEmail': 'another.very.long.address@example.com',
          'isTreeJoin': true,
          'createdAt': '2026-01-01T00:00:00.000Z',
        },
      ],
    },
  };
  return ApiClient(
    sessionStore: MemorySessionStore('token'),
    httpClient: MockClient(
      (request) async => http.Response.bytes(
        utf8.encode(jsonEncode(replies[request.url.path])),
        200,
      ),
    ),
  );
}

void main() {
  // An overflowing layout makes a widget test fail by itself.
  for (final (name, size, textScale) in [
    ('small phone', const Size(320, 568), 1.0),
    ('phone, large text', const Size(360, 780), 1.6),
    ('phone, landscape', const Size(780, 360), 1.0),
    ('tablet', const Size(1280, 800), 1.0),
  ]) {
    testWidgets('every member screen fits: $name', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      Future<void> scrollThrough() async {
        await tester.flingFrom(
          Offset(size.width / 2, size.height * 0.6),
          const Offset(0, -2000),
          3000,
        );
        await settle();
      }

      Future<void> back() async {
        await tester.pageBack();
        await settle();
      }

      Future<void> tap(Finder finder) async {
        await tester.tap(finder);
        await settle();
      }

      await tester.pumpWidget(GenealogyApp(api: _api()));
      await tester.pumpAndSettle();
      final wide = size.width >= 600;
      expect(find.byType(NavigationRail), wide ? findsOneWidget : findsNothing);
      expect(find.byType(MobileTreeView), findsNothing);

      // Redesigned tree zoom and View & Tools dropdown controls.
      expect(find.byTooltip('Zoom in'), findsOneWidget);
      expect(find.byTooltip('Zoom out'), findsOneWidget);
      expect(find.text('View & Tools'), findsOneWidget);
      expect(find.byTooltip('Center on Me'), findsNothing);
      expect(find.byTooltip('Layout'), findsNothing);
      expect(find.byTooltip('Filters'), findsNothing);
      expect(find.text('Fit All'), findsNothing);

      // Member details animated bottom sheet (tap a visible Gen 1 card).
      await tap(
        find.textContaining(RegExp(r"Venkatanarasimha Sharma(?!')")).first,
      );
      expect(find.text('Quick Add Relative'), findsOneWidget);
      await tap(find.byTooltip('Close'));

      await tap(find.text('View & Tools'));
      expect(find.text('Center on Me'), findsOneWidget);
      expect(find.text('Layout'), findsOneWidget);
      expect(find.text('Filters'), findsOneWidget);
      expect(find.text('Fit All'), findsOneWidget);
      expect(find.textContaining('Alive ('), findsOneWidget);
      expect(find.textContaining('Deceased ('), findsOneWidget);
      if (!wide) {
        await tap(find.text('Center on Me'));
        expect(find.textContaining('Aarav Sharma'), findsOneWidget);
      } else {
        await tester.tapAt(const Offset(10, 10));
        await settle();
      }

      await tap(find.byTooltip('Join requests'));
      await back();

      // Add Relative animated bottom sheet.
      await tap(find.text('Add Relative'));
      expect(find.text('Additional Vanshavali details'), findsOneWidget);
      await tap(find.byTooltip('Back'));

      await tap(find.byTooltip('Account and options'));
      await tap(find.text('My Profile'));
      await tap(find.text('Edit Profile Details'));
      await scrollThrough();
      await back();
      await tap(find.byTooltip('Close'));

      await tap(find.byTooltip('Account and options'));
      await tap(find.text('Edit Family Details'));
      await back();

      await tap(find.byTooltip('Account and options'));
      await tester.ensureVisible(find.text('About AccGenea'));
      await tap(find.text('About AccGenea'));
      expect(find.byType(AboutScreen), findsOneWidget);
      await scrollThrough();
      expect(find.text('Roots & Branches'), findsOneWidget);
      await back();

      await tap(find.text('Vanshavali').last);
      expect(find.text('Generation-wise Family History'), findsOneWidget);
      await tap(find.text('Generation 1 (2)'));
      await tap(find.text('Generation 2 (1)'));
      expect(find.text('Aarav Sharma'), findsOneWidget);
      await scrollThrough();

      await tap(find.text('List').last);
      await tap(find.byTooltip('Filter members'));
      await tap(find.widgetWithText(FilterChip, 'Gen 2'));
      await tap(find.text('Show 1 member'));
      expect(find.text('1 of 3 members'), findsOneWidget);
      expect(find.byType(MemberListCard), findsOneWidget);
      await tap(find.text('Show all'));
      await scrollThrough();

      // Each tab is still as it was left.
      await tap(find.text('Vanshavali').last);
      await tap(find.text('Tree').last);
      await tap(find.text('All Generations'));
      await tap(find.text('Generation 1').last);
      expect(find.textContaining('Aarav Sharma'), findsNothing);
    });
  }

  testWidgets('the logo is shown without its cream corners', (tester) async {
    const teal = Color(0xFF064E46);
    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        home: RepaintBoundary(
          key: key,
          child: const ColoredBox(
            color: teal,
            child: Center(child: AppLogo(size: 200)),
          ),
        ),
      ),
    );
    await tester.runAsync(() async {
      final image = tester.widget<Image>(find.byType(Image)).image;
      await precacheImage(image, tester.element(find.byType(Image)));
    });
    await tester.pump();
    await tester.runAsync(() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final picture = await boundary.toImage();
      final pixels = (await picture.toByteData())!;
      Color at(int x, int y) {
        final i = (y * picture.width + x) * 4;
        return Color.fromARGB(
          pixels.getUint8(i + 3),
          pixels.getUint8(i),
          pixels.getUint8(i + 1),
          pixels.getUint8(i + 2),
        );
      }

      final (cx, cy) = (picture.width ~/ 2, picture.height ~/ 2);
      expect(at(2, 2), teal, reason: 'far away from the logo');
      expect(at(cx - 97, cy - 97), teal, reason: 'corner of the picture');
      expect(at(cx - 99, cy).r, greaterThan(0.6), reason: 'gold ring');
      expect(at(cx - 80, cy).r, lessThan(0.2), reason: 'green badge');
    });
  });

  testWidgets('the app opens on the logo, then on the first screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      GenealogyApp(api: ApiClient(sessionStore: MemorySessionStore())),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(AppLogo), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('the sign-in screen fits a small phone with large text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(
      GenealogyApp(api: ApiClient(sessionStore: MemorySessionStore())),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Preserving Families. Connecting Generations.'),
      findsOneWidget,
    );
    expect(find.text('Roots & Branches'), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Continue & Send OTP'), findsOneWidget);
    bool hasAsset(String path) => find
        .byWidgetPredicate((w) {
          if (w is! Image) return false;
          final provider = w.image is ResizeImage
              ? (w.image as ResizeImage).imageProvider
              : w.image;
          return provider is AssetImage && provider.assetName == path;
        })
        .evaluate()
        .isNotEmpty;
    expect(hasAsset('assets/images/accgenea_logo.png'), isTrue);
    expect(hasAsset('assets/images/family_illustration.png'), isTrue);
    expect(hasAsset('assets/images/login_background.png'), isTrue);
    expect(hasAsset('assets/images/background_wave.png'), isTrue);
    expect(hasAsset('assets/images/section_divider.png'), isTrue);
    await tester.ensureVisible(find.byTooltip('Show password'));
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(find.byTooltip('Hide password'), findsOneWidget);
  });

  testWidgets('the Vanshavali PDF flows long text over several pages', (
    tester,
  ) async {
    await tester.runAsync(() async {
      Future<int> pageCount(String notes) async {
        final api = _api(notes: notes);
        final tree = TreeController(
          TreeRepository(api),
          PeopleRepository(api),
          JoinRequestRepository(api),
        );
        await tree.load();
        final bytes = await buildVanshavaliPdf(tree, tree.people);
        final text = latin1.decode(bytes);
        expect(text, startsWith('%PDF'));
        return RegExp(r'/Type\s*/Page\b').allMatches(text).length;
      }

      expect(await pageCount('Short'), 1);
      expect(await pageCount('A long family story.\n' * 150), greaterThan(2));
    });
  });
}
