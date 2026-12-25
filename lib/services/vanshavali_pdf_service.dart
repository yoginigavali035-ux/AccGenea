import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../core/json.dart';
import '../core/photo_cache.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../models/person.dart';
import '../models/vanshavali_export_options.dart';
import '../pdf/pdf_assets.dart';
import '../pdf/pdf_writer.dart';
import '../pdf/templates/card_layout_template.dart';
import '../pdf/templates/letterhead_template.dart';
import '../pdf/templates/line_by_line_template.dart';
import '../pdf/templates/tree_diagram_template.dart';
import '../state/name_localization_controller.dart';
import '../state/tree_controller.dart';

/// Result returned after saving a generated PDF to local storage.
class SavedPdfResult {
  const SavedPdfResult({required this.filePath, required this.fileName});

  final String filePath;
  final String fileName;
}

/// Service that builds, saves, prints, and shares Vanshavali PDFs across all
/// 4 document formats and 3 print color modes.
class VanshavaliPdfService {
  const VanshavaliPdfService._();

  static PdfPageFormat pageFormatFor(VanshavaliPdfFormat format) =>
      format == VanshavaliPdfFormat.treeDiagram
      ? PdfPageFormat.a4.landscape
      : PdfPageFormat.a4;

  static Size pageSizeFor(VanshavaliPdfFormat format) =>
      format == VanshavaliPdfFormat.treeDiagram
      ? const Size(842, 595)
      : const Size(595, 842);

  /// Produces a meaningful, filesystem-safe filename such as
  /// `Gaikwad_Family_Vanshavali.pdf`.
  static String buildFilename(TreeDetails? details, String fallbackTitle) {
    final kul = blankToNull(details?.kul);
    final rawBase = kul != null
        ? '${kul}_Family_Vanshavali'
        : (blankToNull(details?.name) ?? fallbackTitle);
    final cleaned = rawBase
        .trim()
        .replaceAll(RegExp(r'[^\w\s\u0900-\u0D7F-]'), '')
        .replaceAll(RegExp(r'\s+'), '_');
    final base = cleaned.isEmpty ? 'Family_Vanshavali' : cleaned;
    return base.toLowerCase().endsWith('.pdf') ? base : '$base.pdf';
  }

  /// Generates the A4 multi-page PDF bytes for the supplied [options].
  static Future<Uint8List> generatePdf(
    TreeController tree,
    List<Person> people, {
    VanshavaliExportOptions options = const VanshavaliExportOptions(),
    AppLocalizations? l10n,
    TextDirection textDirection = TextDirection.ltr,
    NameLocalizationController? names,
    String languageCode = 'en',
    PhotoCache? photoCache,
  }) async {
    final whitePreferred = options.format == VanshavaliPdfFormat.lineByLine ||
        options.format == VanshavaliPdfFormat.letterhead ||
        options.format == VanshavaliPdfFormat.treeDiagram;
    final palette = PdfPalette.fromMode(
      options.colorMode,
      whitePagePreferred: whitePreferred,
    );
    final assets = await PdfAssets.load();
    final memberPhotos = await _loadMemberPhotos(people, photoCache);

    final ctx = PdfDocumentContext(
      tree: tree,
      people: people,
      options: options,
      palette: palette,
      assets: assets,
      l10n: l10n,
      textDirection: textDirection,
      names: names,
      languageCode: languageCode,
    );

    final writer = PdfPageCanvas(
      palette: palette,
      pageSize: pageSizeFor(options.format),
      textDirection: textDirection,
      memberPhotos: memberPhotos,
    );

    try {
      switch (options.format) {
        case VanshavaliPdfFormat.cardLayout:
          renderCardLayoutTemplate(ctx, writer);
        case VanshavaliPdfFormat.lineByLine:
          renderLineByLineTemplate(ctx, writer);
        case VanshavaliPdfFormat.letterhead:
          renderLetterheadTemplate(ctx, writer);
        case VanshavaliPdfFormat.treeDiagram:
          renderTreeDiagramTemplate(ctx, writer);
      }

      final pagePictures = writer.finish(
        footerLeftText: ctx.familyTitle,
        pageLabelBuilder: (page, total) =>
            l10n?.pageOfTotal(page, total) ?? 'Page $page of $total',
      );

      final document = pw.Document(title: ctx.familyTitle);
      final pdfFormat = pageFormatFor(options.format);
      for (final picture in pagePictures) {
        final image = await picture.toImage(
          writer.pixelWidth,
          writer.pixelHeight,
        );
        picture.dispose();
        final pixels = await image.toByteData();
        final rawPage = pw.RawImage(
          bytes: pixels!.buffer.asUint8List(),
          width: image.width,
          height: image.height,
        );
        image.dispose();
        document.addPage(
          pw.Page(
            pageFormat: pdfFormat,
            margin: pw.EdgeInsets.zero,
            build: (_) => pw.Image(rawPage, fit: pw.BoxFit.fill),
          ),
        );
      }
      return await document.save();
    } finally {
      for (final img in memberPhotos.values) {
        img.dispose();
      }
      assets.dispose();
    }
  }

