import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/json.dart';
import '../core/photo_cache.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../models/person.dart';
import '../models/vanshavali_export_options.dart';
import '../screens/vanshavali/vanshavali_export_screen.dart';
import '../screens/vanshavali/vanshavali_preview_screen.dart';
import '../services/vanshavali_pdf_service.dart';
import '../state/name_localization_controller.dart';
import '../state/tree_controller.dart';
import 'brand_art.dart';
import 'common.dart';

/// Generation-by-generation record of the family, in expandable sections.
class VanshavaliView extends StatefulWidget {
  const VanshavaliView({
    super.key,
    required this.details,
    required this.people,
    required this.onSelect,
    required this.onEdit,
    required this.onRefresh,
  });

  final TreeDetails? details;
  final List<Person> people;
  final ValueChanged<Person> onSelect;
  final VoidCallback? onEdit;
  final RefreshCallback onRefresh;

  @override
  State<VanshavaliView> createState() => _VanshavaliViewState();
}

class _VanshavaliViewState extends State<VanshavaliView> {
  /// Sections the user opened or closed; at first only the oldest is open.
  final _expanded = <int?, bool>{};
  final _printPanelKey = GlobalKey();

  VanshavaliExportOptions _options = const VanshavaliExportOptions();
  bool _hasSelectedFormat = false;
  bool _printOptionsOpen = false;
  bool _showFormatPrompt = false;
  String? _busyAction;
  String? _cachedPdfKey;
  Uint8List? _cachedPdfBytes;
  Future<Uint8List>? _inFlightPdf;

  @override
  void initState() {
    super.initState();
    _loadSavedOptions();
  }

  Future<void> _loadSavedOptions() async {
    final hasSaved = await VanshavaliPdfService.hasSavedOptions();
    final saved = await VanshavaliPdfService.loadSavedOptions();
    if (!mounted) return;
    setState(() {
      _options = saved;
      _hasSelectedFormat = hasSaved || _hasSelectedFormat;
    });
  }

  void _selectFormat(VanshavaliPdfFormat format) {
    final next = _options.copyWith(format: format);
    setState(() {
      _options = next;
      _hasSelectedFormat = true;
      _showFormatPrompt = false;
    });
    VanshavaliPdfService.saveOptions(next);
  }

  void _selectColorMode(PdfColorMode mode) {
    final next = _options.copyWith(colorMode: mode);
    setState(() {
      _options = next;
      _hasSelectedFormat = true;
      _showFormatPrompt = false;
    });
    VanshavaliPdfService.saveOptions(next);
  }

