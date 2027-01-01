import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_brand.dart';
import '../core/theme.dart';
import '../widgets/brand_art.dart';

/// Shown while the saved session is restored, matching Android's warm-ivory
/// launch screen and active UI language branding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.onIntroDone});

  final VoidCallback? onIntroDone;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _splashIvory = Color(0xFFFEF8F1);

  bool _logoRequested = false;
  bool _firstFrameDeferred = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_logoRequested) return;
    _logoRequested = true;
    // Hold the native launch frame until the active language logo asset is decoded.
    _firstFrameDeferred = true;
    WidgetsBinding.instance.deferFirstFrame();
    _showWhenLogoIsReady();
  }

  Future<void> _showWhenLogoIsReady() async {
    final screen = MediaQuery.sizeOf(context);
    final branding = AppBrand.of(context);
    await precacheImage(
      AppLogo.imageFor(
        context,
        _logoSize(screen, isDevanagari: branding.isDevanagari),
        variant: BrandLogoVariant.full,
      ),
      context,
    );
    if (!mounted) return;
    _allowFirstFrame();
    widget.onIntroDone?.call();
  }

  void _allowFirstFrame() {
    if (!_firstFrameDeferred) return;
    _firstFrameDeferred = false;
    WidgetsBinding.instance.allowFirstFrame();
  }

  static double _logoSize(Size screen, {required bool isDevanagari}) => isDevanagari
      ? math.min(screen.width * 0.62, screen.height * 0.44).clamp(150.0, 280.0)
      : math.min(screen.width * 0.64, screen.height * 0.36).clamp(150.0, 260.0);

  @override
  void dispose() {
    _allowFirstFrame();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final branding = AppBrand.of(context);
    final logoSize = _logoSize(
      MediaQuery.sizeOf(context),
      isDevanagari: branding.isDevanagari,
    );
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: _splashIvory,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _splashIvory,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppLogo(size: logoSize, variant: BrandLogoVariant.full),
                  if (!branding.isDevanagari) ...[
                    const SizedBox(height: 18),
                    LocalizedBrandName(
                      fontSize: 30,
                      color: Brand.tealDeep,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 56,
                      height: 3,
                      decoration: BoxDecoration(
                        color: Brand.gold,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Brand.mintSoft.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Brand.goldBorder),
                      ),
                      child: LocalizedBrandName(
                        fontSize: 15,
                        color: Brand.tealDeep,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
