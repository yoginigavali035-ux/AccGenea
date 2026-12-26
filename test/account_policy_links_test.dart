import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/widgets/account_policy_links.dart';

void main() {
  final opened = <Uri>[];
  var succeeds = true;

  setUp(() {
    opened.clear();
    succeeds = true;
    debugPolicyLauncherOverride = (uri) async {
      opened.add(uri);
      return succeeds;
    };
  });
  tearDown(() => debugPolicyLauncherOverride = null);

  Future<void> show(WidgetTester tester, {String? email, String lang = 'en'}) =>
      tester.pumpWidget(
        MaterialApp(
          locale: Locale(lang),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
          home: Scaffold(body: AccountPolicyLinks(email: email)),
        ),
      );

  testWidgets('signed out: only the privacy policy', (tester) async {
    await show(tester);
    expect(find.text('Delete account'), findsNothing);
    await tester.tap(find.text('Privacy policy'));
    await tester.pumpAndSettle();
    expect(opened.single.toString(), privacyPolicyUrl);
  });

  testWidgets('deletion request is an email naming the account', (tester) async {
    await show(tester, email: 'a+b@example.com');
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    expect(find.textContaining(supportEmail), findsOneWidget);
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(opened.single.scheme, 'mailto');
    expect(opened.single.path, supportEmail);
    expect(
      Uri.decodeComponent(opened.single.query),
      contains('Account email: a+b@example.com'),
    );
  });

  testWidgets('cancel sends nothing; web page opens the site', (tester) async {
    await show(tester, email: 'a@example.com');
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(opened, isEmpty);
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Web page'));
    await tester.pumpAndSettle();
    expect(opened.single.toString(), accountDeletionUrl);
  });

  testWidgets('a failure shows the address; Hindi and Marathi are translated', (
    tester,
  ) async {
    succeeds = false;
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
