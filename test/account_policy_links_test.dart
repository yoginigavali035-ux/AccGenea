import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/repositories/auth_repository.dart';
import 'package:genealogy_application/state/auth_controller.dart';
import 'package:genealogy_application/widgets/account_policy_links.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';

import 'support/memory_session_store.dart';

void main() {
  final opened = <Uri>[];
  final calls = <String>[];
  var launchSucceeds = true;
  var deleteStatus = 200;
  late MemorySessionStore store;
  late AuthController auth;

  setUp(() async {
    opened.clear();
    calls.clear();
    launchSucceeds = true;
    deleteStatus = 200;
    debugPolicyLauncherOverride = (uri) async {
      opened.add(uri);
      return launchSucceeds;
    };
    store = MemorySessionStore();
    await store.write('session-token');
    final api = ApiClient(
      sessionStore: store,
      baseUrl: 'http://test',
      httpClient: MockClient((request) async {
        calls.add('${request.method} ${request.url.path}');
        if (request.method == 'DELETE') {
          expect(request.headers['Cookie'], 'token=session-token');
          return http.Response(
            jsonEncode({'message': 'Server says $deleteStatus'}),
            deleteStatus,
          );
        }
        return http.Response(
          jsonEncode({
            'user': {'id': 'u1', 'email': 'a@example.com'},
          }),
          200,
        );
      }),
    );
    auth = AuthController(api, AuthRepository(api));
    await auth.restore();
    expect(auth.status, AuthStatus.signedIn);
    calls.clear();
  });
  tearDown(() => debugPolicyLauncherOverride = null);

  Future<void> show(WidgetTester tester, {String? email, String lang = 'en'}) =>
      tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: auth,
          child: MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
            home: Scaffold(body: AccountPolicyLinks(email: email)),
          ),
        ),
      );

  Future<void> openDialog(WidgetTester tester) async {
    await show(tester, email: 'a@example.com');
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    expect(find.text('a@example.com'), findsOneWidget);
  }

  final confirm = find.widgetWithText(FilledButton, 'Delete account');

  testWidgets('signed out: only the privacy policy', (tester) async {
    await show(tester);
    expect(find.text('Delete account'), findsNothing);
    await tester.tap(find.text('Privacy policy'));
    await tester.pumpAndSettle();
    expect(opened.single.toString(), privacyPolicyUrl);
  });

  testWidgets('cancel deletes nothing', (tester) async {
    await openDialog(tester);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(calls, isEmpty);
    expect(auth.status, AuthStatus.signedIn);
  });

  testWidgets('confirming deletes the account and signs out', (tester) async {
    await openDialog(tester);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(calls, ['DELETE /api/auth/account']);
    expect(auth.status, AuthStatus.signedOut);
    expect(auth.sessionExpired, isFalse);
    expect(await store.read(), isNull);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Your account has been deleted.'), findsOneWidget);
  });

  testWidgets('a refusal is shown and the user stays signed in', (
    tester,
  ) async {
    deleteStatus = 403;
    await openDialog(tester);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.text('Server says 403'), findsOneWidget);
    expect(auth.status, AuthStatus.signedIn);
    expect(await store.read(), 'session-token');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Your account has been deleted.'), findsNothing);
  });

  testWidgets('a failed link shows the address; Hindi and Marathi exist', (
    tester,
  ) async {
    launchSucceeds = false;
    await show(tester);
    await tester.tap(find.text('Privacy policy'));
    await tester.pump();
    expect(find.textContaining(privacyPolicyUrl), findsOneWidget);
    await show(tester, email: 'a@example.com', lang: 'hi');
    await tester.pumpAndSettle();
    expect(find.text('खाता हटाएँ'), findsOneWidget);
    await show(tester, email: 'a@example.com', lang: 'mr');
    await tester.pumpAndSettle();
    expect(find.text('खाते हटवा'), findsOneWidget);
  });
}
