import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/transliteration.dart';
import '../models/person.dart';

/// Persists manual per-person, per-language spelling corrections locally so
/// original database names remain unchanged while regional preferences stick.
abstract class NameOverrideStore {
  Future<Map<String, Map<String, String>>> read();
  Future<void> write(Map<String, Map<String, String>> data);
}

class SharedPrefsNameOverrideStore implements NameOverrideStore {
  const SharedPrefsNameOverrideStore();

  static const _key = 'person_name_overrides_v2';

  @override
  Future<Map<String, Map<String, String>>> read() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null || raw.isEmpty) return {};
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final entry in decoded.entries)
          if (entry.value is Map)
            entry.key: {
              for (final lang in (entry.value as Map).entries)
                if (lang.value is String && (lang.value as String).trim().isNotEmpty)
                  lang.key.toString(): (lang.value as String).trim(),
            },
      };
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> write(Map<String, Map<String, String>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(data));
  }
}

class NameLocalizationController extends ChangeNotifier {
  NameLocalizationController({NameOverrideStore? store})
    : _store = store ?? const SharedPrefsNameOverrideStore();

  final NameOverrideStore _store;
  Map<String, Map<String, String>> _overrides = {};

  Future<void> restore() async {
    _overrides = await _store.read();
    notifyListeners();
  }

  /// Resolves a family member's display name for [languageCode].
  ///
  /// - In English (`en`), returns the original [Person.displayName].
  /// - Otherwise returns the saved manual correction if one exists, or the
  ///   automatic phonetic transliteration.
  String displayName(Person person, String languageCode) {
    if (languageCode == 'en') return person.displayName;
    final saved = _overrides[person.id]?[languageCode];
    if (saved != null && saved.trim().isNotEmpty) return saved;
    return transliteratePersonName(person.displayName, languageCode);
  }

  /// Transliterates plain text names (such as tree titles or pending match
  /// records that do not have a saved person override) for [languageCode].
  String transliterateText(String text, String languageCode) {
    if (languageCode == 'en') return text;
    return transliteratePersonName(text, languageCode);
  }

  String? customOverride(String personId, String languageCode) =>
      _overrides[personId]?[languageCode];

  bool hasCustomOverride(String personId, String languageCode) =>
      (_overrides[personId]?[languageCode]?.trim().isNotEmpty ?? false);

  /// All stored manual spelling overrides across languages for [personId].
  Iterable<String> allSavedOverrides(String personId) =>
      _overrides[personId]?.values ?? const [];

  /// Saves a user-corrected localized spelling for [personId] in
  /// [languageCode], or removes it if [value] is blank.
  Future<void> setCustomName(
    String personId,
    String languageCode,
    String value,
  ) async {
    if (languageCode == 'en') return;
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      await clearCustomName(personId, languageCode);
      return;
    }
    final perPerson = Map<String, String>.from(_overrides[personId] ?? const {});
    perPerson[languageCode] = trimmed;
    _overrides = {..._overrides, personId: perPerson};
    notifyListeners();
    await _store.write(_overrides);
  }

  /// Removes a manual correction so automatic transliteration is used again.
  Future<void> clearCustomName(String personId, String languageCode) async {
    final existing = _overrides[personId];
    if (existing == null || !existing.containsKey(languageCode)) return;
    final perPerson = Map<String, String>.from(existing)..remove(languageCode);
    final updated = Map<String, Map<String, String>>.from(_overrides);
    if (perPerson.isEmpty) {
      updated.remove(personId);
    } else {
      updated[personId] = perPerson;
    }
    _overrides = updated;
    notifyListeners();
    await _store.write(_overrides);
  }
}
