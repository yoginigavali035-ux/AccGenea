import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../pdf_assets.dart';
import '../pdf_writer.dart';

/// Builds Format 2: Line-by-Line compact printable document on [writer].
void renderLineByLineTemplate(PdfDocumentContext ctx, PdfPageCanvas writer) {
  final palette = ctx.palette;
  final m = writer.margin;
  final w = writer.contentWidth;

  // Clean subtle corner leaves (omitted in Black & White to minimize ink)
  if (palette.drawDecorations) {
    paintPdfImage(
      writer.canvas,
      ctx.assets.leafLeft,
      Rect.fromLTWH(m - 6, writer.y - 4, 48, 36),
      desaturate: palette.desaturateArtwork,
      opacity: 0.4,
    );
    paintPdfImage(
      writer.canvas,
      ctx.assets.leafRight,
      Rect.fromLTWH(m + w - 42, writer.y - 4, 48, 36),
      desaturate: palette.desaturateArtwork,
      opacity: 0.4,
    );
  }

  drawPdfBrandRow(ctx, writer);
  writer.addParagraph(
    ctx.familyTitle,
    size: 20,
    weight: FontWeight.w700,
    color: palette.headingColor,
    font: Brand.headingFont,
    align: TextAlign.center,
    before: 4,
    after: 4,
  );
  writer.addParagraph(
    ctx.metaLine,
    size: 9.5,
    color: palette.mutedColor,
    align: TextAlign.center,
    after: 8,
  );
  writer.drawDivider(color: palette.dividerColor, thickness: 1.1);

  var serial = 0;
  for (final (generation, members) in groupByGeneration(ctx.people)) {
    writer.ensureSpace(46);
    writer.addParagraph(
      ctx.generationHeading(generation),
      size: 12.5,
      weight: FontWeight.w700,
      color: palette.headingColor,
      before: 10,
      after: 3,
    );
    writer.drawDivider(color: palette.dividerColor, thickness: 0.8);

    for (final person in members) {
      serial++;
      final titleLine =
          '$serial.  ${ctx.resolvePersonName(person)} (${ctx.relationOf(person)})';
      final factsText = [
        for (final MapEntry(:key, :value) in ctx.factsOf(person).entries)
          '   •  $key : $value',
      ].join('\n');

      // Keep entry heading with its first lines whenever possible
      writer.ensureSpace(34);
      writer.addParagraph(
        titleLine,
        size: 10.5,
        weight: FontWeight.w700,
        color: palette.headingColor,
        before: 4,
      );
      writer.addParagraph(
        factsText,
        size: 9.2,
        color: palette.textColor,
        before: 2,
        after: 6,
        indent: 8,
      );
      writer.canvas.drawLine(
        Offset(m + 8, writer.y - 2),
        Offset(m + w - 8, writer.y - 2),
        ui.Paint()
          ..color = palette.dividerColor.withValues(alpha: 0.5)
          ..strokeWidth = 0.45,
      );
    }
  }
}
