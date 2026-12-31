import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/json.dart';
import '../core/photo_cache.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/matches.dart';
import '../models/person.dart';
import '../repositories/people_repository.dart';
import '../state/tree_controller.dart';
import 'common.dart';
import 'kul_gotra_field.dart';
import 'origin_location_selector.dart';
import 'person_form.dart';
import 'photo_picker_sheet.dart';

/// Opens the animated Add Relative modal bottom sheet with blurred backdrop,
/// slide-up entrance, and full backend integration.
Future<void> showAddRelativeSheet(
  BuildContext context, {
  required String targetPersonId,
  RelativeRelation relation = RelativeRelation.father,
}) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: AppLocalizations.of(context).close,
    barrierColor: Colors.black.withValues(alpha: 0.42),
    transitionDuration: const Duration(milliseconds: 340),
    pageBuilder: (context, animation, secondaryAnimation) =>
        _AnimatedSheetFrame(
          animation: animation,
          child: _AddRelativeSheetBody(
            targetPersonId: targetPersonId,
            initialRelation: relation,
          ),
        ),
  );
}

class _AnimatedSheetFrame extends StatelessWidget {
  const _AnimatedSheetFrame({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).maybePop(),
              child: FadeTransition(
                opacity: curved,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(curved),
              child: FadeTransition(opacity: curved, child: child),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddRelativeSheetBody extends StatefulWidget {
  const _AddRelativeSheetBody({
    required this.targetPersonId,
    required this.initialRelation,
  });

  final String targetPersonId;
  final RelativeRelation initialRelation;

  @override
  State<_AddRelativeSheetBody> createState() => _AddRelativeSheetBodyState();
}

class _AddRelativeSheetBodyState extends State<_AddRelativeSheetBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _contentFade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  )..forward();

  @override
  void dispose() {
    _contentFade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.92;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight, maxWidth: 640),
          child: Container(
            decoration: const BoxDecoration(
              color: Brand.ivory,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x330B3B36),
                  blurRadius: 28,
                  offset: Offset(0, -6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _CurvedSheetHeader(
                  title: l10n.addRelative,
                  subtitle: l10n.addRelativeSubtitle,
                  onClose: () => Navigator.of(context).pop(),
                ),
                Flexible(
                  child: FadeTransition(
                    opacity: CurvedAnimation(
                      parent: _contentFade,
                      curve: Curves.easeOut,
                    ),
                    child: AddRelativeFormContent(
                      targetPersonId: widget.targetPersonId,
                      initialRelation: widget.initialRelation,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Reusable animated form content for adding or linking a relative. Used inside
/// [showAddRelativeSheet] and [AddRelativeScreen].
class AddRelativeFormContent extends StatefulWidget {
  const AddRelativeFormContent({
    super.key,
    required this.targetPersonId,
    this.initialRelation = RelativeRelation.father,
  });

  final String targetPersonId;
  final RelativeRelation initialRelation;

  @override
  State<AddRelativeFormContent> createState() => _AddRelativeFormContentState();
}

class _AddRelativeFormContentState extends State<AddRelativeFormContent> {
  final _form = GlobalKey<FormState>();
  final _fields = PersonFormController();
  late String _targetId = widget.targetPersonId;
  late RelativeRelation _relation = widget.initialRelation;
  ParentType _parentType = ParentType.biological;
  bool _useExisting = false;
  bool _showExtraVanshavali = false;
  List<Person>? _candidates;
  String? _existingId;
  PickedMemberPhoto? _selectedPhoto;
  String? _createdPersonId;
  bool _busy = false;
  AutovalidateMode _validate = AutovalidateMode.disabled;
  String? _error;

  @override
  void dispose() {
    _fields.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final picked = await pickAndCropMemberPhoto(context, source: source);
    if (picked == null || !mounted) return;
    setState(() {
      _selectedPhoto = picked;
      _error = null;
    });
  }

  void _removeSelectedPhoto() {
    setState(() => _selectedPhoto = null);
  }

  Future<void> _setUseExisting(bool value) async {
    if (_createdPersonId != null) return;
    setState(() {
      _useExisting = value;
      if (value) _selectedPhoto = null;
      _error = null;
    });
    if (!value || _candidates != null) return;
    try {
      final people = await context.read<PeopleRepository>().list();
      if (mounted) setState(() => _candidates = people);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _useExisting = false;
          _error = e.message;
        });
      }
    }
  }

  Future<void> _submit() async {
    if (_createdPersonId == null) {
      final invalid = _form.currentState!.validateGranularly();
      if (invalid.isNotEmpty) {
        // The field with the problem may be scrolled out of view.
        setState(() => _validate = AutovalidateMode.onUserInteraction);
        await Scrollable.ensureVisible(
          invalid.first.context,
          alignment: 0.2,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
        return;
      }
    }
    final tree = context.read<TreeController>();
    final people = context.read<PeopleRepository>();
    PhotoCache? photoCache;
    try {
      photoCache = context.read<PhotoCache?>();
    } on ProviderNotFoundException {
      photoCache = null;
    }
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      var personId = _createdPersonId;
      if (personId == null) {
        var existingId = _useExisting ? _existingId : null;
        if (!_useExisting) {
          final matches = await people.duplicates(_fields.name.text);
          if (!mounted) return;
          if (matches.isNotEmpty) {
            final choice = await showDialog<_DuplicateChoice>(
              context: context,
              builder: (_) => _DuplicateDialog(matches),
            );
            if (choice == null || !mounted) return;
            existingId = choice.existingId;
          }
        }
        final created = existingId != null
            ? await tree.linkRelative(
                targetPersonId: _targetId,
                relation: _relation,
                parentType: _parentType,
                existingPersonId: existingId,
              )
            : await tree.addRelative(
                targetPersonId: _targetId,
                relation: _relation,
                parentType: _parentType,
                person: _fields.value,
              );
        personId = created.id;
        _createdPersonId = personId;
      }

      final photo = _selectedPhoto;
      if (photo != null) {
        try {
          await tree.uploadPhoto(
            personId,
            photo.bytes,
            filename: photo.filename,
            contentType: photo.contentType,
            cache: photoCache,
          );
        } on ApiException catch (e) {
          if (mounted) {
            setState(() {
              _busy = false;
              _error = '${l10n.photoUploadFailed}\n(${e.message})';
            });
          }
          return;
        }
      }
      messenger.showSnackBar(SnackBar(content: Text(l10n.relativeSaved)));
      if (mounted) navigator.pop();
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tree = context.watch<TreeController>();
    final target = tree.person(_targetId);
    final missingParent =
        _relation.isSibling && (target?.parents.isEmpty ?? true);
    final retryPhotoOnly = _createdPersonId != null && _selectedPhoto != null;

    return Form(
      key: _form,
      autovalidateMode: _validate,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          18,
          16,
          18,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: _useExisting
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: MemberPhotoUploadCard(
                        selectedBytes: _selectedPhoto?.bytes,
                        busy: _busy,
                        onPickSource: _pickPhoto,
                        onRemove: _selectedPhoto != null
                            ? _removeSelectedPhoto
                            : null,
                      ),
                    ),
            ),
            if (!_useExisting) ...[
              _FormSection(
                title: l10n.personalDetails,
                icon: Icons.person_rounded,
                children: [
                  IgnorePointer(
                    ignoring: _createdPersonId != null,
                    child: Opacity(
                      opacity: _createdPersonId != null ? 0.6 : 1.0,
                      child: Column(
                        children: [
                          _PrimaryPersonFields(
                            controller: _fields,
                            onChanged: () => setState(() {}),
                          ),
                          const SizedBox(height: 12),
                          _VanshavaliExpansion(
                            expanded: _showExtraVanshavali,
                            onToggle: () => setState(
                              () => _showExtraVanshavali =
                                  !_showExtraVanshavali,
                            ),
                            child: _ExtraPersonFields(
                              controller: _fields,
                              onChanged: () => setState(() {}),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
            ],
            _FormSection(
              title: l10n.relationshipDetails,
              icon: Icons.groups_rounded,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.linkExistingMember,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  activeThumbColor: Brand.emerald,
                  value: _useExisting,
                  onChanged: (_busy || _createdPersonId != null)
                      ? null
                      : _setUseExisting,
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _useExisting
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _candidates == null
                              ? const Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : DropdownButtonFormField<String>(
                                  key: ValueKey(_targetId),
                                  initialValue: _existingId,
                                  isExpanded: true,
                                  decoration: InputDecoration(
                                    labelText: l10n.personLabel,
                                  ),
                                  items: [
                                    for (final p in _candidates!)
                                      if (p.id != _targetId) _personItem(p),
                                  ],
                                  validator: (v) =>
                                      v == null ? l10n.choosePersonError : null,
                                  onChanged: _createdPersonId != null
                                      ? null
                                      : (v) => _existingId = v,
                                ),
                        )
                      : const SizedBox.shrink(),
                ),
                DropdownButtonFormField<String>(
                  initialValue: target?.id,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l10n.relativeOf),
                  items: [for (final p in tree.people) _personItem(p)],
                  validator: (v) => v == null ? l10n.choosePersonError : null,
                  onChanged: _createdPersonId != null
                      ? null
                      : (v) => setState(() {
                          _targetId = v!;
                          _existingId = null;
                        }),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.selectRelationship,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Brand.slate600,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final r in RelativeRelation.values)
                      AnimatedScale(
                        duration: const Duration(milliseconds: 180),
                        scale: r == _relation ? 1.03 : 1.0,
                        child: ChoiceChip(
                          avatar: Icon(
                            _relationIcon(r),
                            size: 16,
                            color: r == _relation
                                ? Colors.white
                                : Brand.emeraldDark,
                          ),
                          label: Text(relativeRelationLabel(r, l10n)),
                          selected: r == _relation,
                          selectedColor: Brand.emerald,
                          backgroundColor: Brand.ivory,
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: r == _relation ? Colors.white : Brand.navy,
                          ),
                          side: BorderSide(
                            color: r == _relation
                                ? Brand.emerald
                                : Brand.mintBorder,
                          ),
                          showCheckmark: false,
                          onSelected: _createdPersonId != null
                              ? null
                              : (_) => setState(() => _relation = r),
                        ),
                      ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  child: missingParent
                      ? Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF2F2),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFFECACA),
                              ),
                            ),
                            child: Text(
                              l10n.missingParentWarning(
                                target == null
                                    ? l10n.thisPerson
                                    : localizedPersonName(context, target),
                              ),
                              style: TextStyle(
                                fontSize: 12.5,
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  child: _relation.usesParentType
                      ? Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: DropdownButtonFormField<ParentType>(
                            isExpanded: true,
                            initialValue: _parentType,
                            decoration: InputDecoration(
                              labelText: l10n.parentLinkType,
                            ),
                            items: [
                              for (final t in ParentType.values)
                                DropdownMenuItem(
                                  value: t,
                                  child: Text(parentTypeLabel(t, l10n)),
                                ),
                            ],
                            onChanged: _createdPersonId != null
                                ? null
                                : (v) => setState(() => _parentType = v!),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
            const SizedBox(height: 14),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: _error == null
                  ? const SizedBox.shrink()
                  : ErrorBanner(
                      _error,
                      onRetry: retryPhotoOnly && !_busy ? _submit : null,
                    ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: missingParent || _busy ? null : Brand.emeraldGradient,
                boxShadow: missingParent || _busy
                    ? null
                    : const [
                        BoxShadow(
                          color: Color(0x38059669),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
              ),
              child: FilledButton(
                onPressed: (missingParent || _busy) ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _busy
                      ? Row(
                          key: const ValueKey('saving'),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(l10n.saving),
                          ],
                        )
                      : Row(
                          key: ValueKey(
                            retryPhotoOnly ? 'retryPhoto' : 'saveMember',
                          ),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              retryPhotoOnly
                                  ? Icons.cloud_upload_outlined
                                  : Icons.check_rounded,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              retryPhotoOnly
                                  ? l10n.retryPhotoUpload
                                  : l10n.saveMember,
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _relationIcon(RelativeRelation r) => switch (r) {
    RelativeRelation.father => Icons.man_rounded,
    RelativeRelation.mother => Icons.woman_rounded,
    RelativeRelation.spouse => Icons.favorite_rounded,
    RelativeRelation.brother => Icons.boy_rounded,
    RelativeRelation.sister => Icons.girl_rounded,
    RelativeRelation.child => Icons.child_care_rounded,
  };

  DropdownMenuItem<String> _personItem(Person p) {
    final born = p.dateOfBirth;
    final name = localizedPersonName(context, p);
    return DropdownMenuItem(
      value: p.id,
      child: Text(
        born == null ? name : '$name (${born.year})',
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _PrimaryPersonFields extends StatelessWidget {
  const _PrimaryPersonFields({
    required this.controller,
    required this.onChanged,
  });

  final PersonFormController controller;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        TextFormField(
          controller: controller.name,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            labelText: l10n.fullNameRequired,
            prefixIcon: const Icon(Icons.person_outline_rounded, size: 20),
          ),
          validator: (v) => requiredName(v, l10n),
        ),
        GenderField(
          value: controller.gender,
          onChanged: (v) {
            controller.gender = v;
            onChanged();
          },
        ),
        LifeStatusSelector(
          isAlive: controller.isAlive,
          onChanged: (next) {
            controller.isAlive = next;
            onChanged();
          },
        ),
        DateField(
          label: l10n.dateOfBirth,
          value: controller.dateOfBirth,
          onChanged: (v) {
            controller.dateOfBirth = v;
            onChanged();
          },
        ),
        if (!controller.isAlive)
          DateField(
            label: '${l10n.deathDate} *',
            value: controller.deathDate,
            maxDate: DateUtils.dateOnly(DateTime.now()),
            onChanged: (v) {
              controller.deathDate = v;
              onChanged();
            },
            validator: (v) => controller.validateDeathDate(v, l10n),
          ),
        TextFormField(
          controller: controller.birthplace,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            labelText: l10n.birthplace,
            prefixIcon: const Icon(Icons.location_on_outlined, size: 20),
          ),
        ),
        if (controller.isAlive)
          TextFormField(
            controller: controller.contactNumber,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: l10n.contactNumber,
              prefixIcon: const Icon(Icons.phone_outlined, size: 20),
            ),
            validator: (v) => validateContactNumber(v, l10n),
          ),
        TextFormField(
          controller: controller.currentAddress,
          minLines: 2,
          maxLines: 4,
          keyboardType: TextInputType.streetAddress,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: controller.isAlive
                ? l10n.currentAddress
                : l10n.lastKnownAddressLabel,
            prefixIcon: const Icon(Icons.home_outlined, size: 20),
          ),
        ),
      ],
    );
  }
}

class _ExtraPersonFields extends StatelessWidget {
  const _ExtraPersonFields({required this.controller, required this.onChanged});

  final PersonFormController controller;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final treeDetails = context.read<TreeController>().tree?.details;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        NativeVillageField(
          controller: controller.nativeVillage,
          treeDetails: treeDetails,
          label: l10n.nativeVillage,
        ),
        SuggestionAutocompleteField(
          controller: controller.kul,
          label: l10n.kulSurname,
          suggestions: kKulSuggestions,
          extraSuggestions: [
            if (treeDetails != null && treeDetails.kul.trim().isNotEmpty)
              treeDetails.kul.trim(),
          ],
        ),
        SuggestionAutocompleteField(
          controller: controller.gotra,
          label: l10n.gotra,
          suggestions: kGotraSuggestions,
          extraSuggestions: [
            if (treeDetails != null && treeDetails.gotra.trim().isNotEmpty)
              treeDetails.gotra.trim(),
          ],
        ),
        TextFormField(
          controller: controller.email,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(labelText: l10n.emailLabel),
        ),
        DateField(
          label: l10n.marriageDate,
          value: controller.marriageDate,
          onChanged: (v) {
            controller.marriageDate = v;
            onChanged();
          },
        ),
        TextFormField(
          controller: controller.currentPlace,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: l10n.currentPlace),
        ),
        TextFormField(
          controller: controller.maidenName,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: l10n.maidenName),
        ),
        TextFormField(
          controller: controller.parentsVillage,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: l10n.parentsVillage),
        ),
        TextFormField(
          controller: controller.notes,
          minLines: 2,
          maxLines: 4,
          decoration: InputDecoration(labelText: l10n.notes),
        ),
      ],
    );
  }
}

class _VanshavaliExpansion extends StatelessWidget {
  const _VanshavaliExpansion({
    required this.expanded,
    required this.onToggle,
    required this.child,
  });

  final bool expanded;
  final VoidCallback onToggle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: Brand.ivory,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Brand.amberBorder),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  const Icon(
                    Icons.auto_stories_outlined,
                    size: 18,
                    color: Brand.goldText,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.additionalVanshavaliDetails,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Brand.amberDark,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 220),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Brand.amberDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            child: expanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: child,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F0B3B36),
          blurRadius: 10,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Brand.mintBorder.withValues(alpha: 0.7)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, size: 17, color: Brand.emeraldDark),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Brand.emeraldDeep,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    ),
  );
}

