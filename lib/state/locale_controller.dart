import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_languages.dart';
import '../core/launcher_branding.dart';

/// Persists and exposes the user's selected UI [Locale].
abstract class LocaleStore {
  Future<String?> read();
  Future<void> write(String code);
}

class SharedPrefsLocaleStore implements LocaleStore {
  const SharedPrefsLocaleStore();

  static const _key = 'preferred_locale';

  @override
  Future<String?> read() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  @override
  Future<void> write(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, code);
  }
}

class LocaleController extends ChangeNotifier {
  LocaleController({LocaleStore? store})
    : _store = store ?? const SharedPrefsLocaleStore();

  final LocaleStore _store;
  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  AppLanguage get currentLanguage => appLanguageForLocale(_locale);

  Future<void> restore() async {
    final saved = await _store.read();
    if (saved == null) return;
    final match = supportedAppLanguages.where((l) => l.code == saved);
    if (match.isNotEmpty) {
      _locale = match.first.locale;
      notifyListeners();
      unawaited(LauncherBranding.syncLanguage(match.first.code));
    }
  }

  Future<void> setLocale(Locale locale) async {
    final lang = appLanguageForLocale(locale);
    if (_locale.languageCode != lang.code) {
      _locale = lang.locale;
      notifyListeners();
    }
    await _store.write(lang.code);
    unawaited(LauncherBranding.syncLanguage(lang.code));
  }
}
