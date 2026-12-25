import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../state/tree_controller.dart';
import '../widgets/common.dart';
import '../widgets/kul_gotra_field.dart';
import '../widgets/origin_location_selector.dart';

class EditTreeScreen extends StatefulWidget {
  const EditTreeScreen({super.key, required this.details});

  final TreeDetails details;

  @override
  State<EditTreeScreen> createState() => _EditTreeScreenState();
}

class _EditTreeScreenState extends State<EditTreeScreen> {
  late final _name = TextEditingController(text: widget.details.name);
  late final _kul = TextEditingController(text: widget.details.kul);
  late final _gotra = TextEditingController(text: widget.details.gotra);
  late OriginLocation _location = (
    state: widget.details.state,
    region: widget.details.region,
    district: widget.details.district,
    taluka: widget.details.taluka,
    village: widget.details.nativeVillage,
  );
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _kul.dispose();
    _gotra.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    try {
      await context.read<TreeController>().updateDetails(
        TreeDetailsInput(
          name: _name.text,
          kul: _kul.text,
          gotra: _gotra.text,
          state: _location.state,
          region: _location.region,
          district: _location.district,
          taluka: _location.taluka,
          nativeVillage: _location.village,
        ),
      );
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.familyDetailsSaved)),
      );
      if (mounted) navigator.pop();
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.familyDetailsTitle)),
      body: SingleChildScrollView(
        padding: pagePadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l10n.vanshavaliTitleField),
            ),
            SuggestionAutocompleteField(
              controller: _kul,
              label: l10n.kulSurname,
              suggestions: kKulSuggestions,
            ),
            SuggestionAutocompleteField(
              controller: _gotra,
              label: l10n.gotra,
              suggestions: kGotraSuggestions,
            ),
            OriginLocationSelector(
              value: _location,
              enabled: !_busy,
              onChanged: (v) => setState(() => _location = v),
            ),
            ErrorBanner(_error),
            BusyButton(
              label: l10n.saveDetails,
              busy: _busy,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
