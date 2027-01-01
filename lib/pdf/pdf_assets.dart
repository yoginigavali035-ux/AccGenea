import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

import '../core/app_brand.dart';

/// Preloaded raster images used by PDF templates. Missing assets degrade to
/// `null` so unit tests without bundled fonts/artwork keep working cleanly.
class PdfAssets {
  const PdfAssets({
    this.logo,
    this.leafLeft,
    this.leafRight,
    this.familyIllustration,
    this.sectionDivider,
  });

  final ui.Image? logo;
  final ui.Image? leafLeft;
  final ui.Image? leafRight;
  final ui.Image? familyIllustration;
  final ui.Image? sectionDivider;

  static Future<PdfAssets> load() async {
    final results = await Future.wait([
      _tryLoad(AppBrand.treeEmblemAsset),
      _tryLoad('assets/images/leaf_left.png'),
      _tryLoad('assets/images/leaf_right.png'),
      _tryLoad('assets/images/family_illustration.png'),
      _tryLoad('assets/images/section_divider.png'),
    ]);
    final logo = results[0] ?? await _tryLoad(AppBrand.fallbackLogoAsset);
    return PdfAssets(
      logo: logo,
      leafLeft: results[1],
      leafRight: results[2],
      familyIllustration: results[3],
      sectionDivider: results[4],
    );
  }

  static Future<ui.Image?> _tryLoad(String assetPath) async {
    try {
      final data = await rootBundle.load(assetPath);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      codec.dispose();
      return frame.image;
    } catch (_) {
      return null;
    }
  }

  void dispose() {
    logo?.dispose();
    leafLeft?.dispose();
    leafRight?.dispose();
    familyIllustration?.dispose();
    sectionDivider?.dispose();
  }
}

const _grayscale = ColorFilter.matrix([
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0, 0, 0, 1, 0,
]);

/// Paints [image] into [dst], optionally desaturating for monochrome modes.
void paintPdfImage(
  ui.Canvas canvas,
  ui.Image? image,
  Rect dst, {
  bool desaturate = false,
  double opacity = 1.0,
}) {
  if (image == null) return;
  final src = Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
  final paint = ui.Paint()..filterQuality = FilterQuality.medium;
  if (opacity < 1.0) {
    paint.color = Color.fromRGBO(255, 255, 255, opacity);
  }
  if (desaturate) paint.colorFilter = _grayscale;
  canvas.drawImageRect(image, src, dst, paint);
}

/// Paints the tree emblem intact inside [dst] keeping original aspect ratio.
void paintPdfLogo(
  ui.Canvas canvas,
  ui.Image? logo,
  Rect dst, {
  bool desaturate = false,
}) {
  if (logo == null) return;
  final paint = ui.Paint()..filterQuality = ui.FilterQuality.medium;
  if (desaturate) paint.colorFilter = _grayscale;
  final bgPaint = ui.Paint()
    ..color = desaturate ? const Color(0xFFFFFFFF) : const Color(0xFFFEF8F1);
  final rrect = ui.RRect.fromRectAndRadius(
    dst,
    ui.Radius.circular(dst.width * 0.2),
  );
  final inner = dst.deflate(dst.width * 0.08);
  final imgAspect = logo.width / logo.height;
  final boxAspect = inner.width / inner.height;
  final double drawW;
  final double drawH;
  if (imgAspect > boxAspect) {
    drawW = inner.width;
    drawH = inner.width / imgAspect;
  } else {
    drawH = inner.height;
    drawW = inner.height * imgAspect;
  }
  final drawRect = Rect.fromCenter(
    center: inner.center,
    width: drawW,
    height: drawH,
  );
  canvas
    ..save()
    ..clipRRect(rrect)
    ..drawRect(dst, bgPaint)
    ..drawImageRect(
      logo,
      Rect.fromLTWH(0, 0, logo.width.toDouble(), logo.height.toDouble()),
      drawRect,
      paint,
    )
    ..restore();
}
