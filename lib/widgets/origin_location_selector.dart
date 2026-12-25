import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../repositories/tree_repository.dart';

typedef OriginLocation = ({
  String state,
  String region,
  String district,
  String taluka,
  String village,
});

const emptyOriginLocation = (
  state: '',
  region: '',
  district: '',
  taluka: '',
  village: '',
);

/// All 28 States and 8 Union Territories of India so State search works across
/// all of India even when the server catalogue currently covers a subset.
const List<String> kIndianStatesAndUTs = [
  'Andhra Pradesh',
  'Arunachal Pradesh',
  'Assam',
  'Bihar',
  'Chhattisgarh',
  'Goa',
  'Gujarat',
  'Haryana',
  'Himachal Pradesh',
  'Jharkhand',
  'Karnataka',
  'Kerala',
  'Madhya Pradesh',
  'Maharashtra',
  'Manipur',
  'Meghalaya',
  'Mizoram',
  'Nagaland',
  'Odisha',
  'Punjab',
  'Rajasthan',
  'Sikkim',
  'Tamil Nadu',
  'Telangana',
  'Tripura',
  'Uttar Pradesh',
  'Uttarakhand',
  'West Bengal',
  'Andaman and Nicobar Islands',
  'Chandigarh',
  'Dadra and Nagar Haveli and Daman and Diu',
  'Delhi',
  'Jammu and Kashmir',
  'Ladakh',
  'Lakshadweep',
  'Puducherry',
];

