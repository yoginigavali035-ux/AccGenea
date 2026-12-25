import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_languages.dart';
import '../core/theme.dart';
import '../core/transliteration.dart';
import '../l10n/app_localizations.dart';
import '../models/auth_user.dart';
import '../models/person.dart';
import '../state/auth_controller.dart';
import '../state/name_localization_controller.dart';
import '../state/tree_controller.dart';
import '../widgets/common.dart';
import '../widgets/person_form.dart';
import '../widgets/photo_picker_sheet.dart';

class EditPersonScreen extends StatefulWidget {
  const EditPersonScreen({super.key, required this.person});

  final Person person;

  @override
  State<EditPersonScreen> createState() => _EditPersonScreenState();
}

class _EditPersonScreenState extends State<EditPersonScreen> {
  final _form = GlobalKey<FormState>();
  late final _fields = PersonFormController(widget.person);
  final _localizedName = TextEditingController();
  String _langCode = 'en';
  bool _localizedInit = false;
  bool _hadCustomOverride = false;
  bool _userEditedLocalized = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fields.name.addListener(_onOriginalNameChanged);
  }

  void _onOriginalNameChanged() {
    if (_langCode == 'en' || _hadCustomOverride || _userEditedLocalized) return;
    final auto = transliteratePersonName(_fields.name.text, _langCode);
    if (_localizedName.text != auto) {
      _localizedName.text = auto;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_localizedInit) {
      if (widget.person.isSelf) {
        final details = context.read<TreeController>().tree?.details;
        AuthUser? authUser;
        try {
          authUser = context.read<AuthController?>()?.user;
        } on ProviderNotFoundException {
          authUser = null;
        }
        if (!widget.person.hasNativeVillage &&
            _fields.nativeVillage.text.isEmpty) {
          final fallbackVillage = details?.nativeVillage ?? '';
          _fields.nativeVillage.text = fallbackVillage.isNotEmpty
              ? fallbackVillage
              : (authUser?.nativeVillage ?? '');
        }
        if (!widget.person.hasKul && _fields.kul.text.isEmpty) {
          _fields.kul.text = details?.kul ?? '';
        }
        if (!widget.person.hasGotra && _fields.gotra.text.isEmpty) {
          _fields.gotra.text = details?.gotra ?? '';
        }
        if (!widget.person.hasContactNumber &&
            _fields.contactNumber.text.isEmpty) {
          _fields.contactNumber.text = authUser?.contactNumber ?? '';
        }
        if (!widget.person.hasCurrentAddress &&
            _fields.currentAddress.text.isEmpty) {
          _fields.currentAddress.text = authUser?.currentAddress ?? '';
        }
      }
      _langCode = Localizations.localeOf(context).languageCode;
      if (_langCode != 'en') {
        final names = context.read<NameLocalizationController?>();
        _hadCustomOverride =
            names?.hasCustomOverride(widget.person.id, _langCode) ?? false;
        _localizedName.text =
            names?.displayName(widget.person, _langCode) ??
            transliteratePersonName(widget.person.displayName, _langCode);
      }
      _localizedInit = true;
    }
  }

  @override
  void dispose() {
    _fields.name.removeListener(_onOriginalNameChanged);
    _fields.dispose();
    _localizedName.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final names = context.read<NameLocalizationController?>();
    try {
      final input = _fields.value;
      final updated = await context.read<TreeController>().updatePerson(
        widget.person.id,
        input,
      );
      if (_langCode != 'en' && names != null && (_userEditedLocalized || _hadCustomOverride)) {
        final edited = _localizedName.text.trim();
        final auto = transliteratePersonName(_fields.name.text, _langCode);
        if (edited.isEmpty || edited == auto) {
          await names.clearCustomName(widget.person.id, _langCode);
        } else {
          await names.setCustomName(widget.person.id, _langCode, edited);
        }
      }
      final droppedContact =
          input.contactNumber.trim().isNotEmpty &&
          !updated.hasContactNumber &&
          updated.contactNumber.trim().isEmpty;
      final droppedAddress =
          input.currentAddress.trim().isNotEmpty &&
          !updated.hasCurrentAddress &&
          updated.currentAddress.trim().isEmpty;
      if ((droppedContact || droppedAddress) && mounted) {
        setState(() {
          _busy = false;
          _error =
              'Other changes were saved, but the connected server omitted '
              'Contact Number / Current Address. Please deploy the updated '
              'backend server to persist contact details.';
        });
        return;
      }
      messenger.showSnackBar(SnackBar(content: Text(l10n.changesSaved)));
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
    final lang = appLanguageForLocale(Localizations.localeOf(context));
    final tree = context.watch<TreeController>();
    final latestPerson = tree.person(widget.person.id) ?? widget.person;
    final displayTitleName = localizedPersonName(context, latestPerson);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.editPersonTitle(displayTitleName))),
      body: Form(
        key: _form,
        child: SingleChildScrollView(
          padding: pagePadding(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionCard(
                borderColor: Brand.mintBorder,
                children: [
                  Row(
                    children: [
                      PersonAvatar(
                        latestPerson,
                        radius: 30,
                        borderColor: Brand.gold,
                        borderWidth: 2,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            OutlinedButton.icon(
                              onPressed: _busy
                                  ? null
                                  : () => showManageMemberPhotoSheet(
                                      context,
                                      latestPerson,
                                    ),
                              icon: const Icon(
                                Icons.photo_camera_outlined,
                                size: 18,
                              ),
                              label: Text(
                                latestPerson.hasPhoto
                                    ? l10n.changePhoto
                                    : l10n.uploadPhoto,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              PersonFormFields(
                controller: _fields,
                treeDetails: tree.tree?.details,
              ),
              if (lang.code != 'en') ...[
                const SizedBox(height: 16),
                SectionCard(
                  title: l10n.editLocalizedSpelling(lang.nativeName),
                  borderColor: Brand.mintBorder,
                  children: [
                    TextField(
                      controller: _localizedName,
                      onChanged: (_) => _userEditedLocalized = true,
                      decoration: InputDecoration(
                        labelText: l10n.localizedSpellingLabel(lang.nativeName),
                        helperText: l10n.localizedSpellingHelper,
                        helperMaxLines: 2,
                        suffixIcon: TextButton(
                          onPressed: () {
                            _hadCustomOverride = false;
                            _userEditedLocalized = false;
                            _localizedName.text = transliteratePersonName(
                              _fields.name.text,
                              lang.code,
                            );
                          },
                          child: Text(l10n.resetToAuto),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              ErrorBanner(_error),
              BusyButton(
                label: l10n.saveChanges,
                busy: _busy,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