  void _togglePrintOptions({bool promptFormat = false}) {
    final opening = !_printOptionsOpen || promptFormat;
    setState(() {
      _printOptionsOpen = opening;
      _showFormatPrompt = promptFormat;
    });
    if (opening) {
      Future<void>.delayed(const Duration(milliseconds: 260), () {
        if (!mounted || !_printOptionsOpen) return;
        final ctx = _printPanelKey.currentContext;
        if (ctx != null && ctx.mounted) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment: 0.15,
          );
        }
      });
    }
  }

  Future<void> _openExportScreen() async {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => VanshavaliExportScreen(people: widget.people),
      ),
    );
    await _loadSavedOptions();
  }

  void _openPreviewScreen() {
    final tree = Provider.of<TreeController?>(context, listen: false);
    if (tree == null) return;
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => VanshavaliPreviewScreen(
          tree: tree,
          people: widget.people,
          options: _options,
        ),
      ),
    );
  }

  String _cacheKey(String languageCode, VanshavaliExportOptions opts) {
    final d = widget.details;
    final peopleSig = [
      for (final p in widget.people)
        '${p.id}:${p.name}:${p.generation}:${p.photoUrl}:${p.birthplace}:${p.parents.length}:${p.spouses.length}:${p.isSelf}',
    ].join('|');
    return '${opts.format.name}:${opts.colorMode.name}:$languageCode:'
        '${d?.id}:${d?.name}:${d?.kul}:${d?.gotra}:${d?.location}:'
        '${widget.people.length}:$peopleSig';
  }

  String _fileName(AppLocalizations l10n) {
    final rawTitle = widget.details?.name ?? l10n.vanshavali;
    return VanshavaliPdfService.buildFilename(
      widget.details,
      localizedText(context, rawTitle, listen: false),
    );
  }

  Future<Uint8List> _obtainPdfBytes(
    AppLocalizations l10n, {
    required VanshavaliExportOptions options,
  }) async {
    final languageCode = Localizations.localeOf(context).languageCode;
    final key = _cacheKey(languageCode, options);
    if (_cachedPdfKey == key && _cachedPdfBytes != null) {
      return _cachedPdfBytes!;
    }
    if (_inFlightPdf != null && _cachedPdfKey == key) {
      return _inFlightPdf!;
    }

    final tree = Provider.of<TreeController?>(context, listen: false);
    if (tree == null) {
      throw StateError('Family tree data is not loaded.');
    }
    final names = Provider.of<NameLocalizationController?>(
      context,
      listen: false,
    );
    final photoCache = Provider.of<PhotoCache?>(context, listen: false);
    final textDirection = Directionality.of(context);

    final future = VanshavaliPdfService.generatePdf(
      tree,
      widget.people,
      options: options,
      l10n: l10n,
      textDirection: textDirection,
      names: names,
      languageCode: languageCode,
      photoCache: photoCache,
    );
    _cachedPdfKey = key;
    _cachedPdfBytes = null;
    _inFlightPdf = future;
    try {
      final bytes = await future;
      if (_cachedPdfKey == key) {
        _cachedPdfBytes = bytes;
      }
      return bytes;
    } finally {
      if (identical(_inFlightPdf, future)) {
        _inFlightPdf = null;
      }
    }
  }

  Future<void> _handleSharePdf() async {
    if (_busyAction != null) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final shareOptions = _hasSelectedFormat
        ? _options
        : const VanshavaliExportOptions(
            format: VanshavaliPdfFormat.lineByLine,
            colorMode: PdfColorMode.color,
          );
    setState(() => _busyAction = 'share');
    try {
      final bytes = await _obtainPdfBytes(l10n, options: shareOptions);
      await VanshavaliPdfService.sharePdf(
        bytes: bytes,
        fileName: _fileName(l10n),
      );
    } on Exception catch (e) {
      debugPrint('Share Vanshavali PDF failed: $e');
      if (mounted) {
        messenger.removeCurrentSnackBar();
        messenger.showSnackBar(SnackBar(content: Text(l10n.pdfShareFailed)));
      }
    } finally {
      if (mounted) setState(() => _busyAction = null);
    }
  }

  Future<void> _handleDownloadPdf({bool fromPanel = false}) async {
    if (_busyAction != null) return;
    if (!_hasSelectedFormat && !fromPanel) {
      _togglePrintOptions(promptFormat: true);
      return;
    }
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() {
      _busyAction = 'download';
      _hasSelectedFormat = true;
      _showFormatPrompt = false;
    });
    try {
      final bytes = await _obtainPdfBytes(l10n, options: _options);
      final result = await VanshavaliPdfService.savePdf(
        bytes: bytes,
        fileName: _fileName(l10n),
      );
      if (mounted) {
        messenger.removeCurrentSnackBar();
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.pdfSavedTo(result.filePath))),
        );
      }
    } on Exception catch (e) {
      debugPrint('Download Vanshavali PDF failed: $e');
      if (mounted) {
        messenger.removeCurrentSnackBar();
        messenger.showSnackBar(SnackBar(content: Text(l10n.pdfDownloadFailed)));
      }
    } finally {
      if (mounted) setState(() => _busyAction = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RefreshIndicator(
      color: Brand.emerald,
      onRefresh: widget.onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: pagePadding(context, top: 14, bottom: 24),
        children: [
          ScreenTitle(
            icon: 'vanshavali_icon',
            title: l10n.vanshavali,
            subtitle: l10n.vanshavaliSubtitle,
          ),
          for (final (i, (generation, members)) in groupByGeneration(
            widget.people,
          ).indexed)
            _GenerationCard(
              generation: generation,
              members: members,
              expanded: _expanded[generation] ?? i == 0,
              onToggle: (open) => setState(() => _expanded[generation] = open),
              onSelect: widget.onSelect,
            ),
          _familyDetails(l10n),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _printOptionsOpen
                ? _buildPrintOptionsPanel(l10n)
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  Widget _familyDetails(AppLocalizations l10n) {
    final details = widget.details;
    final rows = {
      l10n.familyField: blankToNull(details?.name) == null
          ? null
          : localizedText(context, details!.name),
      l10n.kulSurname: details?.kul,
      l10n.gotra: details?.gotra,
      l10n.nativeVillage: details?.location,
    };
    final busy = _busyAction != null;

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Brand.goldBorder, width: 1.25),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 15, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.account_tree_outlined,
                  size: 21,
                  color: Brand.tealDeep,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.familyDetailsTitle,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Brand.tealDeep,
                        ),
                      ),
                      Container(
                        width: 48,
                        height: 2.2,
                        margin: const EdgeInsets.only(top: 3),
                        decoration: BoxDecoration(
                          color: Brand.gold,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l10n.pdfOptionsTooltip,
                  onPressed: busy ? null : _openExportScreen,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  icon: const Icon(
                    Icons.tune_rounded,
                    size: 19,
                    color: Brand.tealDeep,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final MapEntry(:key, :value) in rows.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        key,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Brand.muted,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        ':',
                        style: TextStyle(fontSize: 13, color: Brand.muted),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        blankToNull(value) ?? '—',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: Brand.navy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final narrow = constraints.maxWidth < 252;
                final shareBtn = _FamilyActionButton(
                  label: l10n.shareAction,
                  icon: Icons.share_rounded,
                  style: _ActionButtonStyle.filledGreen,
                  loading: _busyAction == 'share',
                  onPressed: busy ? null : _handleSharePdf,
                );
                final editBtn = _FamilyActionButton(
                  label: l10n.editDetailsButton,
                  icon: Icons.edit_outlined,
                  style: _ActionButtonStyle.outlinedGreen,
                  loading: false,
                  onPressed: busy ? null : widget.onEdit,
                );
                final printOptionsBtn = _FamilyActionButton(
                  label: l10n.printOptionsButton,
                  icon: Icons.print_outlined,
                  style: _ActionButtonStyle.champagneGold,
                  loading: false,
                  trailing: AnimatedRotation(
                    turns: _printOptionsOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 19,
                      color: Brand.tealDeep,
                    ),
                  ),
                  onPressed: busy ? null : _togglePrintOptions,
                );
                final downloadBtn = _FamilyActionButton(
                  label: l10n.downloadPdfButton,
                  icon: Icons.download_rounded,
                  style: _ActionButtonStyle.outlinedGreen,
                  loading: _busyAction == 'download',
                  onPressed: busy ? null : () => _handleDownloadPdf(),
                );

                if (narrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      shareBtn,
                      const SizedBox(height: 8),
                      editBtn,
                      const SizedBox(height: 8),
                      printOptionsBtn,
                      const SizedBox(height: 8),
                      downloadBtn,
                    ],
                  );
                }

                return Column(
                  children: [
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: shareBtn),
                          const SizedBox(width: 10),
                          Expanded(child: editBtn),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: printOptionsBtn),
                          const SizedBox(width: 10),
                          Expanded(child: downloadBtn),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrintOptionsPanel(AppLocalizations l10n) {
    final formats = [
      (
        VanshavaliPdfFormat.treeDiagram,
        l10n.pdfFormatTreeGraph,
        Icons.account_tree_outlined,
      ),
      (
        VanshavaliPdfFormat.letterhead,
        l10n.pdfFormatMemberList,
        Icons.article_outlined,
      ),
      (
        VanshavaliPdfFormat.cardLayout,
        l10n.pdfFormatGenerationReport,
        Icons.groups_outlined,
      ),
      (
        VanshavaliPdfFormat.familySummary,
        l10n.pdfFormatFamilySummary,
        Icons.contact_page_outlined,
      ),
      (
        VanshavaliPdfFormat.lineByLine,
        l10n.pdfFormatCompleteVanshavali,
        Icons.picture_as_pdf_outlined,
      ),
    ];

    final colorModes = [
      (PdfColorMode.color, l10n.colorModeColor, Brand.emerald),
      (PdfColorMode.blackAndWhite, l10n.colorModeBlackAndWhite, Colors.black),
      (
        PdfColorMode.grayscale,
        l10n.colorModeGrayscale,
        const Color(0xFF6B7280),
      ),
    ];
    final busy = _busyAction != null;

    return Card(
      key: _printPanelKey,
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Brand.mintBorder, width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.print_outlined,
                  size: 19,
                  color: Brand.tealDeep,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.selectPrintOptionTitle,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: Brand.navy,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.close,
                  onPressed: () => setState(() => _printOptionsOpen = false),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  icon: const Icon(
                    Icons.close_rounded,
                    size: 19,
                    color: Brand.slate600,
                  ),
                ),
              ],
            ),
            if (_showFormatPrompt) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Brand.goldLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Brand.goldBorder),
                ),
                child: Text(
                  l10n.selectPrintFormatPrompt,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Brand.amberDark,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (idx, (format, label, icon)) in formats.indexed) ...[
                    if (idx > 0) const SizedBox(width: 8),
                    _PrintFormatOptionCard(
                      label: label,
                      icon: icon,
                      selected: _options.format == format,
                      onTap: () => _selectFormat(format),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.printOptionsTitle,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Brand.tealDeep,
              ),
            ),
            const SizedBox(height: 7),
            Row(
              children: [
                for (final (idx, (mode, label, swatch)) in colorModes.indexed) ...[
                  if (idx > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _PrintColorModeChip(
                      label: label,
                      swatch: swatch,
                      selected: _options.colorMode == mode,
                      onTap: () => _selectColorMode(mode),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final previewBtn = FilledButton.icon(
                  onPressed: busy ? null : _openPreviewScreen,
                  style: FilledButton.styleFrom(
                    backgroundColor: Brand.emeraldDark,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  icon: const Icon(Icons.visibility_outlined, size: 18),
                  label: Text(
                    l10n.previewAndPrintButton,
                    textAlign: TextAlign.center,
                    softWrap: true,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
                final downloadPanelBtn = OutlinedButton.icon(
                  onPressed:
                      busy ? null : () => _handleDownloadPdf(fromPanel: true),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Brand.tealDeep,
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    side: const BorderSide(
                      color: Brand.emeraldDark,
                      width: 1.4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  icon: _busyAction == 'download'
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Brand.tealDeep,
                          ),
                        )
                      : const Icon(Icons.download_rounded, size: 18),
                  label: Text(
                    l10n.downloadPdfButton,
                    textAlign: TextAlign.center,
                    softWrap: true,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
                if (constraints.maxWidth < 260) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      previewBtn,
                      const SizedBox(height: 8),
                      downloadPanelBtn,
                    ],
                  );
                }
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: previewBtn),
                      const SizedBox(width: 8),
                      Expanded(child: downloadPanelBtn),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

enum _ActionButtonStyle { filledGreen, outlinedGreen, champagneGold }

class _FamilyActionButton extends StatelessWidget {
  const _FamilyActionButton({
    required this.label,
    required this.icon,
    required this.style,
    required this.loading,
    required this.onPressed,
    this.trailing,
  });

  final String label;
  final IconData icon;
  final _ActionButtonStyle style;
  final bool loading;
  final VoidCallback? onPressed;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    );
    const pad = EdgeInsets.symmetric(horizontal: 10, vertical: 10);
    final isFilled = style == _ActionButtonStyle.filledGreen;
    final isGold = style == _ActionButtonStyle.champagneGold;
    final fgColor = isFilled
        ? Colors.white
        : (isGold ? Brand.navy : Brand.tealDeep);
    final iconColor = isFilled ? Colors.white : Brand.tealDeep;

    final leading = loading
        ? SizedBox.square(
            dimension: 17,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: iconColor,
            ),
          )
        : Icon(icon, size: 18, color: iconColor);

    final labelChild = Flexible(
      child: Text(
        label,
        textAlign: TextAlign.center,
        softWrap: true,
        style: TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
          color: fgColor,
        ),
      ),
    );

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        leading,
        const SizedBox(width: 7),
        labelChild,
        if (trailing != null) ...[
          const SizedBox(width: 3),
          trailing!,
        ],
      ],
    );

    if (isFilled) {
      return FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: Brand.emeraldDark,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 46),
          padding: pad,
          shape: shape,
          elevation: 0,
        ),
        child: row,
      );
    }

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: isGold ? const Color(0xFFFEF1C7) : Colors.white,
        foregroundColor: fgColor,
        minimumSize: const Size(0, 46),
        padding: pad,
        shape: shape,
        side: BorderSide(
          color: isGold ? Brand.goldBorder : Brand.emeraldDark,
          width: 1.4,
        ),
      ),
      child: row,
    );
  }
}