/// Five-level cascading Origin Location picker (`State`, `Region (Division)`,
/// `District`, `Taluka`, `Village`) backed by `/api/locations/suggest`, with an
/// "Outside India (enter manually)" toggle for manual entry.
///
/// Each level opens a dedicated searchable bottom-sheet list so scrolling is
/// smooth and never auto-closes on focus changes.
class OriginLocationSelector extends StatefulWidget {
  const OriginLocationSelector({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final OriginLocation value;
  final ValueChanged<OriginLocation> onChanged;
  final bool enabled;

  @override
  State<OriginLocationSelector> createState() => _OriginLocationSelectorState();
}

class _OriginLocationSelectorState extends State<OriginLocationSelector> {
  late bool _outsideIndia = _isOutsideIndiaValue(widget.value);

  static bool _isOutsideIndiaValue(OriginLocation v) {
    final state = v.state.trim();
    if (state.isEmpty) {
      return v.region.trim().isNotEmpty ||
          v.district.trim().isNotEmpty ||
          v.taluka.trim().isNotEmpty ||
          v.village.trim().isNotEmpty;
    }
    return !kIndianStatesAndUTs.any(
      (s) => s.toLowerCase() == state.toLowerCase(),
    );
  }

  late final _stateManual = TextEditingController(text: widget.value.state);
  late final _regionManual = TextEditingController(text: widget.value.region);
  late final _districtManual = TextEditingController(
    text: widget.value.district,
  );
  late final _talukaManual = TextEditingController(text: widget.value.taluka);
  late final _villageManual = TextEditingController(text: widget.value.village);

  @override
  void didUpdateWidget(covariant OriginLocationSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_outsideIndia && widget.value != oldWidget.value) {
      _syncManual(_stateManual, widget.value.state);
      _syncManual(_regionManual, widget.value.region);
      _syncManual(_districtManual, widget.value.district);
      _syncManual(_talukaManual, widget.value.taluka);
      _syncManual(_villageManual, widget.value.village);
    }
  }

  void _syncManual(TextEditingController c, String text) {
    if (c.text != text) c.text = text;
  }

  @override
  void dispose() {
    for (final c in [
      _stateManual,
      _regionManual,
      _districtManual,
      _talukaManual,
      _villageManual,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _toggleOutsideIndia(bool checked) {
    setState(() => _outsideIndia = checked);
    for (final c in [
      _stateManual,
      _regionManual,
      _districtManual,
      _talukaManual,
      _villageManual,
    ]) {
      c.clear();
    }
    widget.onChanged(emptyOriginLocation);
  }

  Future<void> _openPicker({
    required String label,
    required String level,
    required String currentValue,
    required String searchHint,
    String stateParam = '',
    String regionParam = '',
    String districtParam = '',
    String talukaParam = '',
    required ValueChanged<String> onSelect,
  }) async {
    FocusScope.of(context).unfocus();
    TreeRepository? repo;
    try {
      repo = context.read<TreeRepository?>();
    } on ProviderNotFoundException {
      repo = null;
    }

    final chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _LocationPickerSheet(
        label: label,
        level: level,
        currentValue: currentValue,
        searchHint: searchHint,
        repo: repo,
        stateParam: stateParam,
        regionParam: regionParam,
        districtParam: districtParam,
        talukaParam: talukaParam,
      ),
    );
    if (chosen != null && mounted) {
      onSelect(chosen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final v = widget.value;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAF8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Brand.mintBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text(
                l10n.originLocationLabel,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Brand.navy,
                ),
              ),
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: widget.enabled
                    ? () => _toggleOutsideIndia(!_outsideIndia)
                    : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox.square(
                        dimension: 20,
                        child: Checkbox(
                          value: _outsideIndia,
                          onChanged: widget.enabled
                              ? (checked) =>
                                    _toggleOutsideIndia(checked ?? false)
                              : null,
                          activeColor: Brand.emerald,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.outsideIndiaCheckbox,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: Brand.slate600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_outsideIndia) ...[
            _manualField(
              controller: _stateManual,
              label: l10n.countryStateLabel,
              hint: l10n.countryStateHint,
              onChanged: (text) => widget.onChanged((
                state: text,
                region: v.region,
                district: v.district,
                taluka: v.taluka,
                village: v.village,
              )),
            ),
            const SizedBox(height: 10),
            _manualField(
              controller: _regionManual,
              label: l10n.regionCountyLabel,
              hint: l10n.regionCountyHint,
              onChanged: (text) => widget.onChanged((
                state: v.state,
                region: text,
                district: v.district,
                taluka: v.taluka,
                village: v.village,
              )),
            ),
            const SizedBox(height: 10),
            _manualField(
              controller: _districtManual,
              label: l10n.districtCityLabel,
              hint: l10n.districtCityHint,
              onChanged: (text) => widget.onChanged((
                state: v.state,
                region: v.region,
                district: text,
                taluka: v.taluka,
                village: v.village,
              )),
            ),
            const SizedBox(height: 10),
            _manualField(
              controller: _talukaManual,
              label: l10n.talukaBoroughLabel,
              hint: l10n.talukaBoroughHint,
              onChanged: (text) => widget.onChanged((
                state: v.state,
                region: v.region,
                district: v.district,
                taluka: text,
                village: v.village,
              )),
            ),
            const SizedBox(height: 10),
            _manualField(
              controller: _villageManual,
              label: l10n.townVillageLabel,
              hint: l10n.townVillageHint,
              onChanged: (text) => widget.onChanged((
                state: v.state,
                region: v.region,
                district: v.district,
                taluka: v.taluka,
                village: text,
              )),
            ),
          ] else ...[
            _PickerTriggerField(
              label: l10n.stateLabel,
              value: v.state,
              hint: l10n.searchStateHint,
              enabled: widget.enabled,
              onTap: () => _openPicker(
                label: l10n.stateLabel,
                level: 'state',
                currentValue: v.state,
                searchHint: l10n.searchStateHint,
                onSelect: (selected) => widget.onChanged((
                  state: selected,
                  region: '',
                  district: '',
                  taluka: '',
                  village: '',
                )),
              ),
              onClear: () => widget.onChanged(emptyOriginLocation),
            ),
            if (v.state.trim().toLowerCase() == 'maharashtra') ...[
              const SizedBox(height: 10),
              _PickerTriggerField(
                label: l10n.regionDivisionLabel,
                value: v.region,
                hint: l10n.searchRegionHint,
                enabled: widget.enabled,
                onTap: () => _openPicker(
                  label: l10n.regionDivisionLabel,
                  level: 'region',
                  currentValue: v.region,
                  searchHint: l10n.searchRegionHint,
                  stateParam: v.state,
                  onSelect: (selected) => widget.onChanged((
                    state: v.state,
                    region: selected,
                    district: '',
                    taluka: '',
                    village: '',
                  )),
                ),
                onClear: () => widget.onChanged((
                  state: v.state,
                  region: '',
                  district: '',
                  taluka: '',
                  village: '',
                )),
              ),
              const SizedBox(height: 10),
              _PickerTriggerField(
                label: l10n.district,
                value: v.district,
                hint: l10n.searchDistrictHint,
                enabled: widget.enabled && v.region.trim().isNotEmpty,
                onTap: () => _openPicker(
                  label: l10n.district,
                  level: 'district',
                  currentValue: v.district,
                  searchHint: l10n.searchDistrictHint,
                  stateParam: v.state,
                  regionParam: v.region,
                  onSelect: (selected) => widget.onChanged((
                    state: v.state,
                    region: v.region,
                    district: selected,
                    taluka: '',
                    village: '',
                  )),
                ),
                onClear: () => widget.onChanged((
                  state: v.state,
                  region: v.region,
                  district: '',
                  taluka: '',
                  village: '',
                )),
              ),
              const SizedBox(height: 10),
              _PickerTriggerField(
                label: l10n.taluka,
                value: v.taluka,
                hint: l10n.searchTalukaHint,
                enabled: widget.enabled && v.district.trim().isNotEmpty,
                onTap: () => _openPicker(
                  label: l10n.taluka,
                  level: 'taluka',
                  currentValue: v.taluka,
                  searchHint: l10n.searchTalukaHint,
                  stateParam: v.state,
                  regionParam: v.region,
                  districtParam: v.district,
                  onSelect: (selected) => widget.onChanged((
                    state: v.state,
                    region: v.region,
                    district: v.district,
                    taluka: selected,
                    village: '',
                  )),
                ),
                onClear: () => widget.onChanged((
                  state: v.state,
                  region: v.region,
                  district: v.district,
                  taluka: '',
                  village: '',
                )),
              ),
              const SizedBox(height: 10),
              _PickerTriggerField(
                label: l10n.villageLabel,
                value: v.village,
                hint: l10n.searchVillageHint,
                enabled: widget.enabled && v.taluka.trim().isNotEmpty,
                onTap: () => _openPicker(
                  label: l10n.villageLabel,
                  level: 'village',
                  currentValue: v.village,
                  searchHint: l10n.searchVillageHint,
                  stateParam: v.state,
                  regionParam: v.region,
                  districtParam: v.district,
                  talukaParam: v.taluka,
                  onSelect: (selected) => widget.onChanged((
                    state: v.state,
                    region: v.region,
                    district: v.district,
                    taluka: v.taluka,
                    village: selected,
                  )),
                ),
                onClear: () => widget.onChanged((
                  state: v.state,
                  region: v.region,
                  district: v.district,
                  taluka: v.taluka,
                  village: '',
                )),
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _manualField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required ValueChanged<String> onChanged,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Brand.slate600,
        ),
      ),
      const SizedBox(height: 4),
      TextField(
        controller: controller,
        enabled: widget.enabled,
        textCapitalization: TextCapitalization.words,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Brand.muted, fontSize: 13.5),
          filled: true,
          fillColor: Colors.white,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 11,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Brand.mintBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Brand.mintBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Brand.emerald, width: 1.6),
          ),
        ),
      ),
    ],
  );
}

class _PickerTriggerField extends StatelessWidget {
  const _PickerTriggerField({
    required this.label,
    required this.value,
    required this.hint,
    required this.enabled,
    required this.onTap,
    required this.onClear,
  });

