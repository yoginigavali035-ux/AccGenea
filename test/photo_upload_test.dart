import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/api_config.dart';
import 'package:genealogy_application/core/app_languages.dart';
import 'package:genealogy_application/core/photo_cache.dart';
import 'package:genealogy_application/core/theme.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';
import 'package:genealogy_application/state/tree_controller.dart';
import 'package:genealogy_application/widgets/add_relative_sheet.dart';
import 'package:genealogy_application/widgets/common.dart';
import 'package:genealogy_application/widgets/photo_picker_sheet.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';

import 'support/memory_session_store.dart';

final Uint8List _valid1x1Png = Uint8List.fromList([
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

Map<String, dynamic> _personJson({
  required String id,
  required String name,
  Gender gender = Gender.male,
  String photoUrl = '',
  int generation = 1,
  String relationToUser = 'self',
  bool isSelf = false,
}) => {
  'id': id,
  'name': name,
  'gender': gender.name,
  'photoUrl': photoUrl,
  'parents': const <Object>[],
  'spouses': const <Object>[],
  'isClaimed': false,
  'canEdit': true,
  'canDelete': !isSelf,
  'generation': generation,
  'relationToUser': relationToUser,
  'isSelf': isSelf,
};

Widget _wrapWithApp({
  required ApiClient api,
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
    debugPhotoPickerOverride = null;
  });

  testWidgets('PersonAvatar loads photo via PhotoCache and falls back cleanly', (
    tester,
  ) async {
    final mockClient = MockClient((request) async {
      if (request.url.path == '/api/people/p1/photo') {
        expect(request.headers['Cookie'], 'token=jwt-token');
        return http.Response.bytes(
          _valid1x1Png,
          200,
          headers: {'content-type': 'image/png'},
        );
      }
      return http.Response('Not found', 404);
    });
    final store = MemorySessionStore('jwt-token');
    final api = ApiClient(sessionStore: store, httpClient: mockClient);
    await api.restoreSession();
    final cache = PhotoCache(api);
    final tree = TreeController(
      TreeRepository(api),
      PeopleRepository(api),
      JoinRequestRepository(api),
    );

    // A new address each time, so that the disk cache of an earlier run is not used.
    final withPhoto = Person(
      id: 'p1',
      name: 'Suresh Rathod',
      gender: Gender.male,
      photoUrl:
          '/api/people/p1/photo?v=${DateTime.now().microsecondsSinceEpoch}',
    );
    const withoutPhoto = Person(
      id: 'p2',
      name: 'Sushila Rathod',
      gender: Gender.female,
    );

    await tester.pumpWidget(
      _wrapWithApp(
        api: api,
        tree: tree,
        people: PeopleRepository(api),
        cache: cache,
        child: Scaffold(
          body: Row(
            children: [
              PersonAvatar(withPhoto, radius: 28),
              const PersonAvatar(withoutPhoto, radius: 28),
            ],
          ),
        ),
      ),
    );
    // PhotoCache looks on disk first, which needs real time to pass.
    for (var i = 0; i < 50 && find.byType(Image).evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('SR'), findsOneWidget);
    cache.dispose();
  });

  testWidgets(
    'Add Relative uploads photo after saving and retries photo without creating duplicate member on upload failure',
    (tester) async {
      var createCalls = 0;
      var uploadCalls = 0;
      var failNextUpload = true;
      String currentPhotoUrl = '';

      final mockClient = MockClient((request) async {
        final path = request.url.path;
        if (request.method == 'GET' && path == '/api/people/duplicates') {
          return http.Response(jsonEncode({'matches': const []}), 200);
        }
        if (request.method == 'POST' && path == '/api/people/relative') {
          createCalls++;
          final person = _personJson(
            id: 'new-1',
            name: 'Suresh Rathod',
            generation: 1,
            relationToUser: 'father',
          );
          return http.Response(
            jsonEncode({
              'createdNew': true,
              'person': person,
              'target': _personJson(id: 'self-1', name: 'Rohan', isSelf: true),
            }),
            201,
          );
        }
        if (request.method == 'POST' && path == '/api/people/new-1/photo') {
          uploadCalls++;
          if (failNextUpload) {
            return http.Response(
              jsonEncode({'message': 'Storage unavailable'}),
              500,
            );
          }
          currentPhotoUrl = '/api/people/new-1/photo?v=123';
          return http.Response(
            jsonEncode({
              'person': _personJson(
                id: 'new-1',
                name: 'Suresh Rathod',
                photoUrl: currentPhotoUrl,
                generation: 1,
                relationToUser: 'father',
              ),
            }),
            200,
          );
        }
        if (request.method == 'GET' && path == '/api/tree') {
          return http.Response(
            jsonEncode({
              'treeId': 't1',
              'rootPersonId': 'self-1',
              'details': {'id': 't1', 'name': 'Rathod Family'},
              'people': [
                _personJson(
                  id: 'self-1',
                  name: 'Rohan',
                  generation: 2,
                  isSelf: true,
                ),
                if (createCalls > 0)
                  _personJson(
                    id: 'new-1',
                    name: 'Suresh Rathod',
                    photoUrl: currentPhotoUrl,
                    generation: 1,
                    relationToUser: 'father',
                  ),
              ],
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

      debugPhotoPickerOverride = (source) async => PickedMemberPhoto(
        bytes: _valid1x1Png,
        filename: 'suresh_${source.name}.png',
        contentType: 'image/png',
      );

      await tester.pumpWidget(
        _wrapWithApp(
          api: api,
          tree: tree,
          people: peopleRepo,
          cache: cache,
          child: Scaffold(
            body: Builder(
              builder: (ctx) => ElevatedButton(
                onPressed: () => Navigator.of(ctx).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const Scaffold(
                      body: AddRelativeFormContent(
                        targetPersonId: 'self-1',
                        initialRelation: RelativeRelation.father,
                      ),
                    ),
                  ),
                ),
                child: const Text('Open Form'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Form'));
      await tester.pumpAndSettle();

      // Verify Upload Photo UI elements match design.
      expect(find.text('Upload Photo'), findsOneWidget);
      expect(find.text('Choose from Gallery or Camera'), findsOneWidget);
      expect(find.text('Camera'), findsOneWidget);
      expect(find.text('Gallery'), findsOneWidget);

      // Select photo from Gallery and see preview.
      await tester.tap(find.text('Gallery'));
      await tester.pumpAndSettle();
      expect(find.byType(Image), findsOneWidget);
      expect(find.text('Remove Photo'), findsOneWidget);

      // Enter Full Name and save (first upload fails intentionally).
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full name *'),
        'Suresh Rathod',
      );
      await tester.ensureVisible(find.text('Save Member'));
      await tester.tap(find.text('Save Member'));
      await tester.pumpAndSettle();

      expect(createCalls, 1);
      expect(uploadCalls, 1);
      expect(find.text('Retry Photo Upload'), findsAtLeastNWidgets(1));

      // Retry photo upload: must NOT create a duplicate relative.
      failNextUpload = false;
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Retry Photo Upload'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Retry Photo Upload'));
      await tester.pumpAndSettle();

      expect(createCalls, 1);
      expect(uploadCalls, 2);
      expect(tree.person('new-1')?.photoUrl, '/api/people/new-1/photo?v=123');
      cache.dispose();
    },
  );

  testWidgets('Profile photo sheet supports preview before save and remove confirmation', (
    tester,
  ) async {
    var deleted = false;
    var photoUrl = '/api/people/p1/photo?v=1';

    final mockClient = MockClient((request) async {
      if (request.method == 'GET' && request.url.path == '/api/people/p1/photo') {
        return http.Response.bytes(_valid1x1Png, 200);
      }
      if (request.method == 'POST' && request.url.path == '/api/people/p1/photo') {
        photoUrl = '/api/people/p1/photo?v=2';
        return http.Response(
          jsonEncode({
            'person': _personJson(
              id: 'p1',
              name: 'Suresh Rathod',
              photoUrl: photoUrl,
              isSelf: true,
            ),
          }),
          200,
        );
      }
      if (request.method == 'DELETE' && request.url.path == '/api/people/p1/photo') {
        deleted = true;
        photoUrl = '';
        return http.Response(
          jsonEncode({
            'person': _personJson(
              id: 'p1',
              name: 'Suresh Rathod',
              photoUrl: '',
              isSelf: true,
            ),
          }),
          200,
        );
      }
      if (request.method == 'GET' && request.url.path == '/api/tree') {
        return http.Response(
          jsonEncode({
            'treeId': 't1',
            'rootPersonId': 'p1',
            'details': {'id': 't1', 'name': 'Rathod Family'},
            'people': [
              _personJson(
                id: 'p1',
                name: 'Suresh Rathod',
                photoUrl: photoUrl,
                isSelf: true,
              ),
            ],
          }),
          200,
        );
      }
      if (request.method == 'GET' && request.url.path == '/api/join-requests') {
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
      _wrapWithApp(
        api: api,
        tree: tree,
        people: peopleRepo,
        cache: cache,
        child: Scaffold(
          body: Builder(
            builder: (ctx) => ElevatedButton(
              onPressed: () => showManageMemberPhotoSheet(
                ctx,
                tree.person('p1')!,
                pickOverride: (_) async => PickedMemberPhoto(
                  bytes: _valid1x1Png,
                  filename: 'camera.png',
                ),
              ),
              child: const Text('Manage Photo'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Manage Photo'));
    await tester.pumpAndSettle();

    // Tap Camera -> shows staged preview and Save button before uploading.
    await tester.tap(find.text('Camera'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, 'Save'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(tree.person('p1')?.photoUrl, '/api/people/p1/photo?v=2');

    // Reopen and remove photo -> must show confirmation dialog first.
    await tester.tap(find.text('Manage Photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove Photo').first);
    await tester.pumpAndSettle();
    expect(find.text('Remove photo?'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Remove Photo'));
    await tester.pumpAndSettle();
    expect(deleted, isTrue);
    expect(tree.person('p1')?.photoUrl, '');
    cache.dispose();
  });

  test('ApiConfig defaults to genealogyapi.acczite.com and PhotoCache evicts on deletePerson', () async {
    expect(ApiConfig.baseUrl, 'https://genealogyapi.acczite.com');

    final mockClient = MockClient((request) async {
      if (request.method == 'DELETE' && request.url.path == '/api/people/p2') {
        return http.Response(jsonEncode({'message': 'Deleted'}), 200);
      }
      if (request.method == 'GET' && request.url.path == '/api/tree') {
        return http.Response(
          jsonEncode({
            'treeId': 't1',
            'rootPersonId': 'p1',
            'details': {'id': 't1', 'name': 'Test'},
            'people': [_personJson(id: 'p1', name: 'Root', isSelf: true)],
          }),
          200,
        );
      }
      if (request.method == 'GET' && request.url.path == '/api/join-requests') {
        return http.Response(jsonEncode({'requests': const []}), 200);
      }
      return http.Response('{}', 200);
    });

    final api = ApiClient(
      sessionStore: MemorySessionStore('jwt-token'),
      httpClient: mockClient,
    );
    await api.restoreSession();
    final cache = PhotoCache(api);
    cache.put('/api/people/p2/photo?v=1', _valid1x1Png);
    expect(cache.cached('/api/people/p2/photo?v=1'), isNotNull);

    final tree = TreeController(
      TreeRepository(api),
      PeopleRepository(api),
      JoinRequestRepository(api),
    );
    await tree.deletePerson('p2', cache: cache);
    expect(cache.cached('/api/people/p2/photo?v=1'), isNull);
    cache.dispose();
  });
}