class _CurvedSheetHeader extends StatelessWidget {
  const _CurvedSheetHeader({
    required this.title,
    required this.subtitle,
    required this.onClose,
  });

  final String title;
  final String subtitle;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: Stack(
        children: [
          CustomPaint(
            painter: _CurvedHeaderPainter(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 12, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).backButtonTooltip,
                        onPressed: onClose,
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontFamily: Brand.headingFont,
                                fontFamilyFallback: Brand.fontFallbacks,
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Color(0xD9FBE6AE),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Opacity(
                        opacity: 0.85,
                        child: Image.asset(
                          'assets/images/leaf_right.png',
                          width: 48,
                          height: 38,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.eco_rounded,
                            color: Brand.goldBright,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurvedHeaderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final body = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h - 14)
      ..quadraticBezierTo(w * 0.5, h + 2, 0, h - 14)
      ..close();

    final fillPaint = Paint()
      ..shader = Brand.headerGradient.createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(body, fillPaint);

    final rimPath = Path()
      ..moveTo(0, h - 14)
      ..quadraticBezierTo(w * 0.5, h + 2, w, h - 14);
    final rimPaint = Paint()
      ..color = Brand.goldBright.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;
    canvas.drawPath(rimPath, rimPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DuplicateChoice {
  const _DuplicateChoice([this.existingId]);
  final String? existingId;
}

class _DuplicateDialog extends StatelessWidget {
  const _DuplicateDialog(this.matches);

  final List<DuplicateMatch> matches;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.possibleDuplicate),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView(
          shrinkWrap: true,
          children: [
            Text(l10n.duplicateExistsMsg),
            for (final m in matches)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(localizedText(context, m.name)),
                subtitle: Text(
                  [
                    '${l10n.born}: ${formatDateOnly(m.dateOfBirth) ?? l10n.unknown}',
                    if (m.birthplace.isNotEmpty)
                      '${l10n.birthplace}: ${m.birthplace}',
                    if (m.parents.isNotEmpty)
                      l10n.parentsLabel(
                        m.parents
                            .map((p) => localizedText(context, p.name))
                            .join(', '),
                      ),
                    if (m.spouses.isNotEmpty)
                      '${l10n.spouses}: ${m.spouses.map((p) => localizedText(context, p.name)).join(', ')}',
                  ].join('\n'),
                ),
                trailing: TextButton(
                  onPressed: () =>
                      Navigator.pop(context, _DuplicateChoice(m.id)),
                  child: Text(l10n.useAction),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, const _DuplicateChoice()),
          child: Text(l10n.createNewAnyway),
        ),
      ],
    );
  }
}