  final String label;
  final String value;
  final String hint;
  final bool enabled;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasValue = value.trim().isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Brand.slate600,
          ),
        ),
        const SizedBox(height: 4),
        Material(
          color: enabled ? Colors.white : const Color(0xFFEDF2EF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: enabled ? Brand.mintBorder : const Color(0xFFE2E8F0),
            ),
          ),
          child: InkWell(
            onTap: enabled ? onTap : null,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hasValue
                          ? value
                          : (enabled ? hint : l10n.selectParentFirst),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: hasValue
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: hasValue
                            ? Brand.navy
                            : (enabled ? Brand.muted : Brand.slate500),
                      ),
                    ),
                  ),
                  if (enabled && hasValue)
                    GestureDetector(
                      onTap: onClear,
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Icon(
                          Icons.close_rounded,
                          size: 17,
                          color: Brand.slate500,
                        ),
                      ),
                    )
                  else
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: enabled ? Brand.tealDeep : Brand.slate300,
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LocationPickerSheet extends StatefulWidget {
  const _LocationPickerSheet({
    required this.label,
    required this.level,
    required this.currentValue,
    required this.searchHint,
    required this.repo,
    this.stateParam = '',
    this.regionParam = '',
    this.districtParam = '',
    this.talukaParam = '',
  });

  final String label;
  final String level;
  final String currentValue;
  final String searchHint;
  final TreeRepository? repo;
  final String stateParam;
  final String regionParam;
  final String districtParam;
  final String talukaParam;

  @override
  State<_LocationPickerSheet> createState() => _LocationPickerSheetState();
}

