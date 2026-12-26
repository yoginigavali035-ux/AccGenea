import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/family_tree.dart';
import '../models/person.dart';
import 'common.dart';
import 'kul_gotra_field.dart';
import 'origin_location_selector.dart';

/// Editable state behind [PersonFormFields].
class PersonFormController {
  PersonFormController([Person? person])
    : name = TextEditingController(text: person?.name),
      birthplace = TextEditingController(text: person?.birthplace),
      currentPlace = TextEditingController(text: person?.currentPlace),
      contactNumber = TextEditingController(text: person?.contactNumber),
      email = TextEditingController(text: person?.email),
      currentAddress = TextEditingController(text: person?.currentAddress),
      nativeVillage = TextEditingController(text: person?.nativeVillage),
      kul = TextEditingController(text: person?.kul),
      gotra = TextEditingController(text: person?.gotra),
      maidenName = TextEditingController(text: person?.maidenName),
      parentsVillage = TextEditingController(text: person?.parentsVillage),
      notes = TextEditingController(text: person?.notes),
      gender = person?.gender ?? Gender.unspecified,
      dateOfBirth = person?.dateOfBirth,
      marriageDate = person?.marriageDate,
      deathDate = person?.deathDate;

  final TextEditingController name;
  final TextEditingController birthplace;
  final TextEditingController currentPlace;
  final TextEditingController contactNumber;
  final TextEditingController email;
  final TextEditingController currentAddress;
  final TextEditingController nativeVillage;
  final TextEditingController kul;
  final TextEditingController gotra;
  final TextEditingController maidenName;
  final TextEditingController parentsVillage;
  final TextEditingController notes;
  Gender gender;
  DateTime? dateOfBirth;
  DateTime? marriageDate;
  DateTime? deathDate;

  PersonInput get value => PersonInput(
    name: name.text,
    gender: gender,
    dateOfBirth: dateOfBirth,
    birthplace: birthplace.text,
    marriageDate: marriageDate,
    deathDate: deathDate,
    currentPlace: currentPlace.text,
    contactNumber: contactNumber.text,
    email: email.text,
    currentAddress: currentAddress.text,
    nativeVillage: nativeVillage.text,
    kul: kul.text,
    gotra: gotra.text,
    notes: notes.text,
    maidenName: maidenName.text,
    parentsVillage: parentsVillage.text,
  );

  void dispose() {
    for (final c in [
      name,
      birthplace,
      currentPlace,
      contactNumber,
      email,
      currentAddress,
      nativeVillage,
      kul,
      gotra,
      maidenName,
      parentsVillage,
      notes,
    ]) {
      c.dispose();
    }
  }
}

String? requiredName(String? value, [AppLocalizations? l10n]) =>
    value == null || value.trim().isEmpty
    ? (l10n?.nameRequiredError ?? 'Name is required.')
    : null;

/// Validates an optional phone / contact number (7 to 15 digits, allowing
/// spaces, `+`, `-`, and parentheses).
String? validateContactNumber(String? value, [AppLocalizations? l10n]) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) return null;
  if (!RegExp(r'^[+\d\s()-]+$').hasMatch(trimmed)) {
    return l10n?.invalidContactNumberError ??
        'Enter a valid contact number (7–15 digits).';
  }
  final digits = trimmed.replaceAll(RegExp(r'\D'), '');
  if (digits.length < 7 || digits.length > 15) {
    return l10n?.invalidContactNumberError ??
        'Enter a valid contact number (7–15 digits).';
  }
  return null;
}

/// All person fields. Must be placed inside a [Form].
class PersonFormFields extends StatefulWidget {
  const PersonFormFields({
    super.key,
    required this.controller,
    this.treeDetails,
  });

  final PersonFormController controller;
  final TreeDetails? treeDetails;

  @override
  State<PersonFormFields> createState() => _PersonFormFieldsState();
}

class _PersonFormFieldsState extends State<PersonFormFields> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = widget.controller;
    final treeDetails = widget.treeDetails;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        TextFormField(
          controller: c.name,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: l10n.fullNameRequired),
          validator: (v) => requiredName(v, l10n),
        ),
        GenderField(value: c.gender, onChanged: (v) => c.gender = v),
        DateField(
          label: l10n.dateOfBirth,
          value: c.dateOfBirth,
          onChanged: (v) => setState(() => c.dateOfBirth = v),
        ),
        _text(c.birthplace, l10n.birthplace),
        NativeVillageField(
          controller: c.nativeVillage,
          treeDetails: treeDetails,
          label: l10n.nativeVillage,
        ),
        SuggestionAutocompleteField(
          controller: c.kul,
          label: l10n.kulSurname,
          suggestions: kKulSuggestions,
          extraSuggestions: [
            if (treeDetails != null && treeDetails.kul.trim().isNotEmpty)
              treeDetails.kul.trim(),
          ],
        ),
        SuggestionAutocompleteField(
          controller: c.gotra,
          label: l10n.gotra,
          suggestions: kGotraSuggestions,
          extraSuggestions: [
            if (treeDetails != null && treeDetails.gotra.trim().isNotEmpty)
              treeDetails.gotra.trim(),
          ],
        ),
        DateField(
          label: l10n.marriageDate,
          value: c.marriageDate,
          onChanged: (v) => setState(() => c.marriageDate = v),
        ),
        DateField(
          label: l10n.deathDate,
          value: c.deathDate,
          onChanged: (v) => setState(() => c.deathDate = v),
        ),
        _text(c.currentPlace, l10n.currentPlace),
        TextFormField(
          controller: c.contactNumber,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(labelText: l10n.contactNumber),
          validator: (v) => validateContactNumber(v, l10n),
        ),
        TextFormField(
          controller: c.email,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(labelText: l10n.emailLabel),
        ),
        TextFormField(
          controller: c.currentAddress,
          minLines: 2,
          maxLines: 4,
          keyboardType: TextInputType.streetAddress,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: l10n.currentAddress),
        ),
        _text(c.maidenName, l10n.maidenName),
        _text(c.parentsVillage, l10n.parentsVillage),
        TextFormField(
          controller: c.notes,
          minLines: 2,
          maxLines: 5,
          decoration: InputDecoration(labelText: l10n.notes),
        ),
      ],
    );
  }

  Widget _text(TextEditingController controller, String label) => TextFormField(
    controller: controller,
    textCapitalization: TextCapitalization.words,
    decoration: InputDecoration(labelText: label),
  );
}

class GenderField extends StatelessWidget {
  const GenderField({super.key, required this.value, required this.onChanged});

  final Gender value;
  final ValueChanged<Gender> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DropdownButtonFormField<Gender>(
      isExpanded: true,
      initialValue: value,
      decoration: InputDecoration(labelText: l10n.genderHeading),
      items: [
        for (final g in Gender.values)
          DropdownMenuItem(value: g, child: Text(genderLabel(g, l10n))),
      ],
      onChanged: (v) => onChanged(v ?? Gender.unspecified),
    );
  }
}
