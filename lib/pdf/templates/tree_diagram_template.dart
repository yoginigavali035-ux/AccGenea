import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../../core/theme.dart';
import '../../models/person.dart';
import '../../widgets/common.dart';
import '../pdf_assets.dart';
import '../pdf_writer.dart';

/// Builds Format 4: Visual Tree Diagram across one or more A4 landscape pages.
void renderTreeDiagramTemplate(PdfDocumentContext ctx, PdfPageCanvas writer) {
  final palette = ctx.palette;
  final m = writer.margin;
  final w = writer.contentWidth;

  if (palette.drawDecorations) {
    paintPdfImage(
      writer.canvas,
      ctx.assets.leafLeft,
      Rect.fromLTWH(m - 4, writer.y - 4, 50, 38),
      desaturate: palette.desaturateArtwork,
      opacity: 0.45,
    );
    paintPdfImage(
      writer.canvas,
      ctx.assets.leafRight,
      Rect.fromLTWH(m + w - 46, writer.y - 4, 50, 38),
      desaturate: palette.desaturateArtwork,
      opacity: 0.45,
    );
  }

  drawPdfBrandRow(ctx, writer);
  writer.addParagraph(
    '${ctx.familyTitle}  —  ${ctx.l10n?.pdfTreeDiagram ?? 'Tree Diagram'}',
    size: 17,
    weight: FontWeight.w700,
    color: palette.headingColor,
    font: Brand.headingFont,
    align: TextAlign.center,
    after: 3,
  );
  writer.addParagraph(
    ctx.metaLine,
    size: 9,
    color: palette.mutedColor,
    align: TextAlign.center,
    after: 10,
  );

  final groups = groupByGeneration(ctx.people);
  const colsPerRow = 4;
  const nodeGapX = 18.0;
  const nodeHeight = 76.0;
  final nodeWidth = (w - (colsPerRow - 1) * nodeGapX) / colsPerRow;

  var previousBottomCenters = <String, Offset>{};

  for (final (generation, members) in groups) {
    final rowCount = (members.length / colsPerRow).ceil().clamp(1, 999);
    // Reserve space for generation badge + first row; paginate before splitting tightly
    if (writer.availableHeight < 28 + nodeHeight + 16) {
      writer.newPage();
      previousBottomCenters = {};
    }

    _drawGenBadge(ctx, writer, ctx.generationHeading(generation));
    final currentBottomCenters = <String, Offset>{};

    for (var r = 0; r < rowCount; r++) {
      if (r > 0 && writer.availableHeight < nodeHeight + 18) {
        writer.newPage();
        previousBottomCenters = {};
      }
      final slice = members.sublist(
        r * colsPerRow,
        math.min((r + 1) * colsPerRow, members.length),
      );
      final totalWidth = slice.length * nodeWidth + (slice.length - 1) * nodeGapX;
      final startX = m + (w - totalWidth) / 2;
      final rowTop = writer.y + 8;

      // Orthogonal parent-to-child connectors from parents on the same page
      for (var c = 0; c < slice.length; c++) {
        final child = slice[c];
        final childTop = Offset(
          startX + c * (nodeWidth + nodeGapX) + nodeWidth / 2,
          rowTop,
        );
        for (final link in child.parents) {
          final parentBottom = previousBottomCenters[link.personId];
          if (parentBottom != null) {
            final midY = (parentBottom.dy + childTop.dy) / 2;
            final path = ui.Path()
              ..moveTo(parentBottom.dx, parentBottom.dy)
              ..lineTo(parentBottom.dx, midY)
              ..lineTo(childTop.dx, midY)
              ..lineTo(childTop.dx, childTop.dy);
            writer.canvas.drawPath(
              path,
              ui.Paint()
                ..color = palette.connectorColor
                ..style = ui.PaintingStyle.stroke
                ..strokeWidth = 1.35,
            );
          }
        }
      }

      // Draw member nodes
      for (var c = 0; c < slice.length; c++) {
        final person = slice[c];
        final left = startX + c * (nodeWidth + nodeGapX);
        final rect = Rect.fromLTWH(left, rowTop, nodeWidth, nodeHeight);
        _drawTreeNode(ctx, writer, person, rect);
        currentBottomCenters[person.id] = Offset(rect.center.dx, rect.bottom);
      }

      // Spouse horizontal connectors when adjacent in the same row
      for (var c = 0; c + 1 < slice.length; c++) {
        if (slice[c].spouses.contains(slice[c + 1].id)) {
          final cy = rowTop + nodeHeight / 2;
          final x1 = startX + c * (nodeWidth + nodeGapX) + nodeWidth;
          final x2 = x1 + nodeGapX;
          writer.canvas.drawLine(
            Offset(x1, cy),
            Offset(x2, cy),
            ui.Paint()
              ..color = palette.spouseColor
              ..strokeWidth = 1.6,
          );
          writer.canvas.drawCircle(
            Offset((x1 + x2) / 2, cy),
            3.5,
            ui.Paint()..color = palette.spouseColor,
          );
        }
      }

      writer.y = rowTop + nodeHeight + 16;
    }

    previousBottomCenters = currentBottomCenters;
  }
}

