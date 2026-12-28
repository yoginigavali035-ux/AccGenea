import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

import '../../core/photo_cache.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/person.dart';
import '../../models/vanshavali_export_options.dart';
import '../../services/vanshavali_pdf_service.dart';
import '../../state/name_localization_controller.dart';
import '../../state/tree_controller.dart';
import '../../widgets/common.dart';

/// Live zoomable, multi-page PDF preview screen with independent Save PDF,
/// Print, and Share actions.
class VanshavaliPreviewScreen extends StatefulWidget {
  const VanshavaliPreviewScreen({
    super.key,
    required this.tree,
    required this.people,
    required this.options,
  });

  final TreeController tree;
  final List<Person> people;
  final VanshavaliExportOptions options;

  @override
  State<VanshavaliPreviewScreen> createState() =>
      _VanshavaliPreviewScreenState();
}

class _VanshavaliPreviewScreenState extends State<VanshavaliPreviewScreen> {
  Future<Uint8List>? _pdfFuture;
  bool _saving = false;
  bool _sharing = false;
  bool _printing = false;
  String? _fileName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pdfFuture ??= _buildPdf();
  }

  Future<Uint8List> _buildPdf() {
    final l10n = AppLocalizations.of(context);
    final names = context.read<NameLocalizationController?>();
    PhotoCache? photoCache;
    try {
      photoCache = context.read<PhotoCache?>();
    } on ProviderNotFoundException {
      photoCache = null;
    }
    final languageCode = Localizations.localeOf(context).languageCode;
    final textDirection = Directionality.of(context);
    final rawTitle = widget.tree.tree?.details?.name ?? l10n.vanshavali;
    _fileName ??= VanshavaliPdfService.buildFilename(
      widget.tree.tree?.details,
      localizedText(context, rawTitle, listen: false),
    );
    return VanshavaliPdfService.generatePdf(
      widget.tree,
      widget.people,
      options: widget.options,
      l10n: l10n,
      textDirection: textDirection,
      names: names,
      languageCode: languageCode,
      photoCache: photoCache,
    );
  }

  Future<void> _savePdf() async {
    if (_saving || _pdfFuture == null) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      final bytes = await _pdfFuture!;
      final result = await VanshavaliPdfService.savePdf(
        bytes: bytes,
        fileName: _fileName ?? 'Family_Vanshavali.pdf',
      );
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.pdfSavedTo(result.filePath))),
        );
      }
    } on Exception catch (e) {
      debugPrint('Save PDF failed: $e');
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.printFailed)));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _printPdf() async {
    if (_printing || _pdfFuture == null) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _printing = true);
    try {
      await VanshavaliPdfService.printPdf(
        documentName: _fileName ?? 'Family_Vanshavali.pdf',
        format: widget.options.format,
        onLayout: (_) => _pdfFuture!,
      );
    } on Exception catch (e) {
      debugPrint('Print PDF failed: $e');
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.printFailed)));
      }
    } finally {
      if (mounted) setState(() => _printing = false);
    }
  }

  Future<void> _sharePdf() async {
    if (_sharing || _pdfFuture == null) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _sharing = true);
    try {
      final bytes = await _pdfFuture!;
      await VanshavaliPdfService.sharePdf(
        bytes: bytes,
        fileName: _fileName ?? 'Family_Vanshavali.pdf',
      );
    } on Exception catch (e) {
      debugPrint('Share PDF failed: $e');
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.printFailed)));
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  String _formatTitle(AppLocalizations l10n) => switch (widget.options.format) {
    VanshavaliPdfFormat.treeDiagram => l10n.pdfFormatTreeGraph,
    VanshavaliPdfFormat.letterhead => l10n.pdfFormatMemberList,
    VanshavaliPdfFormat.cardLayout => l10n.pdfFormatGenerationReport,
    VanshavaliPdfFormat.familySummary => l10n.pdfFormatFamilySummary,
    VanshavaliPdfFormat.lineByLine => l10n.pdfFormatCompleteVanshavali,
  };

  String _modeTitle(AppLocalizations l10n) => switch (widget.options.colorMode) {
    PdfColorMode.color => l10n.colorModeColor,
    PdfColorMode.blackAndWhite => l10n.colorModeBlackAndWhite,
    PdfColorMode.grayscale => l10n.colorModeGrayscale,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rawTitle = widget.tree.tree?.details?.name ?? l10n.vanshavali;
    final familyTitle = localizedText(context, rawTitle);

    return Scaffold(
      backgroundColor: Brand.ivory,
      appBar: AppBar(
        backgroundColor: Brand.tealDeep,
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              familyTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            Text(
              '${_formatTitle(l10n)}  •  ${_modeTitle(l10n)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11.5,
                color: Brand.goldBright,
                fontFamily: Brand.textFont,
                fontFamilyFallback: Brand.fontFallbacks,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: PdfPreview(
              build: (_) => _pdfFuture!,
              initialPageFormat: VanshavaliPdfService.pageFormatFor(
                widget.options.format,
              ),
              useActions: false,
              canChangePageFormat: false,
              canChangeOrientation: false,
              canDebug: false,
              scrollViewDecoration: const BoxDecoration(color: Brand.ivory),
              pdfPreviewPageDecoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x22064E46),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              loadingWidget: const Center(
                child: CircularProgressIndicator(color: Brand.emerald),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Brand.mintBorder)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x14064E46),
                    blurRadius: 12,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _saving ? null : _savePdf,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      icon: _saving
                          ? const SizedBox.square(
                              dimension: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.download_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.savePdfAction, maxLines: 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _printing ? null : _printPdf,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        backgroundColor: Brand.emerald,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.print_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.printAction, maxLines: 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _sharing ? null : _sharePdf,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      icon: const Icon(Icons.share_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.shareAction, maxLines: 1),
                      ),
                    ),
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
