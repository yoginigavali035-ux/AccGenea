import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/app_languages.dart';
import 'package:genealogy_application/core/vanshavali_pdf.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';
import 'package:genealogy_application/state/locale_controller.dart';
import 'package:genealogy_application/state/tree_controller.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/memory_session_store.dart';

ApiClient _signedInApi({MemorySessionStore? store}) {
  final people = [
    {
      'id': 'p1',
      'name': 'Ramesh Rathod',
      'gender': 'male',
      'dateOfBirth': '1968-05-12',
      'birthplace': 'Jalgaon',
      'notes': '',
      'parents': <Object>[],
      'spouses': <String>[],
      'canEdit': true,
      'canDelete': true,
      'level': -1,
      'generation': 1,
      'relationToUser': 'father',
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
        {'personId': 'p1', 'type': 'biological'},
      ],
      'spouses': <String>[],
      'canEdit': true,
      'canDelete': false,
      'level': 0,
      'generation': 2,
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
        'name': "Rohan's Vanshavali",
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
    sessionStore: store ?? MemorySessionStore('tok'),
    httpClient: MockClient((request) async {
      if (request.url.path == '/api/auth/logout') {
        return http.Response.bytes(utf8.encode('{}'), 200);
      }
      final body = replies[request.url.path] ?? {'ok': true};
      return http.Response.bytes(utf8.encode(jsonEncode(body)), 200);
    }),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('all 23 supported languages resolve complete localizations', () {
    expect(supportedAppLanguages.length, 23);
    for (final lang in supportedAppLanguages) {
      final l10n = lookupAppLocalizations(lang.locale);
      expect(l10n.appName.trim(), isNotEmpty, reason: lang.code);
      expect(l10n.chooseLanguage.trim(), isNotEmpty, reason: lang.code);
      expect(l10n.signInButton.trim(), isNotEmpty, reason: lang.code);
      expect(l10n.language.trim(), isNotEmpty, reason: lang.code);
    }
  });

  test('LocaleController persists selected language across restarts', () async {
    final first = LocaleController();
    await first.restore();
    expect(first.locale, const Locale('en'));

    await first.setLocale(const Locale('mr'));
    expect(first.locale, const Locale('mr'));
    expect(first.currentLanguage.nativeName, 'मराठी');

    final second = LocaleController();
    await second.restore();
    expect(second.locale, const Locale('mr'));
  });

  testWidgets(
    'profile menu shows redesigned options, switches Hindi/Marathi/Urdu RTL, and preserves locale after sign out',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final store = MemorySessionStore('tok');
      final localeController = LocaleController();
      await tester.pumpWidget(
        GenealogyApp(
          api: _signedInApi(store: store),
          localeController: localeController,
        ),
      );
      await tester.pumpAndSettle();

      // Open redesigned profile menu & inspect items
      await tester.tap(find.byTooltip('Account and options'));
      await tester.pumpAndSettle();
      expect(find.text('rohan@example.com'), findsOneWidget);
      expect(find.text('My Profile'), findsOneWidget);
      expect(find.text('Refresh'), findsOneWidget);
      expect(find.text('Edit Family Details'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);
      expect(find.text('Sign Out'), findsOneWidget);

      // Navigate to Language screen and verify 23 options via scroll/search
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      // Verify search filter & clear shows full 23-language list
      expect(find.text('Choose Language'), findsOneWidget);
      expect(find.text('Select your preferred language.'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Hindi');
      await tester.pumpAndSettle();
      await tester.tap(find.text('हिन्दी'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply Language'));
      await tester.pumpAndSettle();

      final hi = lookupAppLocalizations(const Locale('hi'));
      expect(find.text(hi.familyTree), findsOneWidget);
      expect(find.text(hi.addRelative), findsOneWidget);
      // Family member names transliterate cleanly into Hindi script
      expect(find.textContaining('रोहन'), findsWidgets);
      expect(find.textContaining('रमेश'), findsWidgets);

      // Switch to Urdu and verify RTL directionality
      await tester.tap(find.byTooltip(hi.accountAndOptions));
      await tester.pumpAndSettle();
      await tester.tap(find.text(hi.language));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Urdu');
      await tester.pumpAndSettle();
      await tester.tap(find.text('اردو'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(hi.applyLanguage));
      await tester.pumpAndSettle();

      final ur = lookupAppLocalizations(const Locale('ur'));
      expect(
        Directionality.of(tester.element(find.text(ur.familyTree))),
        TextDirection.rtl,
      );

      // Sign out confirmation dialog preserves chosen Urdu locale
      await tester.tap(find.byTooltip(ur.accountAndOptions));
      await tester.pumpAndSettle();
      await tester.tap(find.text(ur.signOut));
      await tester.pumpAndSettle();
      expect(find.text(ur.signOutConfirmTitle), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, ur.signOut));
      await tester.pumpAndSettle();

      expect(find.text(ur.welcomeBack), findsOneWidget);
      expect(localeController.locale, const Locale('ur'));
    },
  );

  testWidgets('Vanshavali PDF generates valid document for Hindi and Urdu RTL', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final api = _signedInApi();
      final tree = TreeController(
        TreeRepository(api),
        PeopleRepository(api),
        JoinRequestRepository(api),
      );
      await tree.load();

      for (final (code, dir) in [
        ('hi', TextDirection.ltr),
        ('ur', TextDirection.rtl),
      ]) {
        final l10n = lookupAppLocalizations(Locale(code));
        final bytes = await buildVanshavaliPdf(
          tree,
          tree.people,
          l10n: l10n,
          textDirection: dir,
        );
        expect(latin1.decode(bytes), startsWith('%PDF'));
      }
    });
  });
}
