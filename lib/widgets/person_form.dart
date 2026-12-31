import 'package:flutter/material.dart';

import '../core/theme.dart';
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
      deathDate = person?.deathDate,
      isAlive = person?.isAlive ?? true,
      allowLegacyMissingDeathDate =
          person != null && !person.isAlive && person.deathDate == null;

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
  bool isAlive;

  /// Allows saving pre-existing deceased records that have no death date yet,
  /// without silently altering saved fields when opened.
  final bool allowLegacyMissingDeathDate;

  String? validateDeathDate(DateTime? d, AppLocalizations l10n) {
    if (isAlive) return null;
    if (d == null) {
      return allowLegacyMissingDeathDate ? null : l10n.deathDateRequiredError;
    }
    final today = DateUtils.dateOnly(DateTime.now());
    final day = DateUtils.dateOnly(d);
    if (day.isAfter(today)) {
      return l10n.futureDeathDateError;
    }
    if (dateOfBirth != null && day.isBefore(DateUtils.dateOnly(dateOfBirth!))) {
      return l10n.deathDateBeforeBirthError;
    }
    return null;
  }

  PersonInput get value => PersonInput(
    name: name.text,
    gender: gender,
    dateOfBirth: dateOfBirth,
    birthplace: birthplace.text,
    marriageDate: marriageDate,
    deathDate: isAlive ? null : deathDate,
    isAlive: isAlive,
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
        LifeStatusSelector(
          isAlive: c.isAlive,
          onChanged: (next) => setState(() => c.isAlive = next),
        ),
        DateField(
          label: l10n.dateOfBirth,
          value: c.dateOfBirth,
          onChanged: (v) => setState(() => c.dateOfBirth = v),
        ),
        if (!c.isAlive)
          DateField(
            label: c.allowLegacyMissingDeathDate
                ? l10n.deathDate
                : '${l10n.deathDate} *',
            value: c.deathDate,
            maxDate: DateUtils.dateOnly(DateTime.now()),
            onChanged: (v) => setState(() => c.deathDate = v),
            validator: (v) => c.validateDeathDate(v, l10n),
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
        _text(c.currentPlace, l10n.currentPlace),
        if (c.isAlive || c.contactNumber.text.trim().isNotEmpty)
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
          decoration: InputDecoration(
            labelText: c.isAlive
                ? l10n.currentAddress
                : l10n.lastKnownAddressLabel,
          ),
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

/// Accessible two-option selector for Alive / Deceased in Add & Edit Member forms.
class LifeStatusSelector extends StatelessWidget {
  const LifeStatusSelector({
    super.key,
    required this.isAlive,
    required this.onChanged,
  });

  final bool isAlive;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${l10n.lifeStatusLabel} *',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Brand.navy,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _LifeStatusOptionCard(
                label: l10n.aliveLabel,
                selected: isAlive,
                isAliveOption: true,
                onTap: () => onChanged(true),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _LifeStatusOptionCard(
                label: l10n.deceasedLabel,
                selected: !isAlive,
                isAliveOption: false,
                onTap: () => onChanged(false),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LifeStatusOptionCard extends StatelessWidget {
  const _LifeStatusOptionCard({
    required this.label,
    required this.selected,
    required this.isAliveOption,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool isAliveOption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor =
        isAliveOption ? Brand.emerald : const Color(0xFF475569);
    final fill = selected
        ? (isAliveOption ? Brand.softGreen : const Color(0xFFF1F5F9))
        : Colors.white;
    final border = selected ? activeColor : Brand.mintBorder;

    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: Material(
        color: fill,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: border, width: selected ? 1.8 : 1.1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    selected
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_off_rounded,
                    size: 18,
                    color: selected ? activeColor : Brand.slate500,
                  ),
                  const SizedBox(width: 6),
                  if (isAliveOption)
                    Icon(
                      Icons.monitor_heart_outlined,
                      size: 17,
                      color: selected ? Brand.emeraldDark : Brand.slate600,
                    )
                  else
                    MemorialRibbonIcon(
                      size: 16,
                      color: selected
                          ? const Color(0xFF334155)
                          : Brand.slate600,
                    ),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: selected
                            ? (isAliveOption
                                  ? Brand.emeraldDeep
                                  : const Color(0xFF1E293B))
                            : Brand.navy,
                      ),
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
