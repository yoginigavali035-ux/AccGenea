import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../core/app_brand.dart';
import '../core/json.dart';
import '../core/theme.dart';
import '../core/transliteration.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import '../models/vanshavali_export_options.dart';
import '../state/name_localization_controller.dart';
import '../state/tree_controller.dart';
import '../widgets/common.dart';
import 'pdf_assets.dart';

/// Resolved data and palette shared across all PDF templates.
class PdfDocumentContext {
  PdfDocumentContext({
    required this.tree,
    required this.people,
    required this.options,
    required this.palette,
    required this.assets,
    required this.l10n,
    required this.textDirection,
    required this.names,
    required this.languageCode,
  });

  final TreeController tree;
  final List<Person> people;
  final VanshavaliExportOptions options;
  final PdfPalette palette;
  final PdfAssets assets;
  final AppLocalizations? l10n;
  final TextDirection textDirection;
  final NameLocalizationController? names;
  final String languageCode;

  String resolvePersonName(Person person) =>
      names?.displayName(person, languageCode) ??
      transliteratePersonName(person.displayName, languageCode);

  String resolveText(String raw) =>
      names?.transliterateText(raw, languageCode) ??
      transliteratePersonName(raw, languageCode);

  String get brandTitle => l10n?.appName ?? AppBrand.name;

  String get familyTitle {
    final rawTitle = blankToNull(tree.tree?.details?.name);
    return rawTitle == null
        ? (l10n?.familyVanshavali ?? 'Family Vanshavali')
        : resolveText(rawTitle);
  }

  String get kulLabel => l10n?.kulSurname ?? 'Kul / Surname';
  String get gotraLabel => l10n?.gotra ?? 'Gotra';
  String get villageLabel => l10n?.nativeVillage ?? 'Native village';

  String get kulValue => blankToNull(tree.tree?.details?.kul) ?? '—';
  String get gotraValue => blankToNull(tree.tree?.details?.gotra) ?? '—';
  String get locationValue => blankToNull(tree.tree?.details?.location) ?? '—';

  String get metaLine => [
    '$kulLabel: $kulValue',
    '$gotraLabel: $gotraValue',
    '$villageLabel: $locationValue',
  ].join('   ·   ');

  String relationOf(Person person) => relationLabel(person, l10n);

  String genderText(Person person) =>
      l10n == null ? person.gender.name : genderLabel(person.gender, l10n!);

  String generationHeading(int? generation) =>
      generationLabel(generation, l10n);

  Map<String, String> factsOf(Person person) =>
      vanshavaliFacts(person, tree, l10n, names, languageCode);
}

/// Small centered logo and product name, for templates without a banner.
void drawPdfBrandRow(PdfDocumentContext ctx, PdfPageCanvas writer) {
  const logoSize = 34.0;
  const gap = 8.0;
  final canvas = writer.canvas;
  final name = writer.layoutText(
    ctx.brandTitle,
    maxWidth: 200,
    size: 13,
    weight: FontWeight.w700,
    color: ctx.palette.headingColor,
    font: Brand.headingFont,
    maxLines: 1,
  );
  final left = (writer.pageSize.width - logoSize - gap - name.width) / 2;
  paintPdfLogo(
    canvas,
    ctx.assets.logo,
    Rect.fromLTWH(left, writer.y, logoSize, logoSize),
    desaturate: ctx.palette.desaturateArtwork,
  );
  name.paint(
    canvas,
    Offset(
      left + logoSize + gap,
      writer.y + (logoSize - name.height) / 2,
    ),
  );
  name.dispose();
  writer.y += logoSize + 4;
}

/// Multi-page A4 canvas writer that handles pagination, typography, avatars,
/// shapes, and stamping `Page X of Y` footers onto every finished page.
class PdfPageCanvas {
  PdfPageCanvas({
    required this.palette,
    this.pageSize = const Size(595, 842),
    this.margin = 34.0,
    this.footerReserve = 30.0,
    this.textDirection = TextDirection.ltr,
    this.memberPhotos = const {},
    this.onNewPage,
  });

  static const scale = 2.5; // 180 dpi crisp A4 rendering
  final PdfPalette palette;
  final Size pageSize;
  final double margin;
  final double footerReserve;
  final TextDirection textDirection;
  final Map<String, ui.Image> memberPhotos;
  final void Function(PdfPageCanvas canvas, int pageIndex)? onNewPage;

