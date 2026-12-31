import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/family_tree.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/repositories/auth_repository.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/widgets/people_list_view.dart';
import 'package:genealogy_application/widgets/tree_view.dart';
import 'package:genealogy_application/widgets/vanshavali_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/app_driver.dart';
import 'support/memory_session_store.dart';

void main() {
  testWidgets('without a saved session the app opens on sign in', (
    tester,
  ) async {
    await tester.pumpWidget(
      GenealogyApp(
        api: ApiClient(
          sessionStore: MemorySessionStore(),
          httpClient: MockClient((_) async => fail('No request expected')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue & Send OTP'));
    await tester.pump();
    expect(
      find.text('Please enter a valid Email or WhatsApp number.'),
      findsOneWidget,
    );
    expect(find.text('Password is required.'), findsOneWidget);

    await tester.ensureVisible(find.text("Don't have an account? Create one"));
    await tester.tap(find.text("Don't have an account? Create one"));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), '');
    await tester.enterText(find.byType(TextField).at(1), 'a@example.com');
    await tester.enterText(find.byType(TextField).at(2), '123');
    await tester.enterText(find.byType(TextField).at(3), '124');
    await tester.ensureVisible(find.text('Send Verification OTP'));
    await tester.tap(find.text('Send Verification OTP'));
    await tester.pump();
    expect(find.text('Full name is required.'), findsOneWidget);
    expect(
      find.text('Password must be at least 6 characters.'),
      findsOneWidget,
    );
    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets(
    'create account aligns with website Email/WhatsApp OTP and onboarding saves Origin Location, Kul, Gotra, and Contact Details',
    (tester) async {
      final sendRequests = <Map<String, dynamic>>[];
      final verifyRequests = <Map<String, dynamic>>[];
      final selfRequests = <Map<String, dynamic>>[];

      final api = ApiClient(
        sessionStore: MemorySessionStore(),
        httpClient: MockClient((request) async {
          final path = request.url.path;
          if (request.method == 'GET' && path == '/api/locations/suggest') {
            final level = request.url.queryParameters['level'];
            final suggestions = switch (level) {
              'state' => ['Maharashtra'],
              'region' => ['Nashik Division'],
              'district' => ['Nashik'],
              'taluka' => ['Sinnar'],
              'village' => ['Wavi'],
              _ => <String>[],
            };
            return http.Response(
              jsonEncode({'suggestions': suggestions, 'similar': const []}),
              200,
            );
          }
          if (request.method == 'POST' && path == '/api/auth/otp/send') {
            sendRequests.add(
              jsonDecode(request.body) as Map<String, dynamic>,
            );
            return http.Response(
              jsonEncode({'message': 'OTP sent', 'cooldownSeconds': 30}),
              200,
            );
          }
          if (request.method == 'POST' && path == '/api/auth/otp/verify') {
            verifyRequests.add(
              jsonDecode(request.body) as Map<String, dynamic>,
            );
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-new',
                  'email': '',
                  'name': 'Rohan Rathod',
                  'mobileCountryCode': '+91',
                  'mobileNumber': '9823011223',
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                },
              }),
              200,
              headers: {'set-cookie': 'token=new-jwt; Path=/; HttpOnly'},
            );
          }
          if (request.method == 'POST' && path == '/api/people/match') {
            return http.Response(jsonEncode({'matches': const []}), 200);
          }
          if (request.method == 'GET' && path == '/api/tree/search') {
            return http.Response(
              jsonEncode({'matches': const [], 'nearbyMatches': const []}),
              200,
            );
          }
          if (request.method == 'POST' && path == '/api/people/self') {
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            selfRequests.add(body);
            return http.Response(
              jsonEncode({
                'rootPersonId': 'p-self',
                'treeId': 't-new',
                'person': {
                  'id': 'p-self',
                  'name': body['name'],
                  'phone': body['phone'] ?? '',
                  'address': body['address'] ?? '',
                  'email': body['email'] ?? '',
                },
              }),
              201,
            );
          }
          if (request.method == 'GET' && path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-new',
                  'email': '',
                  'name': 'Rohan Rathod',
                  'mobileCountryCode': '+91',
                  'mobileNumber': '9823011223',
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                },
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        }),
      );

      await tester.pumpWidget(GenealogyApp(api: api));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text("Don't have an account? Create one"));
    await tester.tap(find.text("Don't have an account? Create one"));
      await tester.pumpAndSettle();

      // Website-aligned 4-field registration form (no duplicate Contact Number or Origin Location here).
      expect(find.text('Email / WhatsApp Number *'), findsOneWidget);
      expect(find.text('Origin Location'), findsNothing);
      expect(find.text('Contact Number'), findsNothing);
      expect(find.text('Current Address'), findsNothing);
      expect(find.text('Send Verification OTP'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), 'Rohan Rathod');
      await tester.enterText(find.byType(TextField).at(1), '9823011223');
      await tester.enterText(find.byType(TextField).at(2), 'secret123');
      await tester.enterText(find.byType(TextField).at(3), 'secret123');
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Send Verification OTP'));
      await tester.tap(find.text('Send Verification OTP'));
      await tester.pumpAndSettle();

      expect(sendRequests, hasLength(1));
      expect(sendRequests.single, {
        'purpose': 'register',
        'countryCode': '+91',
        'mobileNumber': '9823011223',
        'name': 'Rohan Rathod',
        'otpChannel': 'whatsapp',
      });
      expect(
        find.text(
          'Enter the 6-digit OTP sent to 9823011223. Expires in 5 minutes.',
        ),
        findsOneWidget,
      );
      expect(find.text('Resend OTP in 30s'), findsOneWidget);

      // Verify OTP & Create Account.
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Verify OTP & Create Account'));
      await tester.tap(find.text('Verify OTP & Create Account'));
      await tester.pumpAndSettle();

      expect(verifyRequests, hasLength(1));
      expect(verifyRequests.single, {
        'purpose': 'register',
        'countryCode': '+91',
        'mobileNumber': '9823011223',
        'otp': '123456',
        'name': 'Rohan Rathod',
        'password': 'secret123',
      });

      // Signed in -> OnboardingScreen pre-fills name & registered WhatsApp mobile number.
      expect(find.text('Vanshavali setup'), findsOneWidget);
      expect(find.text('Rohan Rathod'), findsOneWidget);
      expect(find.textContaining('98765'), findsNothing);
      expect(
        tester
            .widget<TextFormField>(
              find.widgetWithText(TextFormField, 'Contact Number'),
            )
            .controller
            ?.text,
        '+91 9823011223',
      );

      final addrField = find.widgetWithText(TextFormField, 'Current Address');
      await tester.ensureVisible(addrField);
      await tester.enterText(addrField, 'A-102, Sai Residency, Nashik');
      await tester.pumpAndSettle();

      // OriginLocationSelector on OnboardingScreen: India states, Assam hides sub-levels, Maharashtra expands.
      await tester.ensureVisible(find.text('Origin Location'));
      await tester.pumpAndSettle();
      expect(find.text('Origin Location'), findsOneWidget);
      expect(find.text('Outside India (enter manually)'), findsOneWidget);
      expect(find.text('Region (Division)'), findsNothing);
      expect(find.text('District'), findsNothing);
      expect(find.text('Taluka'), findsNothing);
      expect(find.text('Village'), findsNothing);

      // Toggle Outside India on and off.
      final outsideToggle = find.byType(Checkbox);
      await tester.ensureVisible(outsideToggle);
      await tester.pumpAndSettle();
      await tester.tap(outsideToggle);
      await tester.pumpAndSettle();
      expect(find.text('Country / State'), findsOneWidget);
      await tester.tap(outsideToggle);
      await tester.pumpAndSettle();
      expect(find.text('Country / State'), findsNothing);

      // Verify State search covers all of India, list scrolling doesn't auto-close,
      // and non-Maharashtra states keep Region / District / Taluka / Village hidden.
      await tester.ensureVisible(find.text('Search state...'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Search state...'));
      await tester.pumpAndSettle();

      final stateSearch = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Search state...',
      );
      expect(stateSearch, findsOneWidget);
      await tester.enterText(stateSearch, 'Ass');
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Assam'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.drag(find.byType(ListView).last, const Offset(0, -180));
      await tester.pumpAndSettle();
      expect(stateSearch, findsOneWidget);

      await tester.enterText(stateSearch, 'Assam');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Assam').last);
      await tester.pumpAndSettle();
      expect(find.text('Assam'), findsOneWidget);
      expect(find.text('Region (Division)'), findsNothing);

      Future<void> pickLevel(String triggerText, String hint, String option) async {
        final trigger = find.text(triggerText);
        await tester.ensureVisible(trigger);
        await tester.pumpAndSettle();
        await tester.tap(trigger);
        await tester.pumpAndSettle();
        final searchField = find.byWidgetPredicate(
          (w) => w is TextField && w.decoration?.hintText == hint,
        );
        expect(searchField, findsOneWidget);
        await tester.enterText(searchField, option);
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pumpAndSettle();
        await tester.tap(find.text(option).last);
        await tester.pumpAndSettle();
      }

      await pickLevel('Assam', 'Search state...', 'Maharashtra');
      expect(find.text('Region (Division)'), findsOneWidget);
      expect(find.text('District'), findsOneWidget);
      expect(find.text('Taluka'), findsOneWidget);
      expect(find.text('Village'), findsOneWidget);
      await pickLevel('Search region...', 'Search region...', 'Nashik Division');
      await pickLevel('Search district...', 'Search district...', 'Nashik');
      await pickLevel('Search taluka...', 'Search taluka...', 'Sinnar');
      await pickLevel('Search village...', 'Search village...', 'Wavi');

      // Verify Kul / Surname and Gotra suggestion options are available and selectable.
      final kulField = find.widgetWithText(TextField, 'Kul / Surname');
      await tester.ensureVisible(kulField);
      await tester.pumpAndSettle();
      await tester.tap(kulField);
      await tester.pumpAndSettle();
      expect(find.text('Acharya'), findsOneWidget);
      await tester.tap(find.text('Acharya'));
      await tester.pumpAndSettle();

      final gotraField = find.widgetWithText(TextField, 'Gotra');
      await tester.ensureVisible(gotraField);
      await tester.pumpAndSettle();
      await tester.tap(gotraField);
      await tester.pumpAndSettle();
      await tester.enterText(gotraField, 'Bha');
      await tester.pumpAndSettle();
      expect(find.text('Bharadwaj'), findsOneWidget);
      await tester.tap(find.text('Bharadwaj'));
      await tester.pumpAndSettle();

      // Continue -> Search -> Start a new Vanshavali -> sends phone & address in live format.
      final continueBtn = find.widgetWithText(FilledButton, 'Continue');
      await tester.ensureVisible(continueBtn);
      await tester.pumpAndSettle();
      await tester.tap(continueBtn);
      await tester.pumpAndSettle();
      await tester.dragUntilVisible(
        find.text('Start a new Vanshavali'),
        find.byType(ListView),
        const Offset(0, -250),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start a new Vanshavali'));
      await tester.pumpAndSettle();

      expect(selfRequests, hasLength(1));
      expect(selfRequests.single['phone'], '+91 9823011223');
      expect(selfRequests.single['address'], 'A-102, Sai Residency, Nashik');
      expect(selfRequests.single['nativeVillage'], 'Wavi');
      expect(selfRequests.single['kul'], 'Acharya');
      expect(selfRequests.single['gotra'], 'Bharadwaj');
    },
  );

  testWidgets('a saved session with an unreachable server can be retried', (
    tester,
  ) async {
    await tester.pumpWidget(
      GenealogyApp(
        api: ApiClient(
          sessionStore: MemorySessionStore('saved'),
          httpClient: MockClient((_) => throw http.ClientException('refused')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Cannot reach the server'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('an expired session returns to sign in with a reason', (
    tester,
  ) async {
    final store = MemorySessionStore('old');
    await tester.pumpWidget(
      GenealogyApp(
        api: ApiClient(
          sessionStore: store,
          httpClient: MockClient(
            (_) async => http.Response('{"message":"Invalid session."}', 401),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Your session has expired'), findsOneWidget);
    expect(store.token, isNull);
  });

  // The rest drives the real screens against the real backend code.
  final id = DateTime.now().microsecondsSinceEpoch;

  Future<void> phone(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
  }

  final clients = <http.Client>[];
  void closeClients() {
    for (final c in clients) {
      c.close();
    }
    clients.clear();
  }

  ApiClient otherUser() {
    final client = realHttpClient();
    clients.add(client);
    return ApiClient(
      sessionStore: MemorySessionStore(),
      baseUrl: testApiUrl,
      httpClient: client,
    );
  }

  testWidgets('own tree: people, family details, join requests, sign out', (
    tester,
  ) async {
    await phone(tester);
    final app = AppDriver(tester);
    await app.start();
    await app.register('ui.$id@example.com');
    expect(await app.store.read(), isNotNull);

    // Onboarding: no match, so start a new tree.
    await app.tap(find.text('Continue'));
    expect(find.text('Name is required.'), findsOneWidget);
    await app.enter('Full name *', 'Asha Patil');
    await app.tap(find.text('Continue'));
    await app.waitFor(find.text('Search Vanshavali by village'));
    await tester.dragUntilVisible(
      find.text('Start a new Vanshavali'),
      find.byType(ListView),
      const Offset(0, -200),
    );
    await app.tap(find.text('Start a new Vanshavali'));
    await app.waitFor(find.byType(TreeView));
    expect(find.text("Asha Patil's"), findsOneWidget);
    expect(find.text('1 Member'), findsOneWidget);

    // Add a father and a mother.
    for (final (relation, name, total) in [
      ('Father', 'Vijay Patil', '2 Members'),
      ('Mother', 'Sunita Patil', '3 Members'),
    ]) {
      await app.tap(find.text('Add Relative'));
      await app.enter('Full name *', name);
      await app.tap(find.widgetWithText(ChoiceChip, relation));
      await app.tap(find.text('Save Member'));
      await app.waitFor(find.text(total));
    }

    // Duplicate check: use the existing record, as spouse of the mother.
    await app.tap(find.text('List'));
    await app.tap(find.widgetWithText(MemberListCard, 'Sunita Patil'));
    await app.waitFor(find.text('Edit Profile Details'));
    await app.tap(find.widgetWithText(ActionChip, 'Add Spouse'));
    await app.enter('Full name *', 'vijay patil');
    await app.tap(find.text('Save Member'));
    await app.waitFor(find.text('Possible duplicate'));
    await app.tap(find.text('Use'));
    await app.waitFor(find.text('Relative saved.'));
    await app.frames();
    await app.frames();
    expect(find.widgetWithText(ListTile, 'Vijay Patil'), findsWidgets);
    await app.tap(find.byTooltip('Close'));
    await app.waitFor(find.text('3 Members'));

    // Search, open and edit.
    await tester.enterText(find.byType(TextField), 'vijay');
    await app.frames();
    expect(find.widgetWithText(MemberListCard, 'Sunita Patil'), findsNothing);
    await app.tap(find.widgetWithText(MemberListCard, 'Vijay Patil'));
    await app.waitFor(find.text('Edit Profile Details'));
    await app.tap(find.text('Edit Profile Details'));
    await app.enter('Birthplace', 'Nashik');
    await app.tap(find.text('Save changes'));
    await app.waitFor(find.text('Delete person'));
    expect(
      find.byWidgetPredicate((w) => w is Text && w.data == 'Nashik'),
      findsNWidgets(2), // On the card and in the sheet.
    );

    // Delete.
    await app.tap(find.text('Delete person'));
    await app.tap(find.widgetWithText(FilledButton, 'Delete'));
    await app.waitFor(find.text('2 Members'));
    expect(find.widgetWithText(MemberListCard, 'Vijay Patil'), findsNothing);

    // Family details, with OriginLocationSelector from the backend.
    await app.openMenu('Edit Family Details');
    await app.waitFor(find.text('Save details'));
    await app.enter('Gotra', 'Kashyap');
    Future<void> pickOriginLevel(
      String triggerText,
      String searchHint,
      String value,
    ) async {
      await app.tap(find.text(triggerText));
      final searchBox = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == searchHint,
      );
      await tester.enterText(searchBox, value);
      await app.frames();
      await app.tap(find.text(value).last);
    }

    await pickOriginLevel('Search state...', 'Search state...', 'Maharashtra');
    await app.tap(find.text('Search region...'));
    await app.waitFor(find.byType(ListView));
    await app.tap(find.byType(ListTile).first);
    await pickOriginLevel('Search district...', 'Search district...', 'Nashik');
    await pickOriginLevel('Search taluka...', 'Search taluka...', 'Yeola');
    await pickOriginLevel('Search village...', 'Search village...', 'Patoda');
    await app.tap(find.text('Save details'));
    await app.waitFor(find.text('2 Members'));
    await app.tap(find.text('Vanshavali'));
    // Generation 1 is open, Generation 2 opens on request.
    expect(find.text('Generation 1 (1)'), findsOneWidget);
    expect(find.text('Sunita Patil'), findsOneWidget);
    expect(find.text('Asha Patil'), findsNothing);
    await app.tap(find.text('Generation 2 (1)'));
    expect(find.text('Asha Patil'), findsOneWidget);
    await tester.dragUntilVisible(
      find.text('Download PDF'),
      find.byType(VanshavaliView),
      const Offset(0, -200),
    );
    expect(find.text('Kashyap'), findsOneWidget);
    expect(find.text('Patoda, Yeola, Nashik'), findsOneWidget);

    // My profile.
    await app.openMenu('My Profile');
    await app.waitFor(find.text('Edit Profile Details'));
    expect(find.text('Delete person'), findsNothing);
    await app.tap(find.byTooltip('Close'));
    await app.frames();

    // Two people ask to join; approve one and reject the other.
    await tester.runAsync(() async {
      final owner = otherUser();
      final user = await AuthRepository(owner)
          .login('ui.$id@example.com', 'secret-123');
      final treeId = user.treeId!;
      for (final name in ['Nita', 'Omkar']) {
        final api = otherUser();
        await AuthRepository(api)
            .register('${name.toLowerCase()}.$id@example.com', 'secret-123');
        await JoinRequestRepository(api)
            .createForTree(treeId: treeId, name: name);
      }
    });
    await app.openMenu('Refresh');
    await app.waitFor(find.widgetWithText(Badge, '2'));
    await app.tap(find.byTooltip('Join requests'));
    Finder card(String name) => find.ancestor(
      of: find.text('Wants to join your tree as $name'),
      matching: find.byType(Card),
    );
    await app.tap(
      find.descendant(of: card('Nita'), matching: find.text('Approve')),
    );
    await app.waitFor(find.text('Request approved.'));
    await app.waitFor(card('Omkar'));
    expect(card('Nita'), findsNothing);
    await app.tap(
      find.descendant(of: card('Omkar'), matching: find.text('Reject')),
    );
    await app.waitFor(find.text('No pending requests.'));
    await tester.pageBack();
    await app.waitFor(find.text('3 Members'));

    await app.openMenu('Sign Out');
    await app.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await app.waitFor(find.text('Welcome Back'));
    expect(await app.store.read(), isNull);
    app.close();
    closeClients();
  }, skip: testApiUrl.isEmpty);

  testWidgets('shared tree: claim a record, wait for approval, sign in again', (
    tester,
  ) async {
    await phone(tester);
    final owner = otherUser();
    await tester.runAsync(() async {
      await AuthRepository(owner)
          .register('owner-ui.$id@example.com', 'secret-123');
      final people = PeopleRepository(owner);
      final self = await people.createSelf(
        const PersonInput(name: 'Ganesh Owner', gender: Gender.male),
        const TreeDetailsInput(kul: 'Owner'),
      );
      await people.addRelative(
        targetPersonId: self.rootPersonId,
        relation: RelativeRelation.child,
        person: PersonInput(name: 'Claim $id'),
      );
    });

    final app = AppDriver(tester);
    await app.start();
    await app.register('claim-ui.$id@example.com');
    await app.enter('Full name *', 'Claim $id');
    await app.enter("Father's name", 'Ganesh Owner');
    await app.tap(find.text('Continue'));
    await app.waitFor(find.text('Is this you?'));
    expect(find.text('Father: Ganesh Owner'), findsOneWidget);
    await app.tap(find.text('Yes, this is me'));
    await app.waitFor(find.text('Waiting for approval'));

    await tester.runAsync(() async {
      final requests = JoinRequestRepository(owner);
      await requests.approve((await requests.listPending()).single.id);
    });
    await app.tap(find.text('Check approval status'));
    await app.waitFor(find.text('2 Members'));

    // The owner's record is read-only for this member.
    await app.tap(find.text('List'));
    await app.tap(find.widgetWithText(MemberListCard, 'Ganesh Owner'));
    await app.waitFor(find.text('Profile Information'));
    expect(find.text('Edit Profile Details'), findsNothing);
    expect(find.text('Delete person'), findsNothing);
    await app.tap(find.byTooltip('Close'));
    await app.frames();

    await app.openMenu('Sign Out');
    await app.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await app.waitFor(find.text('Welcome Back'));
    await app.enter('Email', 'claim-ui.$id@example.com');
    await app.enter('Password', 'wrong-one');
    await app.tap(find.text('Continue & Send OTP'));
    await app.waitFor(find.text('Invalid credentials or password.'));
    await app.enter('Password', 'secret-123');
    await app.tap(find.text('Continue & Send OTP'));
    await app.waitFor(find.text('2 Members'));
    app.close();
    closeClients();
  }, skip: testApiUrl.isEmpty);

  testWidgets(
    'login matches web OTP flow for email accounts: normalizes email, handles wrong/unset/blocked accounts, Forgot Password reset, and Verify OTP & Sign in',
    (tester) async {
      final loginSendOtpBodies = <Map<String, dynamic>>[];
      final otpSendBodies = <Map<String, dynamic>>[];
      final otpVerifyBodies = <Map<String, dynamic>>[];
      final resetBodies = <Map<String, dynamic>>[];

      var scenario = 'valid';
      final api = ApiClient(
        sessionStore: MemorySessionStore(),
        httpClient: MockClient((req) async {
          final path = req.url.path;
          final body = req.body.isEmpty
              ? const <String, dynamic>{}
              : jsonDecode(req.body) as Map<String, dynamic>;

          if (req.method == 'POST' && path == '/api/auth/login') {
            fail('Flutter email login should use /api/auth/login/send-otp + /api/auth/otp/verify just like the website');
          }

          if (req.method == 'POST' && path == '/api/auth/login/send-otp') {
            loginSendOtpBodies.add(body);
            if (scenario == 'blocked') {
              return http.Response(
                jsonEncode({
                  'message':
                      'Your account has been blocked by an administrator.',
                }),
                403,
              );
            }
            if (scenario == 'unset_password') {
              return http.Response(
                jsonEncode({
                  'message':
                      'No password is set for this account yet. Use "Forgot password?" to set one.',
                }),
                401,
              );
            }
            if (scenario == 'wrong_password') {
              return http.Response(
                jsonEncode({'message': 'Invalid credentials or password.'}),
                401,
              );
            }
            return http.Response(
              jsonEncode({
                'message': '6-digit OTP sent to your email.',
                'cooldownSeconds': 30,
              }),
              200,
            );
          }

          if (req.method == 'POST' && path == '/api/auth/otp/send') {
            otpSendBodies.add(body);
            return http.Response(
              jsonEncode({
                'message': '6-digit OTP sent to your email.',
                'cooldownSeconds': 30,
              }),
              200,
            );
          }

          if (req.method == 'POST' && path == '/api/auth/otp/verify') {
            otpVerifyBodies.add(body);
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-gaurav',
                  'name': 'Gaurav',
                  'email': body['email'],
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                  'role': 'user',
                },
                'token': 'jwt-otp-verified',
              }),
              200,
            );
          }

          if (req.method == 'POST' && path == '/api/auth/forgot-password/reset') {
            resetBodies.add(body);
            scenario = 'valid';
            return http.Response(
              jsonEncode({
                'message':
                    'Password reset successfully. You can now sign in with your new password.',
              }),
              200,
            );
          }

          if (req.method == 'GET' && path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-gaurav',
                  'name': 'Gaurav',
                  'email': 'gauravk2709@gmail.com',
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                  'role': 'user',
                },
              }),
              200,
            );
          }

          if (req.method == 'GET' && path == '/api/locations/suggest') {
            return http.Response(
              jsonEncode({'suggestions': const [], 'similar': const []}),
              200,
            );
          }
          if (req.method == 'POST' && path == '/api/people/match') {
            return http.Response(jsonEncode({'matches': const []}), 200);
          }
          return http.Response(jsonEncode(const {}), 200);
        }),
      );

      await tester.pumpWidget(GenealogyApp(api: api));
      await tester.pumpAndSettle();

      // 1. Blocked account shows clear error message.
      scenario = 'blocked';
      await tester.enterText(
        find.byType(TextField).at(0),
        '  GauravK2709@gmail.com  ',
      );
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      expect(loginSendOtpBodies.last['email'], 'gauravk2709@gmail.com');
      expect(
        find.text('Your account has been blocked by an administrator.'),
        findsOneWidget,
      );

      // 2. Wrong password preserves accurate error.
      scenario = 'wrong_password';
      await tester.ensureVisible(find.text('Continue & Send OTP'));
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      expect(find.text('Invalid credentials or password.'), findsOneWidget);

      // 3. Unset password surfaces Forgot password guidance.
      scenario = 'unset_password';
      await tester.ensureVisible(find.text('Continue & Send OTP'));
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'No password is set for this account yet. Use "Forgot password?" to set one.',
        ),
        findsOneWidget,
      );

      // 4. Forgot password flow resets password and returns cleanly to credentials form.
      await tester.ensureVisible(find.text('Forgot password?'));
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Send Reset OTP'));
      await tester.tap(find.text('Send Reset OTP'));
      await tester.pumpAndSettle();
      expect(otpSendBodies.last['purpose'], 'forgot_password');
      expect(otpSendBodies.last['email'], 'gauravk2709@gmail.com');

      await tester.enterText(find.byType(TextField).at(0), '123456');
      await tester.enterText(find.byType(TextField).at(1), 'newPass123');
      await tester.enterText(find.byType(TextField).at(2), 'newPass123');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Verify OTP & Reset Password'));
      await tester.tap(find.text('Verify OTP & Reset Password'));
      await tester.pumpAndSettle();
      expect(resetBodies.single['email'], 'gauravk2709@gmail.com');
      expect(resetBodies.single['otp'], '123456');
      expect(
        find.textContaining('Password reset successfully.'),
        findsOneWidget,
      );

      // 5. Valid credentials send login OTP via /api/auth/login/send-otp, display server notice,
      // then Verify OTP & Sign in completes login via /api/auth/otp/verify.
      scenario = 'valid';
      await tester.enterText(find.byType(TextField).at(1), 'newPass123');
      await tester.ensureVisible(find.text('Continue & Send OTP'));
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      expect(loginSendOtpBodies.last['email'], 'gauravk2709@gmail.com');
      expect(find.text('6-digit OTP sent to your email.'), findsOneWidget);
      expect(find.text('Verify OTP & Sign in'), findsOneWidget);

      await tester.enterText(find.byType(TextField).last, '654321');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Verify OTP & Sign in'));
      await tester.tap(find.text('Verify OTP & Sign in'));
      await tester.pumpAndSettle();
      expect(otpVerifyBodies.last['purpose'], 'login');
      expect(otpVerifyBodies.last['email'], 'gauravk2709@gmail.com');
      expect(find.text('Vanshavali setup'), findsOneWidget);
    },
  );

  testWidgets('Sign in with OTP option works directly for email accounts', (
    tester,
  ) async {
    final otpSendBodies = <Map<String, dynamic>>[];
    final api = ApiClient(
      sessionStore: MemorySessionStore(),
      httpClient: MockClient((req) async {
        final path = req.url.path;
        final body = req.body.isEmpty
            ? const <String, dynamic>{}
            : jsonDecode(req.body) as Map<String, dynamic>;
        if (req.method == 'POST' && path == '/api/auth/otp/send') {
          otpSendBodies.add(body);
          return http.Response(jsonEncode({'cooldownSeconds': 30}), 200);
        }
        if (req.method == 'POST' && path == '/api/auth/otp/verify') {
          return http.Response(
            jsonEncode({
              'user': {
                'id': 'u-gaurav',
                'name': 'Gaurav',
                'email': body['email'],
                'treeId': null,
                'rootPersonId': null,
                'membershipStatus': 'none',
                'role': 'user',
              },
              'token': 'jwt-otp-only',
            }),
            200,
          );
        }
        return http.Response(jsonEncode(const {}), 200);
      }),
    );

    await tester.pumpWidget(GenealogyApp(api: api));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField).at(0),
      'GauravK2709@gmail.com',
    );
    await tester.tap(find.text('Sign in with OTP instead'));
    await tester.pumpAndSettle();
    expect(otpSendBodies.single['purpose'], 'login');
    expect(otpSendBodies.single['email'], 'gauravk2709@gmail.com');

    await tester.enterText(find.byType(TextField).last, '112233');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Verify OTP & Sign in'));
    await tester.tap(find.text('Verify OTP & Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Vanshavali setup'), findsOneWidget);
  });

  testWidgets(
    'website-registered user with existing 7-member 3-gen family opens Family Tree directly, supports search, session restore, and logout',
    (tester) async {
      final sessionStore = MemorySessionStore();
      var getTreeCalls = 0;

      MockClient createMockClient() => MockClient((req) async {
        final path = req.url.path;
        if (req.method == 'POST' && path == '/api/auth/login/send-otp') {
          return http.Response(
            jsonEncode({
              'message': '6-digit OTP sent to your email.',
              'cooldownSeconds': 30,
              'emailSent': true,
            }),
            200,
          );
        }
        if (req.method == 'POST' && path == '/api/auth/otp/verify') {
          return http.Response(
            jsonEncode({
              'user': {
                'id': 'u-web-1',
                'name': 'Nikita',
                'email': 'member@example.com',
                'treeId': 't-web-family',
                'rootPersonId': 'p-self',
                'membershipStatus': 'approved',
                'role': 'user',
              },
              'token': 'jwt-web-user',
            }),
            200,
          );
        }
        if (req.method == 'GET' && path == '/api/auth/me') {
          return http.Response(
            jsonEncode({
              'user': {
                'id': 'u-web-1',
                'name': 'Nikita',
                'email': 'member@example.com',
                'treeId': 't-web-family',
                'rootPersonId': 'p-self',
                'membershipStatus': 'approved',
                'role': 'user',
              },
            }),
            200,
          );
        }
        if (req.method == 'GET' && path == '/api/tree') {
          getTreeCalls++;
          return http.Response(
            jsonEncode({
              'treeId': 't-web-family',
              'rootPersonId': 'p-self',
              'tree': {
                'id': 't-web-family',
                'name': 'Test Family',
                'kul': 'Patil',
                'gotra': 'Kashyap',
                'district': 'Nashik',
                'taluka': 'Sinnar',
                'nativeVillage': 'Wavi',
              },
              'people': [
                {
                  'id': 'p-g1-a',
                  'name': 'Ancestor One',
                  'gender': 'male',
                  'generation': 1,
                  'relationToUser': 'grandfather',
                  'parents': const [],
                  'spouses': const ['p-g1-b'],
                },
                {
                  'id': 'p-g1-b',
                  'name': 'Ancestor Two',
                  'gender': 'female',
                  'generation': 1,
                  'relationToUser': 'grandmother',
                  'parents': const [],
                  'spouses': const ['p-g1-a'],
                },
                {
                  'id': 'p-g2-a',
                  'name': 'Parent One',
                  'gender': 'male',
                  'generation': 2,
                  'relationToUser': 'father',
                  'parents': const [
                    {'personId': 'p-g1-a', 'type': 'biological'},
                    {'personId': 'p-g1-b', 'type': 'biological'},
                  ],
                  'spouses': const ['p-g2-b'],
                },
                {
                  'id': 'p-g2-b',
                  'name': 'Parent Two',
                  'gender': 'female',
                  'generation': 2,
                  'relationToUser': 'mother',
                  'parents': const [],
                  'spouses': const ['p-g2-a'],
                },
                {
                  'id': 'p-g2-c',
                  'name': 'Uncle Member',
                  'gender': 'male',
                  'generation': 2,
                  'relationToUser': 'uncle',
                  'parents': const [
                    {'personId': 'p-g1-a', 'type': 'biological'},
                    {'personId': 'p-g1-b', 'type': 'biological'},
                  ],
                  'spouses': const [],
                },
                {
                  'id': 'p-self',
                  'name': 'Self Member',
                  'gender': 'female',
                  'generation': 3,
                  'relationToUser': 'self',
                  'isSelf': true,
                  'parents': const [
                    {'personId': 'p-g2-a', 'type': 'biological'},
                    {'personId': 'p-g2-b', 'type': 'biological'},
                  ],
                  'spouses': const [],
                },
                {
                  'id': 'p-g3-b',
                  'name': 'Sibling Member',
                  'gender': 'male',
                  'generation': 3,
                  'relationToUser': 'brother',
                  'parents': const [
                    {'personId': 'p-g2-a', 'type': 'biological'},
                    {'personId': 'p-g2-b', 'type': 'biological'},
                  ],
                  'spouses': const [],
                },
              ],
            }),
            200,
          );
        }
        if (req.method == 'GET' && path == '/api/join-requests') {
          return http.Response(jsonEncode({'requests': const []}), 200);
        }
        if (req.method == 'POST' && path == '/api/auth/logout') {
          return http.Response(jsonEncode({'message': 'Logged out.'}), 200);
        }
        return http.Response(jsonEncode(const {}), 200);
      });

      await tester.pumpWidget(
        GenealogyApp(
          api: ApiClient(
            sessionStore: sessionStore,
            httpClient: createMockClient(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextField).at(0),
        '  Member@Example.com  ',
      );
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Verify OTP & Sign in'));
      await tester.tap(find.text('Verify OTP & Sign in'));
      await tester.pumpAndSettle();

      // Opens existing Family Tree directly — NOT Vanshavali Setup.
      expect(find.text('Vanshavali setup'), findsNothing);
      expect(find.textContaining('7'), findsWidgets);
      expect(find.text('Self Member'), findsWidgets);
      expect(getTreeCalls, greaterThanOrEqualTo(1));

      // Search filters existing members.
      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Uncle Member');
      await tester.pumpAndSettle();
      expect(find.text('Uncle Member'), findsWidgets);

      // App restart restores saved session directly into existing Family Tree.
      expect(sessionStore.token, 'jwt-web-user');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        GenealogyApp(
          api: ApiClient(
            sessionStore: sessionStore,
            httpClient: createMockClient(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Vanshavali setup'), findsNothing);
      expect(find.text('Self Member'), findsWidgets);
    },
  );

  testWidgets(
    'handles server 502 OTP failure, unexpected API payloads, and blocked restored sessions accurately',
    (tester) async {
      // 1. 502 OTP delivery error surfaces specific backend message.
      final api502 = ApiClient(
        sessionStore: MemorySessionStore(),
        httpClient: MockClient((req) async {
          if (req.url.path == '/api/auth/login/send-otp') {
            return http.Response(
              jsonEncode({
                'message':
                    'Could not send verification OTP right now. Please try again shortly.',
              }),
              502,
            );
          }
          return http.Response('{}', 200);
        }),
      );
      await tester.pumpWidget(GenealogyApp(api: api502));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).at(0), 'user@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Could not send verification OTP right now. Please try again shortly.',
        ),
        findsOneWidget,
      );

      // 2. Unexpected 200 login payload without user object surfaces clean error instead of TypeError.
      final apiMalformed = ApiClient(
        sessionStore: MemorySessionStore(),
        httpClient: MockClient((req) async {
          if (req.url.path == '/api/auth/login/send-otp') {
            return http.Response(
              jsonEncode({'message': 'OTP sent', 'cooldownSeconds': 30}),
              200,
            );
          }
          if (req.url.path == '/api/auth/otp/verify') {
            return http.Response(jsonEncode({'ok': true}), 200);
          }
          return http.Response('{}', 200);
        }),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(GenealogyApp(api: apiMalformed));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).at(0), 'user@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Verify OTP & Sign in'));
      await tester.tap(find.text('Verify OTP & Sign in'));
      await tester.pumpAndSettle();
      expect(
        find.text('Unexpected account response from server. Please try again.'),
        findsOneWidget,
      );

      // 3. Blocked account on restored session signs out cleanly and shows blocked banner.
      final blockedStore = MemorySessionStore('old-token');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        GenealogyApp(
          api: ApiClient(
            sessionStore: blockedStore,
            httpClient: MockClient((req) async {
              if (req.url.path == '/api/auth/me') {
                return http.Response(
                  jsonEncode({
                    'message':
                        'Your account has been blocked by an administrator.',
                  }),
                  403,
                );
              }
              return http.Response('{}', 200);
            }),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(blockedStore.token, isNull);
      expect(
        find.text('Your account has been blocked by an administrator.'),
        findsOneWidget,
      );
    },
  );
}