class _PrintFormatOptionCard extends StatelessWidget {
  const _PrintFormatOptionCard({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.softGreen : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: selected ? Brand.emerald : Brand.mintBorder,
          width: selected ? 2.0 : 1.1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 108,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 44,
                      height: 36,
                      decoration: BoxDecoration(
                        color: selected
                            ? Colors.white.withValues(alpha: 0.75)
                            : Brand.ivoryWarm,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        icon,
                        size: 22,
                        color: selected ? Brand.emeraldDark : Brand.tealDeep,
                      ),
                    ),
                    if (selected)
                      const Positioned(
                        top: -5,
                        right: -12,
                        child: Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: Brand.emerald,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? Brand.tealDeep : Brand.navy,
                    height: 1.2,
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

class _PrintColorModeChip extends StatelessWidget {
  const _PrintColorModeChip({
    required this.label,
    required this.swatch,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color swatch;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.softGreen : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? Brand.emerald : Brand.mintBorder,
          width: selected ? 1.8 : 1.0,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: swatch,
                  shape: BoxShape.circle,
                  border: Border.all(color: Brand.slate300, width: 0.6),
                ),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? Brand.tealDeep : Brand.navy,
                  ),
                ),
              ),
              if (selected) ...[
                const SizedBox(width: 3),
                const Icon(
                  Icons.check_rounded,
                  size: 14,
                  color: Brand.emerald,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GenerationCard extends StatelessWidget {
  const _GenerationCard({
    required this.generation,
    required this.members,
    required this.expanded,
    required this.onToggle,
    required this.onSelect,
  });

  final int? generation;
  final List<Person> members;
  final bool expanded;
  final ValueChanged<bool> onToggle;
  final ValueChanged<Person> onSelect;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      boxShadow: Brand.cardShadow,
    ),
    child: Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Brand.mintBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: expanded,
            child: Material(
              color: const Color(0xFFEAF1DD),
              child: InkWell(
                onTap: () => onToggle(!expanded),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.groups, color: Brand.tealDeep),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${generation == null ? AppLocalizations.of(context).unlinkedMembers : AppLocalizations.of(context).generationN(generation!)}'
                          ' (${members.length})',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Brand.tealDeep,
                          ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: expanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 220),
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Brand.tealDeep,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: expanded
                ? Column(
                    children: [
                      for (final (i, p) in members.indexed) ...[
                        if (i > 0)
                          const Divider(
                            height: 1,
                            indent: 14,
                            endIndent: 14,
                            color: Brand.mintBorder,
                          ),
                        _MemberRow(person: p, onTap: () => onSelect(p)),
                      ],
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    ),
  );
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.person, required this.onTap});

  final Person person;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final identity = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        PersonName(
          person,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: Brand.navy,
          ),
        ),
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [RelationPill(person), if (person.isSelf) const YouBadge()],
        ),
      ],
    );
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
        child: Row(
          children: [
            PersonAvatar(person, radius: 26),
            const SizedBox(width: 12),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Beside the name when there is room, otherwise below it.
                  final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
                  if (!BirthFacts.any(person)) return identity;
                  if (constraints.maxWidth < 200 * scale) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [identity, BirthFacts(person)],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(flex: 5, child: identity),
                      Container(
                        width: 1,
                        height: 44,
                        margin: const EdgeInsets.symmetric(horizontal: 9),
                        color: Brand.mintBorder,
                      ),
                      Expanded(
                        flex: 4,
                        child: BirthFacts(person, vertical: true),
                      ),
                    ],
                  );
                },
              ),
            ),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left_rounded
                  : Icons.chevron_right_rounded,
              color: Brand.navy,
            ),
          ],
        ),
      ),
    );
  }
}
