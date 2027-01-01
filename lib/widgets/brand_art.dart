import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_brand.dart';
import '../core/theme.dart';

const _images = 'assets/images';

/// Displays a branding image from `assets/images/branding/` according to the
/// selected language and [variant], keeping original proportions via
/// [BoxFit.contain] and falling back gracefully to [AppBrand.treeEmblemAsset].
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 44,
    this.framed = false,
    this.variant = BrandLogoVariant.emblem,
    this.languageCode,
  });

  /// Target bounding square dimension for the logo.
  final double size;

  /// Wraps the logo in a warm-ivory rounded badge with a champagne-gold border
  /// for dark teal headers.
  final bool framed;

  /// Which branding asset to select (`emblem`, `full`, `wordmark`, `auto`).
  final BrandLogoVariant variant;

  /// Optional explicit language override (defaults to active app locale).
  final String? languageCode;

  static LanguageBranding _resolveBranding(
    BuildContext context,
    String? languageCode,
  ) => languageCode != null
      ? AppBrand.forLanguageCode(languageCode)
      : AppBrand.of(context);

  static ImageProvider imageFor(
    BuildContext context,
    double size, {
    BrandLogoVariant variant = BrandLogoVariant.full,
    String? languageCode,
  }) {
    final branding = _resolveBranding(context, languageCode);
    final asset = branding.logoAssetFor(variant);
    final pixels = (size * MediaQuery.devicePixelRatioOf(context)).ceil();
    return ResizeImage(
      AssetImage(asset),
      width: math.max(1, math.min(pixels, AppBrand.logoFileSize.toInt())),
    );
  }

  Widget _buildImage(
    BuildContext context,
    LanguageBranding branding,
    double maxDim,
  ) {
    final primaryAsset = branding.logoAssetFor(variant);
    return Image(
      image: imageFor(
        context,
        maxDim,
        variant: variant,
        languageCode: languageCode,
      ),
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      semanticLabel: branding.appName,
      errorBuilder: (context, _, _) {
        if (primaryAsset != AppBrand.treeEmblemAsset) {
          return Image.asset(
            AppBrand.treeEmblemAsset,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.medium,
            semanticLabel: branding.appName,
            errorBuilder: (_, _, _) => Icon(
              Icons.park_rounded,
              size: maxDim * 0.65,
              color: Brand.emeraldDark,
            ),
          );
        }
        return Icon(
          Icons.park_rounded,
          size: maxDim * 0.65,
          color: Brand.emeraldDark,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final branding = _resolveBranding(context, languageCode);
    if (!framed) {
      final asset = branding.logoAssetFor(variant);
      final aspect = AppBrand.aspectRatioFor(asset);
      final width = aspect >= 1.0 ? size : size * aspect;
      final height = aspect >= 1.0 ? size / aspect : size;
      return SizedBox(
        width: width,
        height: height,
        child: _buildImage(context, branding, size),
      );
    }

    final pad = (size * 0.08).clamp(3.0, 9.0);
    final radius = (size * 0.24).clamp(10.0, 26.0);
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF8F1),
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
      child: _buildImage(context, branding, size - pad * 2),
    );
  }
}

/// Displays the localized app name cleanly, optionally rendering the dedicated
/// Marathi wordmark artwork when Marathi is active.
class LocalizedBrandName extends StatelessWidget {
  const LocalizedBrandName({
    super.key,
    this.fontSize = 22,
    this.color = Brand.tealDeep,
    this.useMarathiWordmark = false,
    this.wordmarkHeight = 42,
    this.textAlign = TextAlign.center,
    this.wordmarkOnLightSurface = true,
  });

  final double fontSize;
  final Color color;
  final bool useMarathiWordmark;
  final double wordmarkHeight;
  final TextAlign textAlign;
  final bool wordmarkOnLightSurface;

  @override
  Widget build(BuildContext context) {
    final branding = AppBrand.of(context);
    if (useMarathiWordmark && branding.isMarathi) {
      final wordmark = Image.asset(
        AppBrand.marathiWordmarkAsset,
        height: wordmarkHeight,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
        semanticLabel: branding.appName,
        errorBuilder: (_, _, _) => _textLabel(branding.appName),
      );
      if (wordmarkOnLightSurface) return wordmark;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFFEFAF4),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Brand.gold, width: 1.2),
        ),
        child: wordmark,
      );
    }
    return _textLabel(branding.appName);
  }

  Widget _textLabel(String name) => Text(
    name,
    textAlign: textAlign,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      fontFamily: Brand.headingFont,
      fontFamilyFallback: Brand.fontFallbacks,
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      color: color,
      height: 1.18,
    ),
  );
}

/// Language-aware brand tagline. Displays the Marathi tagline for Devanagari
/// locales and English tagline otherwise, avoiding untranslated Marathi text on
/// non-Devanagari locales.
class BrandTagline extends StatelessWidget {
  const BrandTagline({super.key, this.color = Brand.tealDeep, this.size = 14});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final branding = AppBrand.of(context);
    final text = branding.isDevanagari
        ? AppBrand.tagline
        : 'Preserving Families. Connecting Generations.';
    return Text(
      text,
      textAlign: TextAlign.center,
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
