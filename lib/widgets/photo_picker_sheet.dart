import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/photo_cache.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/person.dart';
import '../state/tree_controller.dart';
import 'common.dart';

/// Maximum photo upload size (5 MB), matching the backend limit.
const int kMaxMemberPhotoBytes = 5 * 1024 * 1024;

/// A cropped, memory-backed photograph ready to upload or preview.
class PickedMemberPhoto {
  const PickedMemberPhoto({
    required this.bytes,
    this.filename = 'member_photo.jpg',
    this.contentType = 'image/jpeg',
  });

  final Uint8List bytes;
  final String filename;
  final String contentType;
}

typedef PhotoPickCallback = Future<PickedMemberPhoto?> Function(ImageSource source);

/// Test seam for overriding native camera/gallery/cropper dialogs in widget tests.
@visibleForTesting
PhotoPickCallback? debugPhotoPickerOverride;

/// Picks a photograph from [source], crops it into a square/circle on device,
/// and returns its compressed bytes.
Future<PickedMemberPhoto?> pickAndCropMemberPhoto(
  BuildContext context, {
  required ImageSource source,
  PhotoPickCallback? override,
}) async {
  final effectiveOverride = override ?? debugPhotoPickerOverride;
  if (effectiveOverride != null) {
    return effectiveOverride(source);
  }

  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  try {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 90,
    );
    if (picked == null) return null;

    Uint8List? bytes;
    var filename = picked.name.isEmpty ? 'member_photo.jpg' : picked.name;
    var contentType = 'image/jpeg';

    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      final cropped = await ImageCropper().cropImage(
        sourcePath: picked.path,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        maxWidth: 1024,
        maxHeight: 1024,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 88,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: l10n.cropPhoto,
            toolbarColor: Brand.tealDeep,
            toolbarWidgetColor: Colors.white,
            activeControlsWidgetColor: Brand.emerald,
            cropStyle: CropStyle.circle,
            lockAspectRatio: true,
            initAspectRatio: CropAspectRatioPreset.square,
          ),
          IOSUiSettings(
            title: l10n.cropPhoto,
            cropStyle: CropStyle.circle,
            aspectRatioLockEnabled: true,
          ),
        ],
      );
      if (cropped == null) return null;
      bytes = await cropped.readAsBytes();
      filename = 'member_photo.jpg';
      contentType = 'image/jpeg';
    } else {
      bytes = await picked.readAsBytes();
      final lower = filename.toLowerCase();
      if (lower.endsWith('.png')) {
        contentType = 'image/png';
      } else if (lower.endsWith('.webp')) {
        contentType = 'image/webp';
      }
    }

    if (bytes.isEmpty) {
      if (context.mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.photoPickFailed)));
      }
      return null;
    }
    if (bytes.length > kMaxMemberPhotoBytes) {
      if (context.mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.photoPickFailed)));
      }
      return null;
    }

    return PickedMemberPhoto(
      bytes: bytes,
      filename: filename,
      contentType: contentType,
    );
  } on Exception {
    if (context.mounted) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoPickFailed)));
    }
    return null;
  }
}

/// Asks for confirmation before removing a member's existing photograph.
Future<bool> confirmRemoveMemberPhoto(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.removePhotoTitle),
      content: Text(l10n.removePhotoBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Brand.rose),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.removePhoto),
        ),
      ],
    ),
  );
  return confirmed == true;
}

/// Photo upload section used at the top of the Add Relative screen / sheet,
/// matching the Roots & Branches golden-bordered circular avatar + Camera/Gallery
/// button layout.
class MemberPhotoUploadCard extends StatelessWidget {
  const MemberPhotoUploadCard({
    super.key,
    this.person,
    this.selectedBytes,
    this.busy = false,
    required this.onPickSource,
    this.onRemove,
  });

  final Person? person;
  final Uint8List? selectedBytes;
  final bool busy;
  final ValueChanged<ImageSource> onPickSource;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasSelected = selectedBytes != null && selectedBytes!.isNotEmpty;
    final hasPersonPhoto = person != null && person!.hasPhoto;
    final canRemove = hasSelected || (hasPersonPhoto && onRemove != null);

