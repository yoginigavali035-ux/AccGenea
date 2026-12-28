import 'dart:ui';

import '../core/theme.dart';

/// Available Vanshavali document layouts.
enum VanshavaliPdfFormat {
  treeDiagram,
  letterhead,
  cardLayout,
  familySummary,
  lineByLine,
}

/// Print output color modes.
enum PdfColorMode {
  color,
  blackAndWhite,
  grayscale,
}

/// User-chosen configuration for generating, previewing, saving, printing, or
/// sharing a Vanshavali PDF.
class VanshavaliExportOptions {
  const VanshavaliExportOptions({
    this.format = VanshavaliPdfFormat.treeDiagram,
    this.colorMode = PdfColorMode.color,
  });

  final VanshavaliPdfFormat format;
  final PdfColorMode colorMode;

  VanshavaliExportOptions copyWith({
    VanshavaliPdfFormat? format,
    PdfColorMode? colorMode,
  }) => VanshavaliExportOptions(
    format: format ?? this.format,
    colorMode: colorMode ?? this.colorMode,
  );
}

/// Theme colors and rendering flags resolved for each [PdfColorMode].
class PdfPalette {
  const PdfPalette({
    required this.mode,
    required this.pageBackground,
    required this.cardBackground,
    required this.selfCardBackground,
    required this.headerFill,
    required this.headerText,
    required this.headerSubtext,
    required this.headerAccent,
    required this.headingColor,
    required this.textColor,
    required this.mutedColor,
    required this.borderColor,
    required this.selfBorderColor,
    required this.bannerFill,
    required this.bannerBorder,
    required this.bannerText,
    required this.pillFill,
    required this.pillText,
    required this.connectorColor,
    required this.spouseColor,
    required this.dividerColor,
    required this.tableHeaderFill,
    required this.tableHeaderText,
    required this.tableAltRowFill,
    required this.avatarMaleTop,
    required this.avatarMaleBottom,
    required this.avatarFemaleTop,
    required this.avatarFemaleBottom,
    required this.avatarOtherTop,
    required this.avatarOtherBottom,
    required this.avatarBorder,
    required this.useFilledBanner,
    required this.drawDecorations,
    required this.desaturateArtwork,
  });