  late final int pixelWidth = (pageSize.width * scale).round();
  late final int pixelHeight = (pageSize.height * scale).round();
  double get contentWidth => pageSize.width - 2 * margin;
  double get bottomLimit => pageSize.height - margin - footerReserve;

  final _pictures = <ui.Picture>[];
  ui.PictureRecorder? _recorder;
  late ui.Canvas _canvas;
  double y = 34.0;

  double get availableHeight => bottomLimit - y;
  ui.Canvas get canvas {
    ensureActive();
    return _canvas;
  }

  void ensureActive() {
    if (_recorder == null) newPage();
  }

  void newPage() {
    if (_recorder != null) {
      _pictures.add(_recorder!.endRecording());
    }
    _recorder = ui.PictureRecorder();
    _canvas = ui.Canvas(_recorder!)..scale(scale);
    _canvas.drawRect(
      Offset.zero & pageSize,
      ui.Paint()..color = palette.pageBackground,
    );
    y = margin;
    onNewPage?.call(this, _pictures.length);
  }

  bool ensureSpace(double neededHeight) {
    ensureActive();
    if (availableHeight < neededHeight) {
      newPage();
      return true;
    }
    return false;
  }

  void addGap(double height) {
    ensureActive();
    y += height;
  }

  void drawDivider({Color? color, double thickness = 1.0, double indent = 0}) {
    ensureActive();
    _canvas.drawLine(
      Offset(margin + indent, y),
      Offset(pageSize.width - margin - indent, y),
      ui.Paint()
        ..color = color ?? palette.dividerColor
        ..strokeWidth = thickness,
    );
    y += thickness + 4;
  }