    Widget avatarCircle;
    if (hasSelected) {
      avatarCircle = Container(
        width: 102,
        height: 102,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: Brand.gold, width: 2.2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F064E46),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.memory(
            selectedBytes!,
            width: 92,
            height: 92,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          ),
        ),
      );
    } else if (person != null) {
      avatarCircle = PersonAvatar(
        person!,
        radius: 51,
        borderColor: Brand.gold,
        borderWidth: 2.2,
      );
    } else {
      avatarCircle = Container(
        width: 102,
        height: 102,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: Brand.gold, width: 2.2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F064E46),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFEAF5F0), Color(0xFFD6EAE0)],
            ),
          ),
          child: Icon(
            Icons.person_rounded,
            size: 46,
            color: Brand.tealDeep.withValues(alpha: 0.7),
          ),
        ),
      );
    }

    return Column(
      children: [
        GestureDetector(
          onTap: busy ? null : () => onPickSource(ImageSource.gallery),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              avatarCircle,
              if (busy)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.35),
                    ),
                    child: const Center(
                      child: SizedBox.square(
                        dimension: 26,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              Positioned(
                right: 0,
                bottom: 2,
                child: Material(
                  color: Brand.tealDeep,
                  shape: const CircleBorder(
                    side: BorderSide(color: Colors.white, width: 2.2),
                  ),
                  elevation: 3,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: busy ? null : () => onPickSource(ImageSource.camera),
                    child: const Padding(
                      padding: EdgeInsets.all(7),
                      child: Icon(
                        Icons.camera_alt_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l10n.uploadPhoto,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Brand.navy,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          l10n.chooseFromGalleryOrCamera,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12.5,
            color: Brand.slate600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _PhotoSourceButton(
                icon: Icons.camera_alt_rounded,
                label: l10n.camera,
                onTap: busy ? null : () => onPickSource(ImageSource.camera),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _PhotoSourceButton(
                icon: Icons.photo_library_outlined,
                label: l10n.gallery,
                onTap: busy ? null : () => onPickSource(ImageSource.gallery),
              ),
            ),
          ],
        ),
        if (canRemove) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            alignment: WrapAlignment.center,
            children: [
              TextButton.icon(
                onPressed: busy ? null : () => onPickSource(ImageSource.gallery),
                icon: const Icon(Icons.refresh_rounded, size: 17),
                label: Text(l10n.changePhoto),
                style: TextButton.styleFrom(
                  foregroundColor: Brand.tealDeep,
                  visualDensity: VisualDensity.compact,
                ),
              ),
              TextButton.icon(
                onPressed: busy ? null : onRemove,
                icon: const Icon(Icons.delete_outline_rounded, size: 17),
                label: Text(l10n.removePhoto),
                style: TextButton.styleFrom(
                  foregroundColor: Brand.rose,
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _PhotoSourceButton extends StatelessWidget {
  const _PhotoSourceButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18, color: Brand.emeraldDark),
      label: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Brand.navy,
        ),
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        side: const BorderSide(color: Brand.slate200),
        minimumSize: const Size(0, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 0,
      ),
    );
  }
}

/// Modal bottom sheet for viewing, changing (preview-before-save), or removing
/// an existing family member's profile photograph.
Future<void> showManageMemberPhotoSheet(
  BuildContext context,
  Person person, {
  PhotoPickCallback? pickOverride,
}) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ManageMemberPhotoSheet(
      personId: person.id,
      pickOverride: pickOverride,
    ),
  );
}

class _ManageMemberPhotoSheet extends StatefulWidget {
  const _ManageMemberPhotoSheet({
    required this.personId,
    this.pickOverride,
  });

  final String personId;
  final PhotoPickCallback? pickOverride;

  @override
  State<_ManageMemberPhotoSheet> createState() =>
      _ManageMemberPhotoSheetState();
}

class _ManageMemberPhotoSheetState extends State<_ManageMemberPhotoSheet> {
  PickedMemberPhoto? _staged;
  bool _busy = false;
  String? _error;

  Future<void> _pick(ImageSource source) async {
    final picked = await pickAndCropMemberPhoto(
      context,
      source: source,
      override: widget.pickOverride,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _staged = picked;
      _error = null;
    });
  }

  Future<void> _saveStaged() async {
    final staged = _staged;
    if (staged == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final l10n = AppLocalizations.of(context);
    final tree = context.read<TreeController>();
    final cache = context.read<PhotoCache?>();
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await tree.uploadPhoto(
        widget.personId,
        staged.bytes,
        filename: staged.filename,
        contentType: staged.contentType,
        cache: cache,
      );
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoUpdated)));
      navigator.pop();
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
    }
  }

  Future<void> _removePhoto(Person person) async {
    if (_staged != null && !person.hasPhoto) {
      setState(() => _staged = null);
      return;
    }
    final confirmed = await confirmRemoveMemberPhoto(context);
    if (!confirmed || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final l10n = AppLocalizations.of(context);
    final tree = context.read<TreeController>();
    final cache = context.read<PhotoCache?>();
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await tree.deletePhoto(widget.personId, cache: cache);
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoRemoved)));
      navigator.pop();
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
    final tree = context.watch<TreeController>();
    final person = tree.person(widget.personId);
    if (person == null) {
      return const SizedBox.shrink();
    }

    return Container(
      decoration: const BoxDecoration(
        color: Brand.ivory,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        24 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Brand.slate200,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Text(
            localizedPersonName(context, person),
            style: const TextStyle(
              fontFamily: Brand.headingFont,
              fontFamilyFallback: Brand.fontFallbacks,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Brand.navy,
            ),
          ),
          const SizedBox(height: 16),
          MemberPhotoUploadCard(
            person: person,
            selectedBytes: _staged?.bytes,
            busy: _busy,
            onPickSource: _pick,
            onRemove: person.hasPhoto || _staged != null
                ? () {
                    if (_staged != null) {
                      setState(() => _staged = null);
                    } else {
                      _removePhoto(person);
                    }
                  }
                : null,
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            ErrorBanner(_error),
          ],
          if (_staged != null) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _busy ? null : _saveStaged,
                icon: _busy
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.check_rounded),
                label: Text(_busy ? l10n.saving : l10n.save),
                style: FilledButton.styleFrom(
                  backgroundColor: Brand.emerald,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ] else if (person.hasPhoto) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _busy ? null : () => _removePhoto(person),
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(l10n.removePhoto),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Brand.rose,
                  side: const BorderSide(color: Color(0xFFFECACA)),
                  minimumSize: const Size(double.infinity, 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
