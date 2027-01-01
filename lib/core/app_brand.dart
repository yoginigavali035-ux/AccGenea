import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/locale_controller.dart';

/// Variants for rendering the VanshVaat brand artwork without cropping.
enum BrandLogoVariant {
  /// Full language-appropriate logo (master for Devanagari, tree emblem otherwise).
  auto,

  /// Full lockup for Splash, Login/Register hero, and About screens.
  full,

  /// Language-neutral tree emblem for compact headers, sidebars, and icons.
  emblem,

  /// Marathi wordmark artwork when Marathi is active, falling back to emblem.
  wordmark,
}

/// Immutable branding metadata resolved for a specific UI language.
class LanguageBranding {
  const LanguageBranding({
    required this.languageCode,
    required this.appName,
    required this.isDevanagari,
    this.isMarathi = false,
  });

  final String languageCode;
  final String appName;
  final bool isDevanagari;
  final bool isMarathi;

  /// Primary image asset appropriate for [variant] in this language.
  ///
  /// Non-Devanagari languages never display the Devanagari wordmark or master
  /// Marathi script; they use the language-neutral tree emblem paired with the
  /// localized native app name.
  String logoAssetFor(BrandLogoVariant variant) => switch (variant) {
    BrandLogoVariant.emblem => AppBrand.treeEmblemAsset,
    BrandLogoVariant.wordmark =>
      isMarathi ? AppBrand.marathiWordmarkAsset : AppBrand.treeEmblemAsset,
    BrandLogoVariant.full || BrandLogoVariant.auto =>
      isDevanagari ? AppBrand.masterLogoAsset : AppBrand.treeEmblemAsset,
  };
}

/// Centralized dynamic branding service mapping each supported locale to its
/// native-script app name and matching asset from `assets/images/branding/`.
abstract final class AppBrand {
  static const defaultName = 'Vanshwat';
  static const name = defaultName;
  static const marathiName = 'वंशवाट';
  static const category = 'Genealogy';
  static const tagline = 'आपल्या कुटुंबाच्या पिढ्यानपिढ्यांचा प्रवास';

  static const masterLogoAsset =
      'assets/images/branding/vanshwat_logo_master.png';
  static const marathiWordmarkAsset =
      'assets/images/branding/vanshwat_marathi_wordmark.png';
  static const treeEmblemAsset =
      'assets/images/branding/vanshwat_tree_emblem.png';
  static const fallbackLogoAsset = 'assets/images/vanshvaat_logo.png';

  static const logoAsset = masterLogoAsset;
  static const logoFileSize = 1254.0;

  static const Map<String, double> _aspectRatios = {
    masterLogoAsset: 1.0,
    marathiWordmarkAsset: 1035.0 / 400.0,
    treeEmblemAsset: 1020.0 / 685.0,
    fallbackLogoAsset: 1.0,
  };

  static const Set<String> _devanagariCodes = {
    'mr',
    'hi',
    'sa',
    'ne',
    'kok',
    'mai',
    'doi',
    'brx',
  };

  static const Map<String, String> _localizedNames = {
    'en': 'Vanshwat',
    'mr': 'वंशवाट',
    'hi': 'वंशवाट',
    'kn': 'ವಂಶವಾಟ',
    'gu': 'વંશવાટ',
    'bn': 'বংশবাট',
    'ta': 'வம்சவாட்',
    'te': 'వంశవాట్',
    'ml': 'വംശവാട്',
    'pa': 'ਵੰਸ਼ਵਾਟ',
    'or': 'ବଂଶବାଟ',
    'as': 'বংশবাট',
    'ur': 'ونش واٹ',
    'sa': 'वंशवाट',
    'ne': 'वंशवाट',
    'kok': 'वंशवाट',
    'sd': 'ونشواٽ',
    'ks': 'ونش واٹ',
    'mai': 'वंशवाट',
    'doi': 'वंशवाट',
    'brx': 'वंशवाट',
    'sat': 'ᱣᱟᱱᱥᱣᱟᱴ',
    'mni': 'ꯚꯟꯁꯋꯥꯠ',
  };

  /// Returns native branding for [languageCode], falling back to `'en'`.
  static LanguageBranding forLanguageCode(String languageCode) {
    final code = languageCode.trim().toLowerCase();
    return LanguageBranding(
      languageCode: _localizedNames.containsKey(code) ? code : 'en',
      appName: _localizedNames[code] ?? defaultName,
      isDevanagari: _devanagariCodes.contains(code),
      isMarathi: code == 'mr',
    );
  }

  /// Returns native branding for [locale].
  static LanguageBranding forLocale(Locale locale) =>
      forLanguageCode(locale.languageCode);

  /// Natural width / height aspect ratio of [assetPath] so widgets never
  /// stretch or crop the branding images.
  static double aspectRatioFor(String assetPath) =>
      _aspectRatios[assetPath] ?? 1.0;

  /// Resolves active branding from [LocaleController] or [Localizations] so any
  /// widget using this updates automatically when the language changes.
  static LanguageBranding of(BuildContext context) {
    Locale? locale;
    try {
      locale = context.watch<LocaleController?>()?.locale;
    } on ProviderNotFoundException {
      locale = null;
    }
    locale ??= Localizations.maybeLocaleOf(context);
    return forLocale(locale ?? const Locale('en'));
  }
}
