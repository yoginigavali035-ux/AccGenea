import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../../core/theme.dart';
import '../../models/person.dart';
import '../../widgets/common.dart';
import '../pdf_assets.dart';
import '../pdf_writer.dart';

/// Builds Format 1: Card Layout (Portrait) on [writer].
void renderCardLayoutTemplate(PdfDocumentContext ctx, PdfPageCanvas writer) {
  final palette = ctx.palette;
  final w = writer.contentWidth;
  final m = writer.margin;

  // Header banner (Forest-green in Color, charcoal in Grayscale, ink-minimal
  // outlined box in Black & White).
  final brandTitle = ctx.brandTitle;
  const headerH = 54.0;
  final headerRect = RRect.fromRectAndRadius(
    Rect.fromLTWH(m, writer.y, w, headerH),
    const Radius.circular(12),
  );
  if (palette.useFilledBanner) {
    writer.canvas.drawRRect(headerRect, ui.Paint()..color = palette.headerFill);
    writer.canvas.drawRRect(
      headerRect,
      ui.Paint()
        ..color = palette.headerAccent
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
  } else {
    writer.canvas.drawRRect(
      headerRect,
      ui.Paint()
        ..color = palette.headerAccent
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  paintPdfLogo(
    writer.canvas,
    ctx.assets.logo,
    Rect.fromLTWH(m + 9, writer.y + 7, 40, 40),
    desaturate: palette.desaturateArtwork,
  );
  if (palette.drawDecorations) {
    paintPdfImage(
      writer.canvas,
      ctx.assets.leafRight,
      Rect.fromLTWH(m + w - 60, writer.y + 4, 52, 42),
      desaturate: palette.desaturateArtwork,
      opacity: 0.35,
    );
  }

  final brandP = writer.layoutText(
    brandTitle,
    maxWidth: w - 120,
    size: 14.5,
    weight: FontWeight.w700,
    color: palette.headerText,
    font: Brand.headingFont,
  );
  final subP = writer.layoutText(
    ctx.l10n?.vanshavaliSubtitle ?? 'Generation-wise Family History',
    maxWidth: w - 120,
    size: 9,
    color: palette.headerSubtext,
  );
  brandP.paint(writer.canvas, Offset(m + 56, writer.y + 10));
  subP.paint(writer.canvas, Offset(m + 56, writer.y + 12 + brandP.height));
  brandP.dispose();
  subP.dispose();
  writer.y += headerH + 12;

  // Centered family title & metadata bar
  writer.addParagraph(
    ctx.familyTitle,
    size: 19,
    weight: FontWeight.w700,
    color: palette.headingColor,
    font: Brand.headingFont,
    align: TextAlign.center,
    after: 5,
  );

  final metaP = writer.layoutText(
    ctx.metaLine,
    maxWidth: w - 24,
    size: 9,
    weight: FontWeight.w600,
    color: palette.textColor,
    align: TextAlign.center,
  );
  final metaBoxH = metaP.height + 12;
  final metaRect = RRect.fromRectAndRadius(
    Rect.fromLTWH(m, writer.y, w, metaBoxH),
    const Radius.circular(8),
  );
  writer.canvas.drawRRect(
    metaRect,
    ui.Paint()..color = palette.useFilledBanner ? palette.pillFill : palette.cardBackground,
  );
  writer.canvas.drawRRect(
    metaRect,
    ui.Paint()
      ..color = palette.borderColor
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = 0.9,
  );
  metaP.paint(writer.canvas, Offset(m + 12, writer.y + 6));
  metaP.dispose();
  writer.y += metaBoxH + 14;

  // Generations & 2-column member cards
  const colGap = 12.0;
  final cardW = (w - colGap) / 2;

  for (final (generation, members) in groupByGeneration(ctx.people)) {
    for (var i = 0; i < members.length; i += 2) {
      final leftPerson = members[i];
      final rightPerson = i + 1 < members.length ? members[i + 1] : null;
      final singleSpan = rightPerson == null && members.length == 1;
      final targetW = singleSpan ? math.min(w, 330.0) : cardW;

      final leftLayout = _prepareCard(ctx, writer, leftPerson, targetW);
      final rightLayout = rightPerson == null
          ? null
          : _prepareCard(ctx, writer, rightPerson, targetW);
      final rowH = rightLayout == null
          ? leftLayout.height
          : math.max(leftLayout.height, rightLayout.height);

      // Keep the generation heading pill attached to its first card row.
      const pillWithGap = 34.0;
      if (i == 0) {
        writer.ensureSpace(pillWithGap + rowH + 10);
        _drawGenerationPill(ctx, writer, ctx.generationHeading(generation));
      } else {
        writer.ensureSpace(rowH + 10);
      }

      final leftX = singleSpan ? m + (w - targetW) / 2 : m;
      _paintCard(
        writer: writer,
        person: leftPerson,
        card: leftLayout,
        rect: Rect.fromLTWH(leftX, writer.y, targetW, rowH),
      );
      if (rightPerson != null && rightLayout != null) {
        _paintCard(
          writer: writer,
          person: rightPerson,
          card: rightLayout,
          rect: Rect.fromLTWH(m + cardW + colGap, writer.y, targetW, rowH),
        );
      }

      leftLayout.dispose();
      rightLayout?.dispose();
      writer.y += rowH + 10;
    }
    writer.y += 4;
  }

  // Optional bottom botanical/family decoration if space remains on the last page
  if (palette.drawDecorations &&
      ctx.assets.familyIllustration != null &&
      writer.availableHeight >= 54) {
    final illuW = 140.0;
    final illuH = 44.0;
    paintPdfImage(
      writer.canvas,
      ctx.assets.familyIllustration,
      Rect.fromLTWH(
        m + (w - illuW) / 2,
        writer.bottomLimit - illuH - 4,
        illuW,
        illuH,
      ),
      desaturate: palette.desaturateArtwork,
      opacity: 0.45,
    );
  }
}

void _drawGenerationPill(
  PdfDocumentContext ctx,
  PdfPageCanvas writer,
  String title,
) {
  final palette = ctx.palette;
  final m = writer.margin;
  final w = writer.contentWidth;
  final labelP = writer.layoutText(
    title,
    maxWidth: w - 40,
    size: 10.5,
    weight: FontWeight.w700,
    color: palette.bannerText,
    align: TextAlign.center,
  );
  final pillW = math.min(w, math.max(190.0, labelP.width + 32));
  const pillH = 24.0;
  final pillX = m + (w - pillW) / 2;
  final centerY = writer.y + pillH / 2;

  // Horizontal decorative rule behind pill
  writer.canvas.drawLine(
    Offset(m, centerY),
    Offset(pillX - 8, centerY),
    ui.Paint()
      ..color = palette.dividerColor
      ..strokeWidth = 1.0,
  );
  writer.canvas.drawLine(
    Offset(pillX + pillW + 8, centerY),
    Offset(m + w, centerY),
    ui.Paint()
      ..color = palette.dividerColor
      ..strokeWidth = 1.0,
  );

  final rect = RRect.fromRectAndRadius(
    Rect.fromLTWH(pillX, writer.y, pillW, pillH),
    const Radius.circular(12),
  );
  if (palette.useFilledBanner) {
    writer.canvas.drawRRect(rect, ui.Paint()..color = palette.bannerFill);
  } else {
    writer.canvas.drawRRect(rect, ui.Paint()..color = palette.cardBackground);
  }
  writer.canvas.drawRRect(
    rect,
    ui.Paint()
      ..color = palette.bannerBorder
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = 1.0,
  );

  labelP.paint(
    writer.canvas,
    Offset(pillX + (pillW - labelP.width) / 2, writer.y + (pillH - labelP.height) / 2),
  );
  labelP.dispose();
  writer.y += pillH + 10;
}

class _PreparedCard {
  const _PreparedCard({
    required this.displayName,
    required this.namePainter,
    required this.relationPainter,
    required this.factsPainter,
    required this.height,
  });

  final String displayName;
  final TextPainter namePainter;
  final TextPainter relationPainter;
  final TextPainter factsPainter;
  final double height;

  void dispose() {
    namePainter.dispose();
    relationPainter.dispose();
    factsPainter.dispose();
  }
}

_PreparedCard _prepareCard(
  PdfDocumentContext ctx,
  PdfPageCanvas writer,
  Person person,
  double width,
) {
  final palette = ctx.palette;
  final displayName = ctx.resolvePersonName(person);
  final textW = width - 66;
  final nameP = writer.layoutText(
    displayName,
    maxWidth: textW,
    size: 11,
    weight: FontWeight.w700,
    color: palette.headingColor,
  );
  final relP = writer.layoutText(
    '(${ctx.relationOf(person)})',
    maxWidth: textW,
    size: 9,
    weight: FontWeight.w600,
    color: palette.mutedColor,
  );

  final factsLines = [
    for (final MapEntry(:key, :value) in ctx.factsOf(person).entries)
      '$key: $value',
  ].join('\n');
  final factsP = writer.layoutText(
    factsLines,
    maxWidth: width - 20,
    size: 8.5,
    color: palette.textColor,
    lineHeight: 1.32,
  );

  final headerH = math.max(40.0, nameP.height + relP.height + 2);
  final totalH = 10 + headerH + 8 + factsP.height + 10;
  return _PreparedCard(
    displayName: displayName,
    namePainter: nameP,
    relationPainter: relP,
    factsPainter: factsP,
    height: totalH,
  );
}

void _paintCard({
  required PdfPageCanvas writer,
  required Person person,
  required _PreparedCard card,
  required Rect rect,
}) {
  final palette = writer.palette;
  final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(10));
  writer.canvas.drawRRect(
    rrect,
    ui.Paint()
      ..color = person.isSelf ? palette.selfCardBackground : palette.cardBackground,
  );
  writer.canvas.drawRRect(
    rrect,
    ui.Paint()
      ..color = person.isSelf ? palette.selfBorderColor : palette.borderColor
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = person.isSelf ? 1.5 : 1.0,
  );

  writer.drawAvatar(
    center: Offset(rect.left + 28, rect.top + 30),
    radius: 18,
    person: person,
    displayName: card.displayName,
  );

  final nameLeft = rect.left + 54;
  card.namePainter.paint(writer.canvas, Offset(nameLeft, rect.top + 10));
  card.relationPainter.paint(
    writer.canvas,
    Offset(nameLeft, rect.top + 12 + card.namePainter.height),
  );

  final headerBottom =
      rect.top + 10 + math.max(40.0, card.namePainter.height + card.relationPainter.height + 2);
  writer.canvas.drawLine(
    Offset(rect.left + 10, headerBottom + 3),
    Offset(rect.right - 10, headerBottom + 3),
    ui.Paint()
      ..color = palette.dividerColor.withValues(alpha: 0.6)
      ..strokeWidth = 0.6,
  );

  card.factsPainter.paint(
    writer.canvas,
    Offset(rect.left + 10, headerBottom + 8),
  );
}
