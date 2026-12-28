import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../../core/json.dart';
import '../../core/theme.dart';
import '../../models/vanshavali_export_options.dart';
import '../../widgets/common.dart';
import '../pdf_writer.dart';

/// Builds Format 4: Family Summary (Compact) — economical A4 summary combining
/// family details, generation counts, and a condensed member index.
void renderFamilySummaryTemplate(PdfDocumentContext ctx, PdfPageCanvas writer) {
  final palette = ctx.palette;
  final m = writer.margin;
  final w = writer.contentWidth;
  final l10n = ctx.l10n;

  drawPdfBrandRow(ctx, writer);
  writer.addParagraph(
    '${ctx.familyTitle}  —  ${l10n?.pdfFormatFamilySummary ?? 'Family Summary (Compact)'}',
    size: 16.5,
    weight: FontWeight.w700,
    color: palette.headingColor,
    font: Brand.headingFont,
    align: TextAlign.center,
    before: 2,
    after: 6,
  );

  final groups = groupByGeneration(ctx.people);
  final genCount = groups.where((g) => g.$1 != null).length;

  // Compact family details summary box
  final summaryText = [
    '${l10n?.familyField ?? 'Family'}: ${ctx.familyTitle}    |    '
        '${ctx.kulLabel}: ${ctx.kulValue}    |    '
        '${ctx.gotraLabel}: ${ctx.gotraValue}',
    '${ctx.villageLabel}: ${ctx.locationValue}    |    '
        '${l10n?.memberCount(ctx.people.length) ?? '${ctx.people.length} Members'}    |    '
        '$genCount Generations',
  ].join('\n');

  final summaryP = writer.layoutText(
    summaryText,
    maxWidth: w - 20,
    size: 8.8,
    weight: FontWeight.w600,
    color: palette.textColor,
    align: TextAlign.center,
    lineHeight: 1.35,
  );
  final boxH = summaryP.height + 14;
  final boxRect = RRect.fromRectAndRadius(
    Rect.fromLTWH(m, writer.y, w, boxH),
    const Radius.circular(8),
  );
  writer.canvas.drawRRect(
    boxRect,
    ui.Paint()
      ..color = palette.useFilledBanner
          ? palette.pillFill
          : palette.cardBackground,
  );
  writer.canvas.drawRRect(
    boxRect,
    ui.Paint()
      ..color = palette.borderColor
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = 0.9,
  );
  summaryP.paint(writer.canvas, Offset(m + 10, writer.y + 7));
  summaryP.dispose();
  writer.y += boxH + 10;

  // Generation Summary table
  writer.addParagraph(
    l10n?.vanshavali ?? 'Generation Summary',
    size: 11.5,
    weight: FontWeight.w700,
    color: palette.headingColor,
    after: 4,
  );

  final genCols = [w * 0.28, w * 0.14, w * 0.58];
  final genHeaders = [
    l10n?.generationHeading ?? 'Generation',
    'Members',
    l10n?.personLabel ?? 'Key Members',
  ];
  _drawTableRow(
    writer,
    palette: palette,
    colWidths: genCols,
    cells: genHeaders,
    fill: palette.tableHeaderFill,
    textColor: palette.tableHeaderText,
    boldIndex: -1,
    allBold: true,
    centerFirst: false,
  );

  for (final (idx, (gen, members)) in groups.indexed) {
    final namesList = [
      for (final p in members) ctx.resolvePersonName(p),
    ].join(', ');
    final genLabel = gen == null
        ? (l10n?.unlinkedMembers ?? 'Unlinked')
        : (l10n?.generationN(gen) ?? 'Generation $gen');
    _drawTableRow(
      writer,
      palette: palette,
      colWidths: genCols,
      cells: [genLabel, '${members.length}', namesList],
      fill: idx.isOdd ? palette.tableAltRowFill : palette.cardBackground,
      textColor: palette.textColor,
      boldIndex: 0,
      repeatHeader: () => _drawTableRow(
        writer,
        palette: palette,
        colWidths: genCols,
        cells: genHeaders,
        fill: palette.tableHeaderFill,
        textColor: palette.tableHeaderText,
        boldIndex: -1,
        allBold: true,
        centerFirst: false,
      ),
    );
  }

  writer.y += 12;
  writer.ensureSpace(46);
  writer.addParagraph(
    l10n?.listTab ?? 'Member Directory',
    size: 11.5,
    weight: FontWeight.w700,
    color: palette.headingColor,
    after: 4,
  );

  final memCols = [w * 0.07, w * 0.29, w * 0.13, w * 0.25, w * 0.26];
  final memHeaders = [
    l10n?.serialNoShort ?? 'Sr.',
    l10n?.personLabel ?? 'Name',
    l10n?.generationHeading ?? 'Gen',
    l10n?.tableRelationCol ?? 'Gender / Relation',
    '${l10n?.dateOfBirth ?? 'Birth'} / ${l10n?.birthplace ?? 'Place'}',
  ];

  void drawMemHeader() => _drawTableRow(
    writer,
    palette: palette,
    colWidths: memCols,
    cells: memHeaders,
    fill: palette.tableHeaderFill,
    textColor: palette.tableHeaderText,
    boldIndex: -1,
    allBold: true,
    centerFirst: true,
  );

  drawMemHeader();
  var serial = 0;
  for (final (gen, members) in groups) {
    final genShort = gen == null ? '—' : 'Gen $gen';
    for (final (idx, person) in members.indexed) {
      serial++;
      final dob = formatDateOnly(person.dateOfBirth);
      final place = blankToNull(person.birthplace);
      final birthPlace = [
        ?dob,
        ?place,
      ].join(' · ');

      _drawTableRow(
        writer,
        palette: palette,
        colWidths: memCols,
        cells: [
          '$serial',
          ctx.resolvePersonName(person),
          genShort,
          '${ctx.genderText(person)} · ${ctx.relationOf(person)}',
          birthPlace.isEmpty ? '—' : birthPlace,
        ],
        fill: person.isSelf
            ? palette.selfCardBackground
            : (idx.isOdd ? palette.tableAltRowFill : palette.cardBackground),
        textColor: palette.textColor,
        boldIndex: 1,
        centerFirst: true,
        repeatHeader: drawMemHeader,
      );
    }
  }
}

void _drawTableRow(
  PdfPageCanvas writer, {
  required PdfPalette palette,
  required List<double> colWidths,
  required List<String> cells,
  required Color fill,
  required Color textColor,
  required int boldIndex,
  bool allBold = false,
  bool centerFirst = false,
  VoidCallback? repeatHeader,
}) {
  final m = writer.margin;
  final w = writer.contentWidth;

  final painters = [
    for (var c = 0; c < cells.length; c++)
      writer.layoutText(
        cells[c],
        maxWidth: colWidths[c] - 8,
        size: 8.1,
        weight: (allBold || c == boldIndex) ? FontWeight.w700 : FontWeight.w400,
        color: textColor,
        align: (centerFirst && c == 0) ? TextAlign.center : null,
        lineHeight: 1.24,
      ),
  ];

  final rowH = painters.fold<double>(15, (mx, p) => math.max(mx, p.height)) + 7;
  if (writer.availableHeight < rowH) {
    writer.newPage();
    repeatHeader?.call();
  }

  final rowRect = Rect.fromLTWH(m, writer.y, w, rowH);
  writer.canvas.drawRect(rowRect, ui.Paint()..color = fill);
  writer.canvas.drawRect(
    rowRect,
    ui.Paint()
      ..color = palette.borderColor
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = 0.6,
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
          ..strokeWidth = 0.45,
      );
    }
  }
  writer.y += rowH;
}