  factory PdfPalette.fromMode(PdfColorMode mode, {bool whitePagePreferred = false}) {
    switch (mode) {
      case PdfColorMode.color:
        return PdfPalette(
          mode: mode,
          pageBackground: whitePagePreferred ? const Color(0xFFFFFFFF) : Brand.ivory,
          cardBackground: const Color(0xFFFFFFFF),
          selfCardBackground: Brand.emeraldLight,
          headerFill: Brand.tealDeep,
          headerText: const Color(0xFFFFFFFF),
          headerSubtext: const Color(0xFFE2F1EC),
          headerAccent: Brand.gold,
          headingColor: Brand.tealDeep,
          textColor: Brand.navy,
          mutedColor: Brand.muted,
          borderColor: Brand.mintBorder,
          selfBorderColor: Brand.emerald,
          bannerFill: Brand.tealDeep,
          bannerBorder: Brand.gold,
          bannerText: const Color(0xFFFFFFFF),
          pillFill: Brand.goldLight,
          pillText: Brand.amberDark,
          connectorColor: Brand.emerald,
          spouseColor: Brand.gold,
          dividerColor: Brand.goldBorder,
          tableHeaderFill: Brand.tealDeep,
          tableHeaderText: const Color(0xFFFFFFFF),
          tableAltRowFill: const Color(0xFFF6FBF8),
          avatarMaleTop: const Color(0xFF3E8E84),
          avatarMaleBottom: const Color(0xFF0B5A52),
          avatarFemaleTop: const Color(0xFFD98A6C),
          avatarFemaleBottom: const Color(0xFFA94F5C),
          avatarOtherTop: const Color(0xFF9AA8A0),
          avatarOtherBottom: const Color(0xFF66756D),
          avatarBorder: Brand.gold,
          useFilledBanner: true,
          drawDecorations: true,
          desaturateArtwork: false,
        );

      case PdfColorMode.blackAndWhite:
        // Printer-friendly ink-saving layout: pure white background, black text,
        // crisp thin borders, no heavy dark fills or decorative shading.
        return const PdfPalette(
          mode: PdfColorMode.blackAndWhite,
          pageBackground: Color(0xFFFFFFFF),
          cardBackground: Color(0xFFFFFFFF),
          selfCardBackground: Color(0xFFFFFFFF),
          headerFill: Color(0xFFFFFFFF),
          headerText: Color(0xFF000000),
          headerSubtext: Color(0xFF1F2937),
          headerAccent: Color(0xFF000000),
          headingColor: Color(0xFF000000),
          textColor: Color(0xFF000000),
          mutedColor: Color(0xFF374151),
          borderColor: Color(0xFF4B5563),
          selfBorderColor: Color(0xFF000000),
          bannerFill: Color(0xFFFFFFFF),
          bannerBorder: Color(0xFF000000),
          bannerText: Color(0xFF000000),
          pillFill: Color(0xFFFFFFFF),
          pillText: Color(0xFF000000),
          connectorColor: Color(0xFF000000),
          spouseColor: Color(0xFF374151),
          dividerColor: Color(0xFF6B7280),
          tableHeaderFill: Color(0xFFFFFFFF),
          tableHeaderText: Color(0xFF000000),
          tableAltRowFill: Color(0xFFFFFFFF),
          avatarMaleTop: Color(0xFFFFFFFF),
          avatarMaleBottom: Color(0xFFFFFFFF),
          avatarFemaleTop: Color(0xFFFFFFFF),
          avatarFemaleBottom: Color(0xFFFFFFFF),
          avatarOtherTop: Color(0xFFFFFFFF),
          avatarOtherBottom: Color(0xFFFFFFFF),
          avatarBorder: Color(0xFF000000),
          useFilledBanner: false,
          drawDecorations: false,
          desaturateArtwork: true,
        );

      case PdfColorMode.grayscale:
        return const PdfPalette(
          mode: PdfColorMode.grayscale,
          pageBackground: Color(0xFFFFFFFF),
          cardBackground: Color(0xFFFFFFFF),
          selfCardBackground: Color(0xFFF3F4F6),
          headerFill: Color(0xFF1F2937),
          headerText: Color(0xFFFFFFFF),
          headerSubtext: Color(0xFFE5E7EB),
          headerAccent: Color(0xFF9CA3AF),
          headingColor: Color(0xFF111827),
          textColor: Color(0xFF1F2937),
          mutedColor: Color(0xFF4B5563),
          borderColor: Color(0xFFD1D5DB),
          selfBorderColor: Color(0xFF374151),
          bannerFill: Color(0xFF374151),
          bannerBorder: Color(0xFF6B7280),
          bannerText: Color(0xFFFFFFFF),
          pillFill: Color(0xFFE5E7EB),
          pillText: Color(0xFF1F2937),
          connectorColor: Color(0xFF374151),
          spouseColor: Color(0xFF6B7280),
          dividerColor: Color(0xFFD1D5DB),
          tableHeaderFill: Color(0xFF374151),
          tableHeaderText: Color(0xFFFFFFFF),
          tableAltRowFill: Color(0xFFF9FAFB),
          avatarMaleTop: Color(0xFF6B7280),
          avatarMaleBottom: Color(0xFF374151),
          avatarFemaleTop: Color(0xFF9CA3AF),
          avatarFemaleBottom: Color(0xFF4B5563),
          avatarOtherTop: Color(0xFFD1D5DB),
          avatarOtherBottom: Color(0xFF6B7280),
          avatarBorder: Color(0xFF374151),
          useFilledBanner: true,
          drawDecorations: true,
          desaturateArtwork: true,
        );
    }
  }

  final PdfColorMode mode;
  final Color pageBackground;
  final Color cardBackground;
  final Color selfCardBackground;
  final Color headerFill;
  final Color headerText;
  final Color headerSubtext;
  final Color headerAccent;
  final Color headingColor;
  final Color textColor;
  final Color mutedColor;
  final Color borderColor;
  final Color selfBorderColor;
  final Color bannerFill;
  final Color bannerBorder;
  final Color bannerText;
  final Color pillFill;
  final Color pillText;
  final Color connectorColor;
  final Color spouseColor;
  final Color dividerColor;
  final Color tableHeaderFill;
  final Color tableHeaderText;
  final Color tableAltRowFill;
  final Color avatarMaleTop;
  final Color avatarMaleBottom;
  final Color avatarFemaleTop;
  final Color avatarFemaleBottom;
  final Color avatarOtherTop;
  final Color avatarOtherBottom;
  final Color avatarBorder;

  /// False in Black & White mode so banners render as clean outlines instead of
  /// large dark ink blocks.
  final bool useFilledBanner;

  /// False in Black & White mode to omit decorative leaf/wave fills.
  final bool drawDecorations;

  /// True in Grayscale and Black & White modes.
  final bool desaturateArtwork;
}