void _drawGenBadge(
  PdfDocumentContext ctx,
  PdfPageCanvas writer,
  String label,
) {
  final palette = ctx.palette;
  final m = writer.margin;
  final w = writer.contentWidth;
  final labelP = writer.layoutText(
    label,
    maxWidth: w - 40,
    size: 9.5,
    weight: FontWeight.w700,
    color: palette.pillText,
    align: TextAlign.center,
  );
  final pillW = math.min(w, math.max(170.0, labelP.width + 26));
  const pillH = 20.0;
  final pillX = m + (w - pillW) / 2;

  final rect = RRect.fromRectAndRadius(
    Rect.fromLTWH(pillX, writer.y, pillW, pillH),
    const Radius.circular(10),
  );
  writer.canvas.drawRRect(
    rect,
    ui.Paint()
      ..color = palette.useFilledBanner ? palette.pillFill : palette.cardBackground,
  );
  writer.canvas.drawRRect(
    rect,
    ui.Paint()
      ..color = palette.borderColor
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = 0.9,
  );
  labelP.paint(
    writer.canvas,
    Offset(pillX + (pillW - labelP.width) / 2, writer.y + (pillH - labelP.height) / 2),
  );
  labelP.dispose();
  writer.y += pillH + 6;
}

void _drawTreeNode(
  PdfDocumentContext ctx,
  PdfPageCanvas writer,
  Person person,
  Rect rect,
) {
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
      ..strokeWidth = person.isSelf ? 1.6 : 1.0,
  );

  final displayName = ctx.resolvePersonName(person);
  writer.drawAvatar(
    center: Offset(rect.center.dx, rect.top + 20),
    radius: 13.5,
    person: person,
    displayName: displayName,
  );

  final nameP = writer.layoutText(
    displayName,
    maxWidth: rect.width - 12,
    size: 9.2,
    weight: FontWeight.w700,
    color: palette.headingColor,
    align: TextAlign.center,
    maxLines: 2,
    lineHeight: 1.18,
  );
  final year = person.dateOfBirth == null ? '' : ' • ${person.dateOfBirth!.year}';
  final subP = writer.layoutText(
    '(${ctx.relationOf(person)})$year',
    maxWidth: rect.width - 12,
    size: 7.8,
    color: palette.mutedColor,
    align: TextAlign.center,
    maxLines: 1,
  );

  nameP.paint(writer.canvas, Offset(rect.left + 6, rect.top + 37));
  subP.paint(
    writer.canvas,
    Offset(rect.left + 6, math.min(rect.bottom - subP.height - 4, rect.top + 39 + nameP.height)),
  );
  nameP.dispose();
  subP.dispose();
}
