import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_brand.dart';
import '../core/theme.dart';

const _images = 'assets/images';

/// The VanshVaat logo rendered intact with [BoxFit.contain] so neither the
/// tree artwork nor the "वंशवाट" wordmark is cropped or stretched. Set
/// [framed] on dark teal surfaces so the logo sits inside a warm-ivory badge
/// with a subtle champagne-gold border.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 44, this.framed = false});

  /// Width and height of the logo container.
  final double size;

  /// Adds a warm-ivory rounded badge with a champagne-gold border for dark
  /// headers.
  final bool framed;

  static ImageProvider imageFor(BuildContext context, double size) {
    final pixels = (size * MediaQuery.devicePixelRatioOf(context)).ceil();
    return ResizeImage(
      const AssetImage(AppBrand.logoAsset),
      width: math.max(1, math.min(pixels, AppBrand.logoFileSize.toInt())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final image = Image(
      image: imageFor(context, size),
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      semanticLabel: AppBrand.displayName,
    );
    if (!framed) {
      return SizedBox.square(dimension: size, child: image);
    }
    final pad = (size * 0.06).clamp(2.0, 8.0);
    final radius = (size * 0.24).clamp(10.0, 26.0);
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF8F0),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Brand.gold,
          width: size >= 100 ? 2.0 : 1.3,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: image,
    );
  }
}

/// "आपल्या कुटुंबाच्या पिढ्यानपिढ्यांचा प्रवास"
class BrandTagline extends StatelessWidget {
  const BrandTagline({super.key, this.color = Brand.tealDeep, this.size = 14});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    AppBrand.tagline,
    textAlign: TextAlign.center,
    textDirection: TextDirection.ltr,
    style: TextStyle(
      fontFamily: Brand.textFont,
      fontFamilyFallback: Brand.fontFallbacks,
      fontSize: size,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
      color: color,
      height: 1.35,
    ),
  );
}

/// A small picture from `assets/images`. Without a [label] it is decoration.
class AssetIcon extends StatelessWidget {
  const AssetIcon(
    this.name, {
    super.key,
    required this.width,
    double? height,
    this.color,
    this.label,
  }) : height = height ?? width;

  final String name;
  final double width;
  final double height;

  /// Draws only the dark lines of the picture, in this color.
  final Color? color;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final decodeWidth = math.max(
      1,
      (width * MediaQuery.devicePixelRatioOf(context)).ceil(),
    );
    final image = Image.asset(
      '$_images/$name.png',
      width: width,
      height: height,
      cacheWidth: decodeWidth,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      semanticLabel: label,
      excludeFromSemantics: label == null,
    );
    final color = this.color;
    if (color == null) return image;
    return ColorFiltered(
      // Opaque where the picture is opaque and dark, clear where it is white.
      colorFilter: ColorFilter.matrix([
        0, 0, 0, 0, color.r * 255, //
        0, 0, 0, 0, color.g * 255,
        0, 0, 0, 0, color.b * 255,
        0, -1.9, 0, 1.8 * color.a, 0,
      ]),
      child: image,
    );
  }
}

/// A leaf branch beside a title.
class LeafSprig extends StatelessWidget {
  const LeafSprig({super.key, this.right = false, this.size = 46});

  final bool right;
  final double size;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: 0.7,
    child: AssetIcon(right ? 'leaf_right' : 'leaf_left', width: size),
  );
}

/// The white crown inside `crown_icon.png`, without its orange button.
class CrownIcon extends StatelessWidget {
  const CrownIcon({super.key});

  @override
  Widget build(BuildContext context) => const ColorFiltered(
    // White holds blue, the orange around it holds none.
    colorFilter: ColorFilter.matrix([
      0, 0, 0, 0, 255, //
      0, 0, 0, 0, 255,
      0, 0, 0, 0, 255,
      0, 0, 1.6, 0, -130,
    ]),
    child: ClipRect(
      child: Align(
        alignment: Alignment(-0.1, -0.16),
        widthFactor: 0.45,
        heightFactor: 0.48,
        child: AssetIcon('crown_icon', width: 30, height: 21.4),
      ),
    ),
  );
}

/// Icon, title and subtitle at the top of a tab.
class ScreenTitle extends StatelessWidget {
  const ScreenTitle({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  /// Name of a picture in `assets/images`.
  final String icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      children: [
        const LeafSprig(),
        Expanded(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AssetIcon(icon, width: 38, height: 30),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: Brand.navy,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Brand.muted),
              ),
            ],
          ),
        ),
        const LeafSprig(right: true),
      ],
    ),
  );
}