/// Case-insensitive deduplication while preserving order.
List<String> _dedupeCaseInsensitive(Iterable<String> source) {
  final seen = <String>{};
  final result = <String>[];
  for (final raw in source) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) continue;
    if (seen.add(trimmed.toLowerCase())) {
      result.add(trimmed);
    }
  }
  return result;
}

/// Editable Native Village field with cached, fast searchable dropdown picker
/// (reusing `_LocationPickerSheet`, retry on error, and custom entry fallback).
class NativeVillageField extends StatelessWidget {
  const NativeVillageField({
    super.key,
    required this.controller,
    this.treeDetails,
    this.label,
    this.hint,
    this.enabled = true,
  });

  final TextEditingController controller;
  final TreeDetails? treeDetails;
  final String? label;
  final String? hint;
  final bool enabled;

  Future<void> _openPicker(BuildContext context) async {
    if (!enabled) return;
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    TreeRepository? repo;
    try {
      repo = context.read<TreeRepository?>();
    } on ProviderNotFoundException {
      repo = null;
    }

    final chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _LocationPickerSheet(
        label: label ?? l10n.nativeVillage,
        level: 'village',
        currentValue: controller.text,
        searchHint: hint ?? l10n.searchVillageHint,
        repo: repo,
        stateParam: treeDetails?.state ?? '',
        regionParam: treeDetails?.region ?? '',
        districtParam: treeDetails?.district ?? '',
        talukaParam: treeDetails?.taluka ?? '',
      ),
    );
    if (chosen != null && context.mounted) {
      controller.value = TextEditingValue(
        text: chosen,
        selection: TextSelection.collapsed(offset: chosen.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final resolvedLabel = label ?? l10n.nativeVillage;
    return TextFormField(
      controller: controller,
      enabled: enabled,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        labelText: resolvedLabel,
        hintText: hint,
        suffixIcon: IconButton(
          tooltip: resolvedLabel,
          icon: const Icon(Icons.arrow_drop_down_rounded),
          onPressed: enabled ? () => _openPicker(context) : null,
        ),
      ),
    );
  }
}

class _LocationPickerSheetState extends State<_LocationPickerSheet> {
  final _search = TextEditingController();
  Timer? _debounce;
  bool _loading = false;
  int _requestId = 0;
  String? _error;
  List<String> _baseSuggestions = const [];
  List<String> _remoteSuggestions = const [];
  List<String> _similar = const [];

