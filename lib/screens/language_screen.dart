import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_languages.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../state/locale_controller.dart';

/// Language selection screen offering English and all 22 Indian Eighth
/// Schedule languages with search, native labels, and persistent locale state.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final _search = TextEditingController();
  late String _selectedCode;
  bool _initialized = false;
  bool _applying = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _selectedCode =
          context.read<LocaleController>().currentLanguage.code;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<AppLanguage> get _filteredLanguages {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) return supportedAppLanguages;
    return supportedAppLanguages.where((lang) {
      return lang.nativeName.toLowerCase().contains(q) ||
          lang.englishName.toLowerCase().contains(q) ||
          lang.code.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _applyLanguage() async {
    if (_applying) return;
    setState(() => _applying = true);
    final selected = supportedAppLanguages.firstWhere(
      (lang) => lang.code == _selectedCode,
      orElse: () => supportedAppLanguages.first,
    );
    await context.read<LocaleController>().setLocale(selected.locale);
    if (!mounted) return;
    final localized = lookupAppLocalizations(selected.locale);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(localized.languageApplied(selected.nativeName))),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filtered = _filteredLanguages;

    return Scaffold(
      backgroundColor: Brand.ivory,
      appBar: AppBar(
        backgroundColor: Brand.tealDeep,
        foregroundColor: Colors.white,
        title: Text(l10n.chooseLanguage),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
            decoration: const BoxDecoration(
              gradient: Brand.headerGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.selectPreferredLanguage,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Brand.goldBright,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: l10n.searchLanguageHint,
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: Brand.tealDark,
                    ),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: l10n.clearSearch,
                            onPressed: () {
                              _search.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Brand.mintBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        color: Brand.gold,
                        width: 1.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.noMatchingLanguages,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Brand.muted,
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final lang = filtered[index];
                      final selected = lang.code == _selectedCode;
                      return _LanguageCard(
                        language: lang,
                        selected: selected,
                        rtlLabel: l10n.rtlBadge,
                        onTap: () => setState(() => _selectedCode = lang.code),
                      );
                    },
                  ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Brand.mintBorder)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x14064E46),
                    blurRadius: 12,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: _applying ? null : _applyLanguage,
                  style: FilledButton.styleFrom(
                    backgroundColor: Brand.emerald,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: _applying
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_rounded),
                  label: Text(
                    l10n.applyLanguage,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.language,
    required this.selected,
    required this.rtlLabel,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final String rtlLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.softGreen : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? Brand.emerald : Brand.mintBorder,
              width: selected ? 1.8 : 1,
            ),
            boxShadow: selected ? Brand.cardShadow : null,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected
                      ? Brand.emerald.withValues(alpha: 0.14)
                      : Brand.ivory,
                  border: Border.all(
                    color: selected ? Brand.emerald : Brand.mintBorder,
                  ),
                ),
                child: Text(
                  language.code.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: selected ? Brand.tealDeep : Brand.muted,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            language.nativeName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Brand.navy,
                              height: 1.25,
                            ),
                          ),
                        ),
                        if (language.isRtl) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Brand.goldLight,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Brand.goldBorder),
                            ),
                            child: Text(
                              rtlLabel,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Brand.goldText,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      language.englishName,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Brand.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? Brand.emerald : Brand.slate300,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
