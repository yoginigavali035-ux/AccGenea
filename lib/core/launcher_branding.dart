import 'package:flutter/services.dart';

/// Synchronizes the Android home-screen launcher icon and app display name
/// with the user's currently selected app language.
class LauncherBranding {
  LauncherBranding._();

  static const MethodChannel _channel = MethodChannel(
    'com.acczite.accgenea/launcher_branding',
  );

  /// Updates the active Android launcher alias for [languageCode].
  ///
  /// Swallows [MissingPluginException] and [PlatformException] so web, desktop,
  /// and widget tests continue running cleanly without native handlers.
  static Future<void> syncLanguage(String languageCode) async {
    try {
      await _channel.invokeMethod<void>('setLanguage', <String, String>{
        'code': languageCode,
      });
    } on MissingPluginException {
      // Ignored on non-Android platforms and headless unit tests.
    } on PlatformException {
      // Keep language switching resilient if the platform launcher rejects it.
    }
  }
}