  @override
  void initState() {
    super.initState();
    final repo = widget.repo;
    final cached = repo?.cachedLocationSuggestions(
      level: widget.level,
      query: '',
      state: widget.stateParam,
      region: widget.regionParam,
      district: widget.districtParam,
      taluka: widget.talukaParam,
    );
    if (cached != null) {
      _baseSuggestions = cached.suggestions;
      _remoteSuggestions = cached.suggestions;
      _similar = cached.similar;
    } else if (widget.level == 'state') {
      _baseSuggestions = kIndianStatesAndUTs;
    }
    if (cached == null && repo != null) {
      _loading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadRemote(query: '', isInitial: true);
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onQueryChanged(String text) {
    setState(() => _error = null);
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 220),
      () => _loadRemote(query: text.trim(), isInitial: false),
    );
  }

  Future<void> _loadRemote({
    required String query,
    required bool isInitial,
    bool forceRefresh = false,
  }) async {
    final repo = widget.repo;
    if (repo == null) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = null;
          _remoteSuggestions = const [];
          _similar = const [];
        });
      }
      return;
    }

    final cached = forceRefresh
        ? null
        : repo.cachedLocationSuggestions(
            level: widget.level,
            query: query,
            state: widget.stateParam,
            region: widget.regionParam,
            district: widget.districtParam,
            taluka: widget.talukaParam,
          );
    if (cached != null) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = null;
        if (isInitial || query.isEmpty) {
          _baseSuggestions = cached.suggestions;
        }
        _remoteSuggestions = cached.suggestions;
        _similar = cached.similar;
      });
      return;
    }

    final id = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await repo.suggestLocations(
        level: widget.level,
        query: query,
        state: widget.stateParam,
        region: widget.regionParam,
        district: widget.districtParam,
        taluka: widget.talukaParam,
        forceRefresh: forceRefresh,
      );
      if (!mounted || id != _requestId) return;
      setState(() {
        _loading = false;
        _error = null;
        if (isInitial || query.isEmpty) {
          _baseSuggestions = res.suggestions;
        }
        _remoteSuggestions = res.suggestions;
        _similar = res.similar;
      });
    } on ApiException catch (e) {
      if (!mounted || id != _requestId) return;
      setState(() {
        _loading = false;
        _error = e.message;
        if (query.isEmpty && _baseSuggestions.isEmpty) {
          _remoteSuggestions = const [];
        }
        _similar = const [];
      });
    }
  }

  List<String> _filteredOptions() {
    final q = _search.text.trim().toLowerCase();
    final merged = _dedupeCaseInsensitive([
      ..._remoteSuggestions,
      ..._baseSuggestions,
      if (widget.level == 'state') ...kIndianStatesAndUTs,
    ]);

    if (q.isEmpty) {
      return merged;
    }
    final startsWith = <String>[];
    final contains = <String>[];
    for (final item in merged) {
      final lower = item.toLowerCase();
      if (lower.startsWith(q)) {
        startsWith.add(item);
      } else if (lower.contains(q)) {
        contains.add(item);
      }
    }
    return [...startsWith, ...contains];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    final sheetHeight = (media.size.height * 0.72).clamp(320.0, 560.0);
    final options = _filteredOptions();
    final trimmed = _search.text.trim();
    final hasExactMatch =
        trimmed.isNotEmpty &&
        options.any((o) => o.toLowerCase() == trimmed.toLowerCase());
    final showCustomUse =
        trimmed.isNotEmpty && !hasExactMatch && widget.level != 'state';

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
                            widget.label,
                            style: const TextStyle(
                              fontFamily: Brand.headingFont,
                              fontFamilyFallback: Brand.fontFallbacks,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Brand.navy,
                            ),
                          ),
                        ),
                        if (widget.repo != null)
                          IconButton(
                            tooltip: l10n.refresh,
                            onPressed: _loading
                                ? null
                                : () => _loadRemote(
                                    query: _search.text.trim(),
                                    isInitial: _search.text.trim().isEmpty,
                                    forceRefresh: true,
                                  ),
                            icon: const Icon(
                              Icons.refresh_rounded,
                              color: Brand.tealDeep,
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
                      autofocus: false,
                      onChanged: _onQueryChanged,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: widget.searchHint,
                        hintStyle: const TextStyle(
                          color: Brand.muted,
                          fontSize: 14,
                        ),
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
                                onPressed: () {
                                  _search.clear();
                                  _onQueryChanged('');
                                },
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
                  if (_loading)
                    const LinearProgressIndicator(
                      minHeight: 2,
                      color: Brand.emerald,
                      backgroundColor: Brand.emeraldLight,
                    ),
                  if (_error != null && options.isNotEmpty)
                    Container(
                      color: const Color(0xFFFEF2F2),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            size: 16,
                            color: Color(0xFFB91C1C),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _error!,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFFB91C1C),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => _loadRemote(
                              query: _search.text.trim(),
                              isInitial: _search.text.trim().isEmpty,
                              forceRefresh: true,
                            ),
                            child: Text(l10n.retry),
                          ),
                        ],
                      ),
                    ),
                  Expanded(
                    child: _loading && options.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const CircularProgressIndicator(
                                  color: Brand.emerald,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  l10n.searchingLocations,
                                  style: const TextStyle(color: Brand.muted),
                                ),
                              ],
                            ),
                          )
                        : (options.isEmpty && _similar.isEmpty && !showCustomUse)
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _error ?? l10n.noResultsFound,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Brand.muted,
                                    ),
                                  ),
                                  if (_error != null) ...[
                                    const SizedBox(height: 10),
                                    OutlinedButton.icon(
                                      onPressed: () => _loadRemote(
                                        query: _search.text.trim(),
                                        isInitial: _search.text.trim().isEmpty,
                                        forceRefresh: true,
                                      ),
                                      icon: const Icon(
                                        Icons.refresh_rounded,
                                        size: 18,
                                      ),
                                      label: Text(l10n.retry),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            children: [
                              for (final item in options)
                                _OptionTile(
                                  label: item,
                                  selected:
                                      item.toLowerCase() ==
                                      widget.currentValue.toLowerCase(),
                                  onTap: () => Navigator.of(context).pop(item),
                                ),
                              if (_similar.isNotEmpty) ...[
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    12,
                                    16,
                                    4,
                                  ),
                                  child: Text(
                                    l10n.similarNamesLabel.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Brand.amberDark,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                ),
                                for (final s in _similar)
                                  _OptionTile(
                                    label: s,
                                    selected:
                                        s.toLowerCase() ==
                                        widget.currentValue.toLowerCase(),
                                    onTap: () => Navigator.of(context).pop(s),
                                  ),
                              ],
                              if (showCustomUse)
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    8,
                                    16,
                                    12,
                                  ),
                                  child: OutlinedButton.icon(
                                    onPressed: () =>
                                        Navigator.of(context).pop(trimmed),
                                    icon: const Icon(
                                      Icons.check_rounded,
                                      size: 18,
                                    ),
                                    label: Text(l10n.useLocationValue(trimmed)),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Brand.emeraldDeep,
                                      backgroundColor: Brand.emeraldLight,
                                      side: const BorderSide(
                                        color: Brand.mintBorder,
                                      ),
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

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.softGreen : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? Brand.emeraldDeep : Brand.navy,
                  ),
                ),
              ),
              if (selected)
                const Icon(
                  Icons.check_rounded,
                  size: 19,
                  color: Brand.emerald,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
