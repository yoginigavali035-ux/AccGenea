import 'package:flutter/material.dart';

/// Emerald, Deep Teal, Warm Ivory, and Champagne Gold palette for the mobile
/// Genealogy experience (Plus Jakarta Sans for text and Fraunces for headings).
abstract final class Brand {
  static const emerald = Color(0xFF07966E);
  static const emeraldDark = Color(0xFF067A5A);
  static const emeraldDeep = Color(0xFF065F4A);
  static const emeraldLight = Color(0xFFEFF8F3);
  static const mintBorder = Color(0xFFC7E9DC);
  static const mintSoft = Color(0xFFDCF2E8);

  static const teal = Color(0xFF0D9488);
  static const tealDeep = Color(0xFF064E46);
  static const tealDark = Color(0xFF0A5C52);

  static const ivory = Color(0xFFFAF8F1);
  static const ivoryWarm = Color(0xFFF5EFE2);

  static const gold = Color(0xFFD8AE55);
  static const goldLight = Color(0xFFFDF3DA);
  static const goldSoft = Color(0xFFFBE9BD);
  static const goldBorder = Color(0xFFE6CB8C);
  static const goldText = Color(0xFF8A6116);

  static const amberDark = Color(0xFF6B4A10);
  static const amberBorder = Color(0xFFF0DCAC);
  static const amberLight = Color(0xFFFFFBEB);

  static const slate50 = Color(0xFFF8FAFC);
  static const slate200 = Color(0xFFE2E8F0);
  static const slate300 = Color(0xFFCBD5E1);
  static const slate500 = Color(0xFF718078);
  static const slate600 = Color(0xFF718078);

  /// Secondary text; the same as [slate600].
  static const muted = slate600;
  static const slate900 = Color(0xFF0F172A);
  static const navy = Color(0xFF172B35);
  static const rose = Color(0xFFE11D48);
  static const sky = Color(0xFF0284C7);
  static const violet = Color(0xFF7C3AED);

  /// Gold text on the teal header and navigation bar.
  static const goldBright = Color(0xFFF3CF7A);
  static const youBadge = Color(0xFFC97A08);

  static const softGreen = Color(0xFFE5F3EA);
  static const cardShadow = [
    BoxShadow(color: Color(0x14064E46), blurRadius: 12, offset: Offset(0, 4)),
  ];

  static const textFont = 'PlusJakartaSans';
  static const headingFont = 'Fraunces';
  static const fontFallbacks = [
    'Noto Sans',
    'Noto Sans Devanagari',
    'Noto Sans Bengali',
    'Noto Sans Gujarati',
    'Noto Sans Tamil',
    'Noto Sans Telugu',
    'Noto Sans Kannada',
    'Noto Sans Malayalam',
    'Noto Sans Gurmukhi',
    'Noto Sans Oriya',
    'Noto Naskh Arabic',
    'Noto Sans Ol Chiki',
    'Noto Sans Meetei Mayek',
    'sans-serif',
  ];

  static const headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [tealDeep, Color(0xFF05433C)],
  );

  static const emeraldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [emeraldDark, emerald],
  );
}

ThemeData buildTheme() {
  final colors = ColorScheme.fromSeed(seedColor: Brand.emerald).copyWith(
    primary: Brand.emerald,
    onPrimary: Colors.white,
    secondary: Brand.tealDark,
    onSecondary: Colors.white,
    primaryContainer: Brand.emerald,
    onPrimaryContainer: Colors.white,
    secondaryContainer: Brand.mintSoft,
    onSecondaryContainer: Brand.emeraldDeep,
    tertiary: Brand.gold,
    onTertiary: Brand.navy,
    surface: Colors.white,
    onSurface: Brand.navy,
    onSurfaceVariant: Brand.slate600,
    outline: Brand.slate300,
    outlineVariant: Brand.mintBorder,
    error: const Color(0xFFB91C1C),
    errorContainer: const Color(0xFFFEF2F2),
    onErrorContainer: const Color(0xFFB91C1C),
    surfaceTint: Colors.transparent,
  );
  final rounded = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(14),
  );
  const buttonText = TextStyle(
    fontFamily: Brand.textFont,
    fontFamilyFallback: Brand.fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  return ThemeData(
    colorScheme: colors,
    fontFamily: Brand.textFont,
    fontFamilyFallback: Brand.fontFallbacks,
    scaffoldBackgroundColor: Brand.ivory,
    appBarTheme: const AppBarTheme(
      backgroundColor: Brand.tealDeep,
      foregroundColor: Colors.white,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        fontFamily: Brand.headingFont,
        fontFamilyFallback: Brand.fontFallbacks,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: border(Brand.slate300),
      enabledBorder: border(const Color(0xFFD5E5DC)),
      focusedBorder: border(Brand.emerald, 2),
      errorBorder: border(colors.error),
      focusedErrorBorder: border(colors.error, 2),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: rounded,
        minimumSize: const Size(64, 48),
        textStyle: buttonText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: rounded,
        minimumSize: const Size(64, 48),
        foregroundColor: Brand.tealDeep,
        side: const BorderSide(color: Brand.mintBorder),
        textStyle: buttonText,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Brand.emerald,
      foregroundColor: Colors.white,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Brand.tealDeep,
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      insetPadding: EdgeInsets.fromLTRB(16, 0, 16, 78),
    ),
  );
}
