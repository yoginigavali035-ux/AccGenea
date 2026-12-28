import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../../core/json.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../pdf_assets.dart';
import '../pdf_writer.dart';

/// Builds Format 3: Official Letterhead Format with repeated structured table
/// headers across A4 pages.
void renderLetterheadTemplate(PdfDocumentContext ctx, PdfPageCanvas writer) {
  final palette = ctx.palette;
  final m = writer.margin;
  final w = writer.contentWidth;

  // Official top letterhead banner
  const topBarH = 44.0;
  final topRect = RRect.fromRectAndRadius(
    Rect.fromLTWH(m, writer.y, w, topBarH),
    const Radius.circular(8),
  );
  if (palette.useFilledBanner) {
    writer.canvas.drawRRect(topRect, ui.Paint()..color = palette.headerFill);
    writer.canvas.drawRRect(
      topRect,
      ui.Paint()
        ..color = palette.headerAccent
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
  } else {
    writer.canvas.drawRRect(
      topRect,
      ui.Paint()
        ..color = palette.headerAccent
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  paintPdfLogo(
    writer.canvas,
    ctx.assets.logo,
    Rect.fromLTWH(m + 7, writer.y + 4, 36, 36),
    desaturate: palette.desaturateArtwork,
  );
  if (palette.drawDecorations) {
    paintPdfImage(
      writer.canvas,
      ctx.assets.leafRight,
      Rect.fromLTWH(m + w - 52, writer.y + 3, 44, 34),
      desaturate: palette.desaturateArtwork,
      opacity: 0.35,
    );
  }

  final brandP = writer.layoutText(
    ctx.brandTitle,
    maxWidth: w - 100,
    size: 13.5,
    weight: FontWeight.w700,
    color: palette.headerText,
    font: Brand.headingFont,
  );
  brandP.paint(writer.canvas, Offset(m + 48, writer.y + (topBarH - brandP.height) / 2));
  brandP.dispose();
  writer.y += topBarH + 10;

  // Family heading left + Origin metadata block right
  final leftW = w * 0.52;
  final rightW = w - leftW - 12;
  final famP = writer.layoutText(
    ctx.familyTitle,
    maxWidth: leftW,
    size: 17,
    weight: FontWeight.w700,
    color: palette.headingColor,
    font: Brand.headingFont,
  );
  final subP = writer.layoutText(
    ctx.l10n?.vanshavali ?? 'Vanshavali',
    maxWidth: leftW,
    size: 10.5,
    weight: FontWeight.w600,
    color: palette.mutedColor,
  );

  final metaBlockText = [
    '${ctx.kulLabel}: ${ctx.kulValue}',
    '${ctx.gotraLabel}: ${ctx.gotraValue}',
    '${ctx.villageLabel}: ${ctx.locationValue}',
  ].join('\n');
  final metaP = writer.layoutText(
    metaBlockText,
    maxWidth: rightW,
    size: 8.8,
    color: palette.textColor,
  );

  final blockH = math.max(famP.height + subP.height + 2, metaP.height);
  famP.paint(writer.canvas, Offset(m, writer.y));
  subP.paint(writer.canvas, Offset(m, writer.y + famP.height + 2));
  metaP.paint(writer.canvas, Offset(m + leftW + 12, writer.y));
  famP.dispose();
  subP.dispose();
  metaP.dispose();
  writer.y += blockH + 10;

  writer.drawDivider(color: palette.headerAccent, thickness: 1.4);
  writer.y += 4;

  // Structured table columns (sum == w = 527 pt at 34 pt margin)
  final colWidths = <double>[
    w * 0.06, // Sr. No.
    w * 0.21, // Name
    w * 0.14, // Relation
    w * 0.14, // Date of Birth
    w * 0.18, // Birthplace
    w * 0.13, // Occupation / Current place
    w * 0.14, // Children
  ];
  final l10n = ctx.l10n;
  final headers = [
    l10n?.serialNoShort ?? 'Sr.',
    l10n?.personLabel ?? 'Name',
    l10n?.tableRelationCol ?? 'Relation',
    l10n?.dateOfBirth ?? 'Date of Birth',
    l10n?.birthplace ?? 'Birthplace',
    l10n?.occupationLabel ?? 'Occupation',
    l10n?.children ?? 'Children',
  ];

  void drawTableHeader() {
    final painters = [
      for (var c = 0; c < headers.length; c++)
        writer.layoutText(
          headers[c],
          maxWidth: colWidths[c] - 8,
          size: 8.2,
          weight: FontWeight.w700,
          color: palette.tableHeaderText,
          align: c == 0 ? TextAlign.center : null,
        ),
    ];
    final rowH =
        painters.fold<double>(16, (mx, p) => math.max(mx, p.height)) + 10;
    writer.ensureSpace(rowH);

    final rowRect = Rect.fromLTWH(m, writer.y, w, rowH);
    writer.canvas.drawRect(
      rowRect,
      ui.Paint()..color = palette.tableHeaderFill,
    );
    writer.canvas.drawRect(
      rowRect,
      ui.Paint()
        ..color = palette.borderColor
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 0.9,
    );

    var cx = m;
    for (var c = 0; c < headers.length; c++) {
      painters[c].paint(
        writer.canvas,
        Offset(cx + 4, writer.y + (rowH - painters[c].height) / 2),
      );
      painters[c].dispose();
      cx += colWidths[c];
      if (c < headers.length - 1) {
        writer.canvas.drawLine(
          Offset(cx, writer.y),
          Offset(cx, writer.y + rowH),
          ui.Paint()
            ..color = palette.borderColor
            ..strokeWidth = 0.6,
        );
      }
    }
    writer.y += rowH;
  }

  void drawGenerationBand(String title) {
    final bandP = writer.layoutText(
      title,
      maxWidth: w - 12,
      size: 8.8,
      weight: FontWeight.w700,
      color: palette.headingColor,
      align: TextAlign.center,
    );
    final bandH = bandP.height + 9;
    // Keep table header + generation band together on a new page if tight
    if (writer.availableHeight < bandH + 40) {
      writer.newPage();
      drawTableHeader();
    }
    final rect = Rect.fromLTWH(m, writer.y, w, bandH);
    writer.canvas.drawRect(
      rect,
      ui.Paint()
        ..color = palette.useFilledBanner
            ? palette.pillFill
            : palette.cardBackground,
    );
    writer.canvas.drawRect(
      rect,
      ui.Paint()
        ..color = palette.borderColor
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 0.7,
    );
    bandP.paint(
      writer.canvas,
      Offset(m + 6, writer.y + (bandH - bandP.height) / 2),
    );
    bandP.dispose();
    writer.y += bandH;
  }

  drawTableHeader();

  var serial = 0;
  for (final (generation, members) in groupByGeneration(ctx.people)) {
    drawGenerationBand(ctx.generationHeading(generation));

    for (final (rowIdx, person) in members.indexed) {
      serial++;
      final childNames = [
        for (final c in ctx.tree.childrenOf(person.id))
          ctx.resolvePersonName(c),
      ];
      final dob = formatDateOnly(person.dateOfBirth) ?? '—';
      final birthplace = blankToNull(person.birthplace) ?? '—';
      final occupation = blankToNull(person.currentPlace) ?? '—';
      final childrenCell = childNames.isEmpty
          ? '0'
          : '${childNames.length} (${childNames.join(', ')})';

      final cells = [
        '$serial',
        ctx.resolvePersonName(person),
        '${ctx.relationOf(person)}\n(${ctx.genderText(person)})',
        dob,
        birthplace,
        occupation,
        childrenCell,
      ];

      final painters = [
        for (var c = 0; c < cells.length; c++)
          writer.layoutText(
            cells[c],
            maxWidth: colWidths[c] - 8,
            size: 8.2,
            weight: c == 1 ? FontWeight.w600 : FontWeight.w400,
            color: palette.textColor,
            align: c == 0 ? TextAlign.center : null,
            lineHeight: 1.28,
          ),
      ];
      final rowH =
          painters.fold<double>(16, (mx, p) => math.max(mx, p.height)) + 8;

      if (writer.availableHeight < rowH) {
        writer.newPage();
        drawTableHeader();
      }

      final rowRect = Rect.fromLTWH(m, writer.y, w, rowH);
      final fill = person.isSelf
          ? palette.selfCardBackground
          : (rowIdx.isOdd ? palette.tableAltRowFill : palette.cardBackground);
      writer.canvas.drawRect(rowRect, ui.Paint()..color = fill);
      writer.canvas.drawRect(
        rowRect,
        ui.Paint()
          ..color = palette.borderColor
          ..style = ui.PaintingStyle.stroke
          ..strokeWidth = 0.65,
      );

      var cx = m;
      for (var c = 0; c < cells.length; c++) {
        painters[c].paint(
          writer.canvas,
          Offset(cx + 4, writer.y + (rowH - painters[c].height) / 2),
        );
        painters[c].dispose();
        cx += colWidths[c];
        if (c < cells.length - 1) {
          writer.canvas.drawLine(
            Offset(cx, writer.y),
            Offset(cx, writer.y + rowH),
            ui.Paint()
              ..color = palette.borderColor
              ..strokeWidth = 0.5,
          );
        }
      }
      writer.y += rowH;
    }
  }
}
