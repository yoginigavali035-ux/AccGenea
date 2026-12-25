import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';

/// Common Indian family surnames / Kul options (matching the web app).
const List<String> kKulSuggestions = [
  'Acharya',
  'Agarwal',
  'Aggarwal',
  'Agrawal',
  'Ahir',
  'Ahire',
  'Ahuja',
  'Apte',
  'Arora',
  'Awasthi',
  'Babu',
  'Baghel',
  'Bajaj',
  'Bakshi',
  'Balaji',
  'Bandyopadhyay',
  'Banerjee',
  'Bansal',
  'Bapat',
  'Barot',
  'Basu',
  'Batra',
  'Bedi',
  'Bhadra',
  'Bhagat',
  'Bhalla',
  'Bhamre',
  'Bhandari',
  'Bhardwaj',
  'Bhargava',
  'Bhat',
  'Bhatia',
  'Bhatt',
  'Bhattacharya',
  'Bhosale',
  'Bhonsle',
  'Bisht',
  'Bishnoi',
  'Biswas',
  'Borse',
  'Bose',
  'Brahmbhatt',
  'Chakraborty',
  'Chandel',
  'Chandra',
  'Chatterjee',
  'Chaturvedi',
  'Chaudhari',
  'Chaudhary',
  'Chauhan',
  'Chavan',
  'Chawla',
  'Chitale',
  'Chopra',
  'Choudhary',
  'Choudhury',
  'Dalal',
  'Darji',
  'Das',
  'Dasgupta',
  'Datta',
  'Dave',
  'De',
  'Debnath',
  'Deol',
  'Desai',
  'Deshmukh',
  'Deshpande',
  'Dev',
  'Devi',
  'Dey',
  'Dhangar',
  'Dhar',
  'Dhawan',
  'Dhillon',
  'Dixit',
  'Doshi',
  'Dubey',
  'Dutta',
  'Dwivedi',
  'Gadgil',
  'Gaikwad',
  'Gandhi',
  'Ganguly',
  'Garg',
  'Gautam',
  'Ghosh',
  'Gill',
  'Goel',
  'Gohil',
  'Gokhale',
  'Gopal',
  'Goswami',
  'Gowda',
  'Goyal',
  'Grewal',
  'Grover',
  'Guha',
  'Gupta',
  'Haldar',
  'Handa',
  'Hegde',
  'Holkar',
  'Iyengar',
  'Iyer',
  'Jadhav',
  'Jadeja',
  'Jagtap',
  'Jain',
  'Jaiswal',
  'Jani',
  'Jat',
  'Jha',
  'Jindal',
  'Joshi',
  'Kadam',
  'Kale',
  'Kamath',
  'Kamble',
  'Kapoor',
  'Kapur',
  'Kar',
  'Kashyap',
  'Kaur',
  'Kaushik',
  'Khandelwal',
  'Khanna',
  'Khatri',
  'Kulkarni',
  'Kumar',
  'Kumari',
  'Kumbhar',
  'Kurian',
  'Lahiri',
  'Lal',
  'Lohana',
  'Lohar',
  'Mahajan',
  'Maheshwari',
  'Maiti',
  'Majumdar',
  'Malhotra',
  'Mali',
  'Malik',
  'Mandal',
  'Mane',
  'Mani',
  'Marathe',
  'Mathur',
  'Maurya',
  'Meena',
  'Mehta',
  'Menon',
  'Mishra',
  'Mistry',
  'Mitra',
  'Mittal',
  'Modi',
  'Mohanty',
  'Mondal',
  'More',
  'Mukherjee',
  'Murthy',
  'Naidu',
  'Naik',
  'Nair',
  'Nambiar',
  'Nanda',
  'Narayan',
  'Nath',
  'Nayak',
  'Negi',
  'Nhavi',
  'Nigam',
  'Nikam',
  'Oswal',
  'Padhi',
  'Pai',
  'Pal',
  'Panchal',
  'Panda',
  'Pande',
  'Pandey',
  'Pandit',
  'Pandya',
  'Panicker',
  'Pant',
  'Parikh',
  'Parmar',
  'Pardeshi',
  'Patel',
  'Pathak',
  'Patil',
  'Patnaik',
  'Patwardhan',
  'Pawar',
  'Phadke',
  'Pillai',
  'Prajapati',
  'Prasad',
  'Purohit',
  'Qureshi',
  'Raghavan',
  'Rai',
  'Rajput',
  'Raju',
  'Ram',
  'Rana',
  'Ranade',
  'Rao',
  'Rastogi',
  'Rathod',
  'Rathore',
  'Raut',
  'Raval',
  'Rawat',
  'Ray',
  'Reddy',
  'Roy',
  'Saha',
  'Sahu',
  'Saini',
  'Salunkhe',
  'Sandhu',
  'Sanghvi',
  'Sankpal',
  'Sarkar',
  'Sarma',
  'Sastry',
  'Sathe',
  'Sawant',
  'Saxena',
  'Scindia',
  'Sen',
  'Sengupta',
  'Seth',
  'Sethi',
  'Shah',
  'Sharma',
  'Shastri',
  'Shekhar',
  'Shelke',
  'Shetty',
  'Shimpi',
  'Shinde',
  'Shrivastava',
  'Shukla',
  'Siddiqui',
  'Sidhu',
  'Singh',
  'Singhal',
  'Sinha',
  'Solanki',
  'Soman',
  'Sonar',
  'Sonawane',
  'Soni',
  'Srivastava',
  'Subramanian',
  'Suryavanshi',
  'Sutar',
  'Swamy',
  'Tailor',
  'Talwar',
  'Tandon',
  'Teli',
  'Thakor',
  'Thakur',
  'Thomas',
  'Thorat',
  'Tilak',
  'Tiwari',
  'Tripathi',
  'Trivedi',
  'Tyagi',
  'Upadhyay',
  'Vaghela',
  'Vaidya',
  'Varma',
  'Vashisht',
  'Verma',
  'Vishwakarma',
  'Vyas',
  'Wagh',
  'Waghmare',
  'Yadav',
  'Zaveri',
];