  static Future<Map<String, ui.Image>> _loadMemberPhotos(
    List<Person> people,
    PhotoCache? cache,
  ) async {
    if (cache == null) return const {};
    final result = <String, ui.Image>{};
    await Future.wait([
      for (final p in people)
        if (p.hasPhoto)
          () async {
            final bytes = await cache.fetch(p.photoUrl);
            if (bytes == null || bytes.isEmpty) return;
            try {
              final codec = await ui.instantiateImageCodec(bytes);
              final frame = await codec.getNextFrame();
              codec.dispose();
              result[p.id] = frame.image;
            } catch (_) {
              // Fall back to initials avatar if image cannot be decoded.
            }
          }(),
    ]);
    return result;
  }

  /// Saves [bytes] to a user-accessible local PDF file and returns its path.
  static Future<SavedPdfResult> savePdf({
    required Uint8List bytes,
    required String fileName,
  }) async {
    if (kIsWeb) {
      await Printing.sharePdf(bytes: bytes, filename: fileName);
      return SavedPdfResult(filePath: fileName, fileName: fileName);
    }

    final candidates = <Directory>[];
    if (Platform.isAndroid) {
      candidates.add(Directory('/storage/emulated/0/Download'));
      final externalDownloads = await getExternalStorageDirectories(
        type: StorageDirectory.downloads,
      );
      if (externalDownloads != null) {
        candidates.addAll(externalDownloads);
      }
    } else {
      final downloads = await getDownloadsDirectory();
      if (downloads != null) candidates.add(downloads);
    }
    candidates.add(await getApplicationDocumentsDirectory());

    for (final dir in candidates) {
      try {
        if (!await dir.exists()) {
          await dir.create(recursive: true);
        }
        final target = await _uniqueFile(dir, fileName);
        await target.writeAsBytes(bytes, flush: true);
        return SavedPdfResult(filePath: target.path, fileName: fileName);
      } on FileSystemException {
        // Scoped storage or OS permissions may disallow public Download; fall
        // through to app-accessible storage.
      }
    }

    // Last-resort handoff to native share/save UI if filesystem writes fail.
    await Printing.sharePdf(bytes: bytes, filename: fileName);
    return SavedPdfResult(filePath: fileName, fileName: fileName);
  }

  static Future<File> _uniqueFile(Directory dir, String fileName) async {
    final sep = Platform.pathSeparator;
    final direct = File('${dir.path}$sep$fileName');
    if (!await direct.exists()) return direct;
    final dot = fileName.lastIndexOf('.');
    final stem = dot > 0 ? fileName.substring(0, dot) : fileName;
    final ext = dot > 0 ? fileName.substring(dot) : '.pdf';
    final stamp = DateTime.now().millisecondsSinceEpoch;
    return File('${dir.path}$sep${stem}_$stamp$ext');
  }

  /// Opens the platform print dialog using the selected document format.
  static Future<bool> printPdf({
    required Future<Uint8List> Function(PdfPageFormat format) onLayout,
    required String documentName,
    required VanshavaliPdfFormat format,
  }) {
    return Printing.layoutPdf(
      name: documentName,
      format: pageFormatFor(format),
      usePrinterSettings: true,
      onLayout: onLayout,
    );
  }

  /// Opens the native share sheet for the generated PDF document.
  static Future<bool> sharePdf({
    required Uint8List bytes,
    required String fileName,
  }) {
    return Printing.sharePdf(bytes: bytes, filename: fileName);
  }
}
