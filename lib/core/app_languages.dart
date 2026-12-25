import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// Metadata for a supported UI language.
class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.englishName,
    this.isRtl = false,
    this.materialFallbackCode,
  });

  final String code;
  final String nativeName;
  final String englishName;
  final bool isRtl;
  final String? materialFallbackCode;

  Locale get locale => Locale(code);
}

/// English (default) plus all 22 languages in India's Eighth Schedule.
const List<AppLanguage> supportedAppLanguages = [
  AppLanguage(code: 'en', nativeName: 'English', englishName: 'English'),
  AppLanguage(code: 'hi', nativeName: 'हिन्दी', englishName: 'Hindi'),
  AppLanguage(code: 'mr', nativeName: 'मराठी', englishName: 'Marathi'),
  AppLanguage(code: 'gu', nativeName: 'ગુજરાતી', englishName: 'Gujarati'),
  AppLanguage(code: 'bn', nativeName: 'বাংলা', englishName: 'Bengali'),
  AppLanguage(code: 'ta', nativeName: 'தமிழ்', englishName: 'Tamil'),
  AppLanguage(code: 'te', nativeName: 'తెలుగు', englishName: 'Telugu'),
  AppLanguage(code: 'kn', nativeName: 'ಕನ್ನಡ', englishName: 'Kannada'),
  AppLanguage(code: 'ml', nativeName: 'മലയാളം', englishName: 'Malayalam'),
  AppLanguage(code: 'pa', nativeName: 'ਪੰਜਾਬੀ', englishName: 'Punjabi'),
  AppLanguage(code: 'or', nativeName: 'ଓଡ଼ିଆ', englishName: 'Odia'),
  AppLanguage(code: 'as', nativeName: 'অসমীয়া', englishName: 'Assamese'),
  AppLanguage(
    code: 'ur',
    nativeName: 'اردو',
    englishName: 'Urdu',
    isRtl: true,
  ),
  AppLanguage(
    code: 'sa',
    nativeName: 'संस्कृतम्',
    englishName: 'Sanskrit',
    materialFallbackCode: 'hi',
  ),
  AppLanguage(code: 'ne', nativeName: 'नेपाली', englishName: 'Nepali'),
  AppLanguage(
    code: 'kok',
    nativeName: 'कोंकणी',
    englishName: 'Konkani',
    materialFallbackCode: 'mr',
  ),
  AppLanguage(
    code: 'sd',
    nativeName: 'سنڌي',
    englishName: 'Sindhi',
    isRtl: true,
    materialFallbackCode: 'ur',
  ),
  AppLanguage(
    code: 'ks',
    nativeName: 'کٲشُر',
    englishName: 'Kashmiri',
    isRtl: true,
    materialFallbackCode: 'ur',
  ),
  AppLanguage(
    code: 'mai',
    nativeName: 'मैथिली',
    englishName: 'Maithili',
    materialFallbackCode: 'hi',
  ),
  AppLanguage(
    code: 'doi',
    nativeName: 'डोगरी',
    englishName: 'Dogri',
    materialFallbackCode: 'hi',
  ),
  AppLanguage(
    code: 'brx',
    nativeName: 'बड़ो',
    englishName: 'Bodo',
    materialFallbackCode: 'hi',
  ),
  AppLanguage(
    code: 'sat',
    nativeName: 'ᱥᱟᱱᱛᱟᱲᱤ',
    englishName: 'Santali',
    materialFallbackCode: 'en',
  ),
  AppLanguage(
    code: 'mni',
    nativeName: 'ꯃꯩꯇꯩꯂꯣꯟ',
    englishName: 'Manipuri (Meitei)',
    materialFallbackCode: 'en',
  ),
];

AppLanguage appLanguageForLocale(Locale locale) {
  for (final lang in supportedAppLanguages) {
    if (lang.code == locale.languageCode) return lang;
  }
  return supportedAppLanguages.first;
}

Locale _materialFallback(Locale locale) {
  final lang = appLanguageForLocale(locale);
  return Locale(lang.materialFallbackCode ?? 'en');
}

/// Provides Material localizations for Indian languages not bundled in
/// `GlobalMaterialLocalizations` (e.g. Sanskrit, Konkani, Maithili, Santali).
class FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      supportedAppLanguages.any((l) => l.code == locale.languageCode) &&
      !GlobalMaterialLocalizations.delegate.isSupported(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(_materialFallback(locale));

  @override
  bool shouldReload(FallbackMaterialLocalizationsDelegate old) => false;
}

/// Provides Cupertino localizations for languages outside Flutter's built-in set.
class FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      supportedAppLanguages.any((l) => l.code == locale.languageCode) &&
      !GlobalCupertinoLocalizations.delegate.isSupported(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(_materialFallback(locale));

  @override
  bool shouldReload(FallbackCupertinoLocalizationsDelegate old) => false;
}

/// Provides text direction (RTL for Urdu, Sindhi, Kashmiri; LTR otherwise) for
/// languages outside Flutter's built-in `GlobalWidgetsLocalizations`.
class FallbackWidgetsLocalizationsDelegate
    extends LocalizationsDelegate<WidgetsLocalizations> {
  const FallbackWidgetsLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      supportedAppLanguages.any((l) => l.code == locale.languageCode) &&
      !GlobalWidgetsLocalizations.delegate.isSupported(locale);

  @override
  Future<WidgetsLocalizations> load(Locale locale) async {
    final lang = appLanguageForLocale(locale);
    if (lang.isRtl) {
      return GlobalWidgetsLocalizations.delegate.load(const Locale('ur'));
    }
    return GlobalWidgetsLocalizations.delegate.load(_materialFallback(locale));
  }

  @override
  bool shouldReload(FallbackWidgetsLocalizationsDelegate old) => false;
}
