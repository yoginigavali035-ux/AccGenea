import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../repositories/tree_repository.dart';
import 'common.dart';

typedef FamilyLocation = ({String district, String taluka, String village});

const emptyLocation = (district: '', taluka: '', village: '');

/// District and taluka from the backend catalogue, and a village that can be
/// picked from the catalogue or typed.
class LocationSelector extends StatefulWidget {
  const LocationSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final FamilyLocation value;
  final ValueChanged<FamilyLocation> onChanged;

  @override
  State<LocationSelector> createState() => _LocationSelectorState();
}

class _LocationSelectorState extends State<LocationSelector> {
  LocationMap _locations = const {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_error != null) setState(() => _error = null);
    try {
      final locations = await context.read<TreeRepository>().locations();
      if (mounted) setState(() => _locations = locations);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (:district, :taluka, :village) = widget.value;
    final talukas = _locations[district] ?? const {};
    final villages = talukas[taluka] ?? const <String>[];
    return Column(
      children: [
        ErrorBanner(_error, onRetry: _load),
        _dropdown(context, l10n.district, district, _locations.keys, (value) {
          widget.onChanged((district: value, taluka: '', village: ''));
        }),
        const SizedBox(height: 12),
        _dropdown(context, l10n.taluka, taluka, talukas.keys, (value) {
          widget.onChanged((district: district, taluka: value, village: ''));
        }),
        const SizedBox(height: 12),
        Autocomplete<String>(
          key: ValueKey('$district/$taluka'),
          initialValue: TextEditingValue(text: village),
          optionsBuilder: (input) {
            final query = input.text.trim().toLowerCase();
            // Nothing to suggest once the name is complete; the list would only
            // cover the fields below.
            return villages.where((v) {
              final village = v.toLowerCase();
              return village != query && village.contains(query);
            });
          },
          onSelected: _setVillage,
          fieldViewBuilder: (_, controller, focusNode, _) => TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: _setVillage,
            decoration: InputDecoration(
              labelText: l10n.nativeVillage,
              helperText: l10n.nativeVillageHelper,
            ),
          ),
        ),
      ],
    );
  }

  void _setVillage(String village) => widget.onChanged((
    district: widget.value.district,
    taluka: widget.value.taluka,
    village: village,
  ));

  Widget _dropdown(
    BuildContext context,
    String label,
    String value,
    Iterable<String> options,
    ValueChanged<String> onChanged,
  ) {
    final l10n = AppLocalizations.of(context);
    // Keep a stored value selectable even if it is not in the catalogue.
    final items = {'', ...options, value};
    return DropdownButtonFormField<String>(
      key: ValueKey('$label/$value/${items.length}'),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final item in items)
          DropdownMenuItem(
            value: item,
            child: Text(item.isEmpty ? l10n.notSelected : item),
          ),
      ],
      onChanged: items.length < 2 ? null : (v) => onChanged(v ?? ''),
    );
  }
}
