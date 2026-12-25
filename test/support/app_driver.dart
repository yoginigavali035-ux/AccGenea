import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/session_store.dart';
import 'package:http/http.dart' as http;

import 'memory_session_store.dart';

const testApiUrl = String.fromEnvironment('TEST_API_URL');

/// Drives the real app against a running test backend.
class AppDriver {
  AppDriver(this.tester);

  final WidgetTester tester;
  final SessionStore store = MemorySessionStore();
  final http.Client _http = realHttpClient();

  Future<void> start() => tester.pumpWidget(
    GenealogyApp(
      api: ApiClient(
        sessionStore: store,
        baseUrl: testApiUrl,
        httpClient: _http,
      ),
    ),
  );

  void close() => _http.close();

  Finder field(String label) => find.widgetWithText(TextField, label);

  /// Lets real network calls finish until [finder] matches.
  Future<void> waitFor(Finder finder) async {
    for (var i = 0; i < 100; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      if (finder.evaluate().isNotEmpty) {
        await frames();
        return;
      }
    }
    fail('Timed out waiting for $finder');
  }

  Future<void> frames() async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> tap(Finder finder) async {
    // A field that was just edited first scrolls itself into view.
    await frames();
    await tester.ensureVisible(finder);
    await frames();
    await tester.tap(finder);
    await frames();
  }

  Future<void> enter(String label, String text) async {
    await tester.ensureVisible(field(label));
    await tester.enterText(field(label), text);
  }

  Future<void> register(String email) async {
    await waitFor(find.text("Don't have an account? Create one"));
    await tap(find.text("Don't have an account? Create one"));
    await enter('Email', email);
    await enter('Password', 'secret-123');
    await enter('Confirm password', 'secret-123');
    await tap(find.text('Create account'));
    await waitFor(find.text('About you'));
  }

  Future<void> openMenu(String item) async {
    await tap(find.byTooltip('Account and options'));
    await tap(find.text(item));
  }
}

/// flutter_test blocks network access; this restores it for one client.
http.Client realHttpClient() =>
    HttpOverrides.runWithHttpOverrides(http.Client.new, _RealHttp());

class _RealHttp extends HttpOverrides {}