/// Common Indian Gotra options (matching the web app).
const List<String> kGotraSuggestions = [
  'Agastya',
  'Angiras',
  'Atri',
  'Atreya',
  'Bharadwaj',
  'Bhargava',
  'Bhrigu',
  'Chyavana',
  'Daksha',
  'Devarata',
  'Dhananjaya',
  'Galava',
  'Garg',
  'Gargya',
  'Gautam',
  'Harita',
  'Jamadagni',
  'Kanva',
  'Kapi',
  'Kapila',
  'Kashyap',
  'Katyayana',
  'Kaundinya',
  'Kaushik',
  'Kratu',
  'Kundina',
  'Lomash',
  'Maitreya',
  'Mandavya',
  'Marichi',
  'Markandeya',
  'Maudgalya',
  'Mudgal',
  'Parashar',
  'Pulaha',
  'Pulastya',
  'Rohita',
  'Sankritya',
  'Savarna',
  'Shandilya',
  'Shaunak',
  'Sunaka',
  'Upamanyu',
  'Valmiki',
  'Vashistha',
  'Vatsa',
  'Vishwamitra',
  'Vyasa',
  'Yaska',
];

/// Deduplicates strings case-insensitively while preserving order.
List<String> _dedupeSuggestions(Iterable<String> source) {
  final seen = <String>{};
  final result = <String>[];
  for (final raw in source) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) continue;
    final key = trimmed.toLowerCase();
    if (seen.add(key)) {
      result.add(trimmed);
    }
  }
  return result;
}

/// Text input with prefix-ranked autocomplete suggestions (like the web's
/// Kul / Surname & Gotra inputs) plus a button to open a full searchable list.
class SuggestionAutocompleteField extends StatefulWidget {
  const SuggestionAutocompleteField({
    super.key,
    required this.controller,
    required this.label,
    required this.suggestions,
    this.extraSuggestions = const [],
    this.hint,
    this.enabled = true,
  });

  final TextEditingController controller;
  final String label;
  final List<String> suggestions;
  final List<String> extraSuggestions;
  final String? hint;
  final bool enabled;

  @override
  State<SuggestionAutocompleteField> createState() =>
      _SuggestionAutocompleteFieldState();
}