  TextPainter layoutText(
    String text, {
    required double maxWidth,
    double size = 9.5,
    FontWeight weight = FontWeight.w400,
    Color? color,
    String font = Brand.textFont,
    TextAlign? align,
    int? maxLines,
    double lineHeight = 1.35,
  }) {
    return TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: font,
          fontFamilyFallback: Brand.fontFallbacks,
          fontSize: size,
          fontWeight: weight,
          color: color ?? palette.textColor,
          height: lineHeight,
        ),
      ),
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '…',
      textDirection: textDirection,
      textAlign: align ??
          (textDirection == TextDirection.rtl
              ? TextAlign.right
              : TextAlign.left),
    )..layout(
      minWidth: align == TextAlign.center ? maxWidth : 0,
      maxWidth: maxWidth,
    );
  }

  /// Writes flowing text with automatic line-level page breaking.
  void addParagraph(
    String text, {
    double size = 9.5,
    FontWeight weight = FontWeight.w400,
    Color? color,
    String font = Brand.textFont,
    double before = 0,
    double after = 0,
    TextAlign? align,
    double indent = 0,
  }) {
    ensureActive();
    final painter = layoutText(
      text,
      maxWidth: contentWidth - indent,
      size: size,
      weight: weight,
      color: color,
      font: font,
      align: align,
    );
    y += before;
    var done = 0.0;
    var bottom = 0.0;
    for (final line in painter.computeLineMetrics()) {
      if (bottom + line.height - done > availableHeight && bottom > done) {
        _paintSlice(painter, done, bottom, indent);
        newPage();
        done = bottom;
      }
      bottom += line.height;
    }
    _paintSlice(painter, done, bottom, indent);
    painter.dispose();
    y += after;
  }

  void _paintSlice(TextPainter painter, double from, double to, double indent) {
    if (to <= from) return;
    _canvas
      ..save()
      ..clipRect(Rect.fromLTWH(0, y, pageSize.width, to - from));
    painter.paint(_canvas, Offset(margin + indent, y - from));
    _canvas.restore();
    y += to - from;
  }

  /// Draws a circular member photograph (when decoded) or initials avatar
  /// matching the selected [PdfPalette].
  void drawAvatar({
    required Offset center,
    required double radius,
    required Person person,
    required String displayName,
  }) {
    final outerRect = Rect.fromCircle(center: center, radius: radius);
    final photo = memberPhotos[person.id];
    if (photo != null) {
      final innerRect = outerRect.deflate(1.5);
      _canvas.drawCircle(
        center,
        radius,
        ui.Paint()..color = const Color(0xFFFFFFFF),
      );
      final srcSize = photo.width < photo.height
          ? photo.width.toDouble()
          : photo.height.toDouble();
      final src = Rect.fromLTWH(
        (photo.width - srcSize) / 2,
        (photo.height - srcSize) / 2,
        srcSize,
        srcSize,
      );
      final paint = ui.Paint()..filterQuality = FilterQuality.medium;
      if (palette.desaturateArtwork) {
        paint.colorFilter = const ColorFilter.matrix([
          0.2126, 0.7152, 0.0722, 0, 0, //
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0, 0, 0, 1, 0,
        ]);
      }
      _canvas
        ..save()
        ..clipPath(ui.Path()..addOval(innerRect))
        ..drawImageRect(photo, src, innerRect, paint)
        ..restore();
      _canvas.drawCircle(
        center,
        radius,
        ui.Paint()
          ..color = person.isSelf
              ? palette.selfBorderColor
              : palette.avatarBorder
          ..style = ui.PaintingStyle.stroke
          ..strokeWidth = person.isSelf ? 1.8 : 1.3,
      );
      return;
    }
    if (palette.mode == PdfColorMode.blackAndWhite) {
      _canvas.drawCircle(
        center,
        radius,
        ui.Paint()..color = const Color(0xFFFFFFFF),
      );
      _canvas.drawCircle(
        center,
        radius,
        ui.Paint()
          ..color = person.isSelf
              ? palette.selfBorderColor
              : palette.avatarBorder
          ..style = ui.PaintingStyle.stroke
          ..strokeWidth = person.isSelf ? 1.8 : 1.1,
      );
    } else {
      final colors = switch (person.gender) {
        Gender.female => [palette.avatarFemaleTop, palette.avatarFemaleBottom],
        Gender.male => [palette.avatarMaleTop, palette.avatarMaleBottom],
        _ => [palette.avatarOtherTop, palette.avatarOtherBottom],
      };
      _canvas.drawCircle(
        center,
        radius,
        ui.Paint()
          ..shader = ui.Gradient.linear(
            outerRect.topLeft,
            outerRect.bottomRight,
            colors,
          ),
      );
      _canvas.drawCircle(
        center,
        radius,
        ui.Paint()
          ..color = person.isSelf
              ? palette.selfBorderColor
              : palette.avatarBorder
          ..style = ui.PaintingStyle.stroke
          ..strokeWidth = person.isSelf ? 1.8 : 1.3,
      );
    }

    final textColor = palette.mode == PdfColorMode.blackAndWhite
        ? const Color(0xFF000000)
        : const Color(0xFFFFFFFF);
    final initText = localizedInitials(displayName);
    final painter = layoutText(
      initText,
      maxWidth: radius * 1.9,
      size: radius * 0.72,
      weight: FontWeight.w700,
      color: textColor,
      align: TextAlign.center,
      maxLines: 1,
      lineHeight: 1.1,
    );
    painter.paint(
      _canvas,
      Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
    );
    painter.dispose();
  }

  /// Finalizes all recorded pages and stamps a bottom header/footer with
  /// exact `"Page X of Y"` numbering on every page.
  List<ui.Picture> finish({
    required String footerLeftText,
    required String Function(int page, int total) pageLabelBuilder,
  }) {
    if (_recorder != null) {
      _pictures.add(_recorder!.endRecording());
      _recorder = null;
    }
    if (_pictures.isEmpty) return const [];
    final total = _pictures.length;
    final stamped = <ui.Picture>[];
    for (var i = 0; i < total; i++) {
      final base = _pictures[i];
      final rec = ui.PictureRecorder();
      // `base` is already raster-scaled by `scale`; composite it at 1:1 before
      // scaling for the logical-point footer overlay.
      final c = ui.Canvas(rec);
      c.drawPicture(base);
      base.dispose();
      c.scale(scale);

      final footerY = pageSize.height - margin - 18;
      c.drawLine(
        Offset(margin, footerY),
        Offset(pageSize.width - margin, footerY),
        ui.Paint()
          ..color = palette.dividerColor
          ..strokeWidth = 0.8,
      );

      final leftP = layoutText(
        footerLeftText,
        maxWidth: contentWidth * 0.65,
        size: 8.5,
        color: palette.mutedColor,
        maxLines: 1,
      );
      leftP.paint(c, Offset(margin, footerY + 5));
      leftP.dispose();

      final pageText = pageLabelBuilder(i + 1, total);
      final rightP = layoutText(
        pageText,
        maxWidth: contentWidth * 0.35,
        size: 8.5,
        weight: FontWeight.w600,
        color: palette.mutedColor,
        maxLines: 1,
      );
      rightP.paint(c, Offset(pageSize.width - margin - rightP.width, footerY + 5));
      rightP.dispose();

      stamped.add(rec.endRecording());
    }
    return stamped;
  }
}
