import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/app_languages.dart';
import 'package:genealogy_application/core/photo_cache.dart';
import 'package:genealogy_application/core/theme.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';
import 'package:genealogy_application/screens/edit_person_screen.dart';
import 'package:genealogy_application/state/tree_controller.dart';
import 'package:genealogy_application/widgets/add_relative_sheet.dart';
import 'package:genealogy_application/widgets/common.dart';
import 'package:genealogy_application/widgets/member_details_sheet.dart';
import 'package:genealogy_application/widgets/origin_location_selector.dart';
import 'package:genealogy_application/widgets/person_form.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';

import 'support/memory_session_store.dart';

Map<String, dynamic> _personJson({
  required String id,
  required String name,
  String gender = 'male',
  String? dob,
  String birthplace = '',
  String nativeVillage = '',
  String kul = '',
  String gotra = '',
  String contactNumber = '',
  String currentAddress = '',
  int generation = 1,
  String relationToUser = 'self',
  bool isSelf = false,
}) => {
  'id': id,
  'name': name,
  'gender': gender,
  'dateOfBirth': dob,
  'birthplace': birthplace,
  'nativeVillage': nativeVillage,
  'kul': kul,
  'gotra': gotra,
  'contactNumber': contactNumber,
  'currentAddress': currentAddress,
  'parents': const <Object>[],
  'spouses': const <Object>[],
  'isClaimed': isSelf,
  'canEdit': true,
  'canDelete': !isSelf,
  'generation': generation,
  'relationToUser': relationToUser,
  'isSelf': isSelf,
};

Widget _wrap({
  required TreeController tree,
  required PeopleRepository people,
  required PhotoCache cache,
  required Widget child,
}) => MultiProvider(
  providers: [
    Provider.value(value: people),
    ChangeNotifierProvider.value(value: tree),
    ChangeNotifierProvider.value(value: cache),
  ],
  child: MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      FallbackMaterialLocalizationsDelegate(),
      FallbackCupertinoLocalizationsDelegate(),
      FallbackWidgetsLocalizationsDelegate(),
    ],
    supportedLocales: [
      for (final lang in supportedAppLanguages) lang.locale,
    ],
    theme: buildTheme(),
    home: child,
  ),
);

