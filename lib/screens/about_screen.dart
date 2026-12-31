import 'package:flutter/material.dart';

import '../core/app_brand.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/brand_art.dart';
import '../widgets/common.dart';

/// The complete logo with the product's name and tagline.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          MaterialLocalizations.of(context).aboutListTileTitle(l10n.appName),
        ),
      ),
      body: ListView(
        padding: pagePadding(context),
        children: [
          const SizedBox(height: 12),
          Center(
            child: LayoutBuilder(
              builder: (context, constraints) =>
                  AppLogo(size: (constraints.maxWidth * 0.72).clamp(160.0, 260.0)),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            AppBrand.displayName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: Brand.headingFont,
              fontFamilyFallback: Brand.fontFallbacks,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Brand.tealDeep,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.productIdentity,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
              color: Brand.goldText,
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Image.asset(
              'assets/images/section_divider.png',
              height: 18,
              excludeFromSemantics: true,
            ),
          ),
          const SizedBox(height: 12),
          const BrandTagline(),
        ],
      ),
    );
  }
}