class _SuggestionAutocompleteFieldState
    extends State<SuggestionAutocompleteField> {
  final _focusNode = FocusNode();
  late List<String> _allSuggestions = _mergeSuggestions();

  List<String> _mergeSuggestions() =>
      _dedupeSuggestions([...widget.suggestions, ...widget.extraSuggestions]);

  @override
  void didUpdateWidget(covariant SuggestionAutocompleteField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.suggestions != widget.suggestions ||
        oldWidget.extraSuggestions != widget.extraSuggestions) {
      _allSuggestions = _mergeSuggestions();
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  List<String> _rankMatches(String raw, {int? limit}) {
    final q = raw.trim().toLowerCase();
    if (q.isEmpty) {
      return limit == null
          ? _allSuggestions
          : _allSuggestions.take(limit).toList();
    }
    final exact = <String>[];
    final starts = <String>[];
    final contains = <String>[];
    for (final item in _allSuggestions) {
      final lower = item.toLowerCase();
      if (lower == q) {
        exact.add(item);
      } else if (lower.startsWith(q)) {
        starts.add(item);
      } else if (lower.contains(q)) {
        contains.add(item);
      }
    }
    final combined = [...exact, ...starts, ...contains];
    if (limit != null && combined.length > limit) {
      return combined.sublist(0, limit);
    }
    return combined;
  }

  Future<void> _openFullList() async {
    if (!widget.enabled) return;
    FocusScope.of(context).unfocus();
    final chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SuggestionPickerSheet(
        title: widget.label,
        currentValue: widget.controller.text,
        suggestions: _allSuggestions,
      ),
    );
    if (chosen != null && mounted) {
      widget.controller.value = TextEditingValue(
        text: chosen,
        selection: TextSelection.collapsed(offset: chosen.length),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => RawAutocomplete<String>(
        textEditingController: widget.controller,
        focusNode: _focusNode,
        optionsBuilder: (input) => widget.enabled
            ? _rankMatches(input.text, limit: 25)
            : const Iterable<String>.empty(),
        onSelected: (value) {
          widget.controller.value = TextEditingValue(
            text: value,
            selection: TextSelection.collapsed(offset: value.length),
          );
          _focusNode.unfocus();
        },
        fieldViewBuilder: (context, controller, focusNode, _) => TextField(
          controller: controller,
          focusNode: focusNode,
          enabled: widget.enabled,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            suffixIcon: IconButton(
              tooltip: widget.label,
              icon: const Icon(Icons.arrow_drop_down_rounded),
              onPressed: widget.enabled ? _openFullList : null,
            ),
          ),
        ),
        optionsViewBuilder: (context, onSelected, options) {
          final items = options.toList();
          if (items.isEmpty) return const SizedBox.shrink();
          final current = widget.controller.text.trim().toLowerCase();
          return Align(
            alignment: Alignment.topLeft,
            child: TextFieldTapRegion(
              child: Material(
                elevation: 4,
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                clipBehavior: Clip.antiAlias,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth,
                    maxHeight: 220,
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    shrinkWrap: true,
                    itemCount: items.length,
                    itemBuilder: (_, i) {
                      final option = items[i];
                      final selected =
                          current.isNotEmpty &&
                          option.toLowerCase() == current;
                      return Material(
                        color: selected
                            ? Brand.softGreen
                            : Colors.transparent,
                        child: InkWell(
                          onTap: () => onSelected(option),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    option,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: selected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: selected
                                          ? Brand.emeraldDeep
                                          : Brand.navy,
                                    ),
                                  ),
                                ),
                                if (selected)
                                  const Icon(
                                    Icons.check_rounded,
                                    size: 17,
                                    color: Brand.emerald,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SuggestionPickerSheet extends StatefulWidget {
  const _SuggestionPickerSheet({
    required this.title,
    required this.currentValue,
    required this.suggestions,
  });

  final String title;
  final String currentValue;
  final List<String> suggestions;

  @override
  State<_SuggestionPickerSheet> createState() => _SuggestionPickerSheetState();
}

class _SuggestionPickerSheetState extends State<_SuggestionPickerSheet> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<String> _filtered() {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) return widget.suggestions;
    final starts = <String>[];
    final contains = <String>[];
    for (final item in widget.suggestions) {
      final lower = item.toLowerCase();
      if (lower.startsWith(q)) {
        starts.add(item);
      } else if (lower.contains(q)) {
        contains.add(item);
      }
    }
    return [...starts, ...contains];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    final sheetHeight = (media.size.height * 0.72).clamp(300.0, 540.0);
    final items = _filtered();
    final trimmed = _search.text.trim();
    final hasExact =
        trimmed.isNotEmpty &&
        items.any((e) => e.toLowerCase() == trimmed.toLowerCase());

    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 640, maxHeight: sheetHeight),
          child: Container(
            decoration: const BoxDecoration(
              color: Brand.ivory,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x330B3B36),
                  blurRadius: 24,
                  offset: Offset(0, -6),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(top: 10, bottom: 6),
                      decoration: BoxDecoration(
                        color: Brand.slate300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 2, 8, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            style: const TextStyle(
                              fontFamily: Brand.headingFont,
                              fontFamilyFallback: Brand.fontFallbacks,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Brand.navy,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.close,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Brand.navy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                    child: TextField(
                      controller: _search,
                      onChanged: (_) => setState(() {}),
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: widget.title,
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Brand.tealDeep,
                          size: 20,
                        ),
                        suffixIcon: _search.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: l10n.clearSearch,
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () => setState(_search.clear),
                              ),
                        filled: true,
                        fillColor: Colors.white,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Brand.mintBorder),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Brand.mintBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Brand.emerald,
                            width: 1.6,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: Brand.mintBorder),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      children: [
                        for (final item in items)
                          Material(
                            color:
                                item.toLowerCase() ==
                                    widget.currentValue.trim().toLowerCase()
                                ? Brand.softGreen
                                : Colors.transparent,
                            child: InkWell(
                              onTap: () => Navigator.of(context).pop(item),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 13,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          color: Brand.navy,
                                        ),
                                      ),
                                    ),
                                    if (item.toLowerCase() ==
                                        widget.currentValue
                                            .trim()
                                            .toLowerCase())
                                      const Icon(
                                        Icons.check_rounded,
                                        size: 19,
                                        color: Brand.emerald,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        if (trimmed.isNotEmpty && !hasExact)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  Navigator.of(context).pop(trimmed),
                              icon: const Icon(Icons.check_rounded, size: 18),
                              label: Text(l10n.useLocationValue(trimmed)),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Brand.emeraldDeep,
                                backgroundColor: Brand.emeraldLight,
                                side: const BorderSide(color: Brand.mintBorder),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