void main() {
  tearDown(() {
    debugDialLauncherOverride = null;
  });

  test('validateContactNumber accepts empty or valid numbers and rejects invalid ones', () {
    expect(validateContactNumber(''), isNull);
    expect(validateContactNumber('   '), isNull);
    expect(validateContactNumber('+91 98765 43210'), isNull);
    expect(validateContactNumber('9876543210'), isNull);
    expect(validateContactNumber('0253-2345678'), isNull);

    expect(validateContactNumber('123'), isNotNull);
    expect(validateContactNumber('abc9876543'), isNotNull);
    expect(validateContactNumber('123456789012345678'), isNotNull);
  });

  testWidgets(
    'MemberDetailsSheet displays per-person contact number & address, Not provided fallback, wrapping, and tap-to-call',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final launchedUris = <Uri>[];
      debugDialLauncherOverride = (uri) async {
        launchedUris.add(uri);
        return true;
      };

      final selfJson = _personJson(
        id: 'self-1',
        name: 'Rohan Gaikwad',
        dob: '1998-04-12',
        birthplace: 'Pune',
        contactNumber: '+91 90000 11111',
        currentAddress: 'Self Private Street, Pune',
        generation: 2,
        relationToUser: 'self',
        isSelf: true,
      );
      final ramdasJson = _personJson(
        id: 'gf-1',
        name: 'Ramdas',
        dob: '1950-07-10',
        birthplace: 'Nashik, Maharashtra',
        nativeVillage: 'Wavi',
        kul: 'Gaikwad',
        gotra: 'Kashyap',
        contactNumber: '+91 98765 43210',
        currentAddress:
            'A-102, Sai Residency, Panchavati, Nashik, Maharashtra - 422003',
        generation: 1,
        relationToUser: 'paternal grandfather',
      );
      final noContactJson = _personJson(
        id: 'gm-1',
        name: 'Kamal Gaikwad',
        gender: 'female',
        dob: '1954-02-05',
        birthplace: 'Nashik',
        nativeVillage: '',
        kul: '',
        gotra: '',
        contactNumber: '',
        currentAddress: '',
        generation: 1,
        relationToUser: 'paternal grandmother',
      );

      final peopleMap = {
        'self-1': selfJson,
        'gf-1': ramdasJson,
        'gm-1': noContactJson,
      };

      final mockClient = MockClient((request) async {
        final path = request.url.path;
        if (request.method == 'GET' && path == '/api/tree') {
          return http.Response(
            jsonEncode({
              'treeId': 't1',
              'rootPersonId': 'self-1',
              'details': {'id': 't1', 'name': 'Gaikwad Family'},
              'people': [ramdasJson, noContactJson, selfJson],
            }),
            200,
          );
        }
        if (request.method == 'GET' && path.startsWith('/api/people/')) {
          final id = path.split('/').last;
          return http.Response(jsonEncode({'person': peopleMap[id]}), 200);
        }
        if (request.method == 'GET' && path == '/api/join-requests') {
          return http.Response(jsonEncode({'requests': const []}), 200);
        }
        return http.Response('{}', 200);
      });

      final api = ApiClient(
        sessionStore: MemorySessionStore('jwt-token'),
        httpClient: mockClient,
      );
      await api.restoreSession();
      final peopleRepo = PeopleRepository(api);
      final tree = TreeController(
        TreeRepository(api),
        peopleRepo,
        JoinRequestRepository(api),
      );
      await tree.load();
      final cache = PhotoCache(api);

      await tester.pumpWidget(
        _wrap(
          tree: tree,
          people: peopleRepo,
          cache: cache,
          child: Scaffold(
            body: Builder(
              builder: (ctx) => Column(
                children: [
                  ElevatedButton(
                    onPressed: () => showMemberDetailsSheet(ctx, 'gf-1'),
                    child: const Text('Open Ramdas'),
                  ),
                  ElevatedButton(
                    onPressed: () => showMemberDetailsSheet(ctx, 'gm-1'),
                    child: const Text('Open Kamal'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Open Ramdas: shows his own contact details (not logged-in user's) & call button.
      await tester.tap(find.text('Open Ramdas'));
      await tester.pumpAndSettle();

      expect(find.text('Native village'), findsOneWidget);
      expect(find.text('Wavi'), findsOneWidget);
      expect(find.text('Gotra'), findsOneWidget);
      expect(find.text('Kashyap'), findsOneWidget);
      expect(find.text('Kul / Surname'), findsOneWidget);
      expect(find.text('Gaikwad'), findsOneWidget);
      expect(find.text('Contact Number'), findsOneWidget);
      expect(find.text('Current Address'), findsOneWidget);
      expect(find.text('+91 98765 43210'), findsOneWidget);
      expect(
        find.text(
          'A-102, Sai Residency, Panchavati, Nashik, Maharashtra - 422003',
        ),
        findsOneWidget,
      );
      expect(find.text('+91 90000 11111'), findsNothing);

      await tester.ensureVisible(find.byTooltip('Call'));
      await tester.tap(find.byTooltip('Call'));
      await tester.pumpAndSettle();
      expect(launchedUris, [Uri(scheme: 'tel', path: '+919876543210')]);

      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // Open Kamal: missing village, gotra, kul, contact & address display "Not provided".
      await tester.tap(find.text('Open Kamal'));
      await tester.pumpAndSettle();

      expect(find.text('Not provided'), findsNWidgets(5));
      expect(find.byTooltip('Call'), findsNothing);
      expect(find.text('+91 90000 11111'), findsNothing);
      cache.dispose();
    },
  );

  testWidgets(
    'EditPersonScreen validates contact number, allows optional address, and persists updates',
    (tester) async {
      final patchedPayloads = <Map<String, dynamic>>[];
      var ramdasJson = _personJson(
        id: 'gf-1',
        name: 'Ramdas',
        dob: '1950-07-10',
        birthplace: 'Nashik',
        contactNumber: '',
        currentAddress: '',
      );

      final mockClient = MockClient((request) async {
        final path = request.url.path;
        if (request.method == 'GET' && path == '/api/tree') {
          return http.Response(
            jsonEncode({
              'treeId': 't1',
              'rootPersonId': 'gf-1',
              'details': {'id': 't1', 'name': 'Gaikwad Family'},
              'people': [ramdasJson],
            }),
            200,
          );
        }
        if (request.method == 'PATCH' && path == '/api/people/gf-1') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          patchedPayloads.add(body);
          ramdasJson = _personJson(
            id: 'gf-1',
            name: body['name'] as String,
            dob: '1950-07-10',
            birthplace: body['birthplace'] as String? ?? '',
            nativeVillage: body['nativeVillage'] as String? ?? '',
            kul: body['kul'] as String? ?? '',
            gotra: body['gotra'] as String? ?? '',
            contactNumber: body['contactNumber'] as String? ?? '',
            currentAddress: body['currentAddress'] as String? ?? '',
          );
          return http.Response(jsonEncode({'person': ramdasJson}), 200);
        }
        if (request.method == 'GET' && path == '/api/join-requests') {
          return http.Response(jsonEncode({'requests': const []}), 200);
        }
        return http.Response('{}', 200);
      });

      final api = ApiClient(
        sessionStore: MemorySessionStore('jwt-token'),
        httpClient: mockClient,
      );
      await api.restoreSession();
      final peopleRepo = PeopleRepository(api);
      final tree = TreeController(
        TreeRepository(api),
        peopleRepo,
        JoinRequestRepository(api),
      );
      await tree.load();
      final cache = PhotoCache(api);

      await tester.pumpWidget(
        _wrap(
          tree: tree,
          people: peopleRepo,
          cache: cache,
          child: EditPersonScreen(person: tree.person('gf-1')!),
        ),
      );
      await tester.pumpAndSettle();

      final contactField = find.widgetWithText(
        TextFormField,
        'Contact Number',
      );
      final addressField = find.widgetWithText(
        TextFormField,
        'Current Address',
      );

      // Invalid phone fails validation.
      await tester.ensureVisible(contactField);
      await tester.enterText(contactField, '123');
      await tester.ensureVisible(find.text('Save changes'));
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a valid contact number (7–15 digits).'),
        findsOneWidget,
      );
      expect(patchedPayloads, isEmpty);

      // Edit Native Village, Kul, Gotra, Contact Number, and Current Address.
      final villageField = find.widgetWithText(
        TextFormField,
        'Native village',
      );
      await tester.ensureVisible(villageField);
      await tester.enterText(villageField, 'Ozar');

      final kulField = find.widgetWithText(TextField, 'Kul / Surname');
      await tester.ensureVisible(kulField);
      await tester.tap(find.byTooltip('Kul / Surname'));
      await tester.pumpAndSettle();
      final kulSearch = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Kul / Surname',
      );
      await tester.enterText(kulSearch, 'Patil');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Patil').last);
      await tester.pumpAndSettle();

      final gotraField = find.widgetWithText(TextField, 'Gotra');
      await tester.ensureVisible(gotraField);
      await tester.tap(find.byTooltip('Gotra'));
      await tester.pumpAndSettle();
      final gotraSearch = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Gotra',
      );
      await tester.enterText(gotraSearch, 'Kashyap');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kashyap').last);
      await tester.pumpAndSettle();

      // Valid phone with optional empty address saves cleanly.
      await tester.ensureVisible(contactField);
      await tester.enterText(contactField, '+91 98765 43210');
      await tester.ensureVisible(addressField);
      await tester.pumpAndSettle();
      await tester.enterText(
        addressField,
        'A-102, Sai Residency, Nashik',
      );
      await tester.pumpAndSettle();
      final saveButton = find.widgetWithText(FilledButton, 'Save changes');
      await tester.ensureVisible(saveButton);
      await tester.pumpAndSettle();
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(patchedPayloads, hasLength(1));
      expect(patchedPayloads.single['nativeVillage'], 'Ozar');
      expect(patchedPayloads.single['kul'], 'Patil');
      expect(patchedPayloads.single['gotra'], 'Kashyap');
      expect(patchedPayloads.single['contactNumber'], '+91 98765 43210');
      expect(
        patchedPayloads.single['currentAddress'],
        'A-102, Sai Residency, Nashik',
      );
      expect(tree.person('gf-1')?.nativeVillage, 'Ozar');
      expect(tree.person('gf-1')?.kul, 'Patil');
      expect(tree.person('gf-1')?.gotra, 'Kashyap');
      expect(tree.person('gf-1')?.contactNumber, '+91 98765 43210');
      expect(
        tree.person('gf-1')?.currentAddress,
        'A-102, Sai Residency, Nashik',
      );
      cache.dispose();
    },
  );

  testWidgets(
    'AddRelativeFormContent displays Contact Number and Current Address directly in Personal Details and submits them',
    (tester) async {
      final createdPayloads = <Map<String, dynamic>>[];
      final selfJson = _personJson(
        id: 'self-1',
        name: 'Rohan Gaikwad',
        isSelf: true,
      );

      final mockClient = MockClient((request) async {
        final path = request.url.path;
        if (request.method == 'GET' && path == '/api/people/duplicates') {
          return http.Response(jsonEncode({'matches': const []}), 200);
        }
        if (request.method == 'POST' && path == '/api/people/relative') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          createdPayloads.add(body);
          return http.Response(
            jsonEncode({
              'createdNew': true,
              'person': _personJson(
                id: 'new-1',
                name: body['name'] as String,
                contactNumber: body['contactNumber'] as String? ?? '',
                currentAddress: body['currentAddress'] as String? ?? '',
                generation: 1,
                relationToUser: 'father',
              ),
              'target': selfJson,
            }),
            201,
          );
        }
        if (request.method == 'GET' && path == '/api/tree') {
          return http.Response(
            jsonEncode({
              'treeId': 't1',
              'rootPersonId': 'self-1',
              'details': {'id': 't1', 'name': 'Gaikwad Family'},
              'people': [selfJson],
            }),
            200,
          );
        }
        if (request.method == 'GET' && path == '/api/join-requests') {
          return http.Response(jsonEncode({'requests': const []}), 200);
        }
        return http.Response('{}', 200);
      });

      final api = ApiClient(
        sessionStore: MemorySessionStore('jwt-token'),
        httpClient: mockClient,
      );
      await api.restoreSession();
      final peopleRepo = PeopleRepository(api);
      final tree = TreeController(
        TreeRepository(api),
        peopleRepo,
        JoinRequestRepository(api),
      );
      await tree.load();
      final cache = PhotoCache(api);

      await tester.pumpWidget(
        _wrap(
          tree: tree,
          people: peopleRepo,
          cache: cache,
          child: const Scaffold(
            body: AddRelativeFormContent(targetPersonId: 'self-1'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Directly visible without expanding Additional Vanshavali details.
      final contactField = find.widgetWithText(
        TextFormField,
        'Contact Number',
      );
      final addressField = find.widgetWithText(
        TextFormField,
        'Current Address',
      );
      expect(contactField, findsOneWidget);
      expect(addressField, findsOneWidget);

      await tester.ensureVisible(
        find.widgetWithText(TextFormField, 'Full name *'),
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full name *'),
        'Shantaram Gaikwad',
      );
      await tester.ensureVisible(contactField);
      await tester.enterText(contactField, '+91 98765 43210');
      await tester.ensureVisible(addressField);
      await tester.enterText(addressField, 'Panchavati, Nashik');

      await tester.ensureVisible(find.text('Save Member'));
      await tester.tap(find.text('Save Member'));
      await tester.pumpAndSettle();

      expect(createdPayloads, hasLength(1));
      expect(createdPayloads.single['contactNumber'], '+91 98765 43210');
      expect(createdPayloads.single['currentAddress'], 'Panchavati, Nashik');
      cache.dispose();
    },
  );

  test(
    'TreeRepository caches location suggestions, deduplicates concurrent calls, and supports forceRefresh',
    () async {
      var requests = 0;
      final api = ApiClient(
        sessionStore: MemorySessionStore(),
        httpClient: MockClient((request) async {
          requests++;
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return http.Response(
            jsonEncode({
              'suggestions': ['Wavi', 'Sinnar'],
              'similar': const <String>[],
            }),
            200,
          );
        }),
      );
      final repo = TreeRepository(api);

      // Two concurrent calls reuse a single HTTP request.
      final results = await Future.wait([
        repo.suggestLocations(level: 'village', district: 'Nashik'),
        repo.suggestLocations(level: 'village', district: 'Nashik'),
      ]);
      expect(requests, 1);
      expect(results[0].suggestions, ['Wavi', 'Sinnar']);

      // Subsequent call hits cache without another HTTP request.
      final cached = await repo.suggestLocations(
        level: 'village',
        district: 'Nashik',
      );
      expect(requests, 1);
      expect(cached.suggestions, ['Wavi', 'Sinnar']);

      // forceRefresh fetches fresh data.
      await repo.suggestLocations(
        level: 'village',
        district: 'Nashik',
        forceRefresh: true,
      );
      expect(requests, 2);
    },
  );

  testWidgets(
    'OriginLocationSelector handles network errors with Retry, deduplicates options, and reuses cache on reopen',
    (tester) async {
      var shouldFail = true;
      var suggestRequests = 0;
      final api = ApiClient(
        sessionStore: MemorySessionStore(),
        httpClient: MockClient((request) async {
          if (request.url.path == '/api/locations/suggest') {
            suggestRequests++;
            if (shouldFail) {
              return http.Response(
                jsonEncode({'message': 'Network error occurred'}),
                500,
              );
            }
            return http.Response(
              jsonEncode({
                'suggestions': ['Nashik Division', 'nashik division', 'Pune Division'],
                'similar': const <String>[],
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
      );
      final repo = TreeRepository(api);
      var value = (
        state: 'Maharashtra',
        region: '',
        district: '',
        taluka: '',
        village: '',
      );

      await tester.pumpWidget(
        Provider.value(
          value: repo,
          child: MaterialApp(
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en')],
            theme: buildTheme(),
            home: StatefulBuilder(
              builder: (_, setState) => Scaffold(
                body: OriginLocationSelector(
                  value: value,
                  onChanged: (next) => setState(() => value = next),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open Region picker -> first call fails -> Retry button is displayed.
      await tester.tap(find.text('Search region...'));
      await tester.pumpAndSettle();
      expect(find.text('Retry'), findsOneWidget);
      expect(suggestRequests, 1);

      // Tap Retry -> succeeds, deduplicates "Nashik Division" & "nashik division".
      shouldFail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(suggestRequests, 2);
      expect(find.text('Nashik Division'), findsOneWidget);
      expect(find.text('nashik division'), findsNothing);
      expect(find.text('Pune Division'), findsOneWidget);

      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // Reopen Region picker -> instant from cache, zero additional HTTP requests!
      await tester.tap(find.text('Search region...'));
      await tester.pumpAndSettle();
      expect(suggestRequests, 2);
      expect(find.text('Nashik Division'), findsOneWidget);
    },
  );

  testWidgets(
    'EditPersonScreen alerts user if connected server drops contactNumber',
    (tester) async {
      final legacyPersonJson = {
        'id': 'p1',
        'name': 'Mahi',
        'gender': 'female',
        'birthplace': 'Nashik',
        'parents': const <Object>[],
        'spouses': const <Object>[],
        'isClaimed': true,
        'canEdit': true,
        'canDelete': false,
        'generation': 1,
        'relationToUser': 'self',
        'isSelf': true,
      };
      final api = ApiClient(
        sessionStore: MemorySessionStore('jwt-token'),
        httpClient: MockClient((request) async {
          if (request.url.path == '/api/tree') {
            return http.Response(
              jsonEncode({
                'treeId': 't1',
                'rootPersonId': 'p1',
                'details': {'id': 't1', 'name': 'Mahi Family'},
                'people': [legacyPersonJson],
              }),
              200,
            );
          }
          if (request.method == 'PATCH' && request.url.path == '/api/people/p1') {
            return http.Response(jsonEncode({'person': legacyPersonJson}), 200);
          }
          if (request.url.path == '/api/join-requests') {
            return http.Response(jsonEncode({'requests': const []}), 200);
          }
          return http.Response('{}', 200);
        }),
      );
      await api.restoreSession();
      final peopleRepo = PeopleRepository(api);
      final tree = TreeController(
        TreeRepository(api),
        peopleRepo,
        JoinRequestRepository(api),
      );
      await tree.load();
      final cache = PhotoCache(api);

      await tester.pumpWidget(
        _wrap(
          tree: tree,
          people: peopleRepo,
          cache: cache,
          child: EditPersonScreen(person: tree.person('p1')!),
        ),
      );
      await tester.pumpAndSettle();

      final contactField = find.widgetWithText(TextFormField, 'Contact Number');
      await tester.ensureVisible(contactField);
      await tester.enterText(contactField, '9876543210');
      await tester.ensureVisible(find.text('Save changes'));
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Unable to confirm saved contact details from the server'),
        findsOneWidget,
      );
      cache.dispose();
    },
  );

  testWidgets(
    'EditPersonScreen saves and reloads live website phone/address fields cleanly',
    (tester) async {
      final patchedPayloads = <Map<String, dynamic>>[];
      var serverPerson = {
        'id': 'p1',
        'name': 'Sushila',
        'gender': 'female',
        'birthplace': 'Nashik',
        'currentPlace': 'Nashik',
        'phone': '',
        'email': 'sushila@example.com',
        'address': '',
        'parents': const <Object>[],
        'spouses': const <Object>[],
        'isClaimed': true,
        'canEdit': true,
        'canDelete': false,
        'generation': 1,
        'relationToUser': 'self',
        'isSelf': true,
      };
      final api = ApiClient(
        sessionStore: MemorySessionStore('jwt-token'),
        httpClient: MockClient((request) async {
          if (request.url.path == '/api/tree') {
            return http.Response(
              jsonEncode({
                'treeId': 't1',
                'rootPersonId': 'p1',
                'tree': {'id': 't1', 'name': 'Sushila Family'},
                'people': [serverPerson],
              }),
              200,
            );
          }
          if (request.method == 'PATCH' && request.url.path == '/api/people/p1') {
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            patchedPayloads.add(body);
            serverPerson = {
              ...serverPerson,
              'phone': body['phone'] as String? ?? '',
              'email': body['email'] as String? ?? '',
              'address': body['address'] as String? ?? '',
            };
            return http.Response(jsonEncode({'person': serverPerson}), 200);
          }
          if (request.url.path == '/api/join-requests') {
            return http.Response(jsonEncode({'requests': const []}), 200);
          }
          return http.Response('{}', 200);
        }),
      );
      await api.restoreSession();
      final peopleRepo = PeopleRepository(api);
      final tree = TreeController(
        TreeRepository(api),
        peopleRepo,
        JoinRequestRepository(api),
      );
      await tree.load();
      final cache = PhotoCache(api);

      await tester.pumpWidget(
        _wrap(
          tree: tree,
          people: peopleRepo,
          cache: cache,
          child: EditPersonScreen(person: tree.person('p1')!),
        ),
      );
      await tester.pumpAndSettle();

      final contactField = find.widgetWithText(TextFormField, 'Contact Number');
      final addressField = find.widgetWithText(TextFormField, 'Current Address');
      await tester.ensureVisible(contactField);
      await tester.enterText(contactField, '7620055801');
      await tester.ensureVisible(addressField);
      await tester.enterText(addressField, 'Nashik');
      await tester.ensureVisible(find.text('Save changes'));
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      expect(patchedPayloads, hasLength(1));
      expect(patchedPayloads.single['phone'], '7620055801');
      expect(patchedPayloads.single['address'], 'Nashik');
      expect(tree.person('p1')?.contactNumber, '7620055801');
      expect(tree.person('p1')?.currentAddress, 'Nashik');
      expect(tree.person('p1')?.email, 'sushila@example.com');
      expect(
        find.textContaining('Unable to confirm saved contact details'),
        findsNothing,
      );
      cache.dispose();
    },
  );
}
