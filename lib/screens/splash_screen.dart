import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_brand.dart';
import '../core/theme.dart';
import '../widgets/brand_art.dart';

/// Shown while the saved session is checked. Android's launch screen
/// (LaunchView.kt) draws the same picture while Flutter starts, so the two look
/// like one screen: keep their sizes the same. [onIntroDone] is called when it
/// has been shown long enough.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.onIntroDone});

  final VoidCallback? onIntroDone;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  bool _logoRequested = false;
  bool _firstFrameDeferred = false;

  late final _controller =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 900),
      )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _allowFirstFrame();
          widget.onIntroDone?.call();
        }
      });

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_logoRequested) return;
    _logoRequested = true;
    // Android's launch screen stays until the logo can be drawn; otherwise the
    // logo would disappear for a moment while its image is decoded.
    _firstFrameDeferred = true;
    WidgetsBinding.instance.deferFirstFrame();
    _showWhenLogoIsReady();
  }

  Future<void> _showWhenLogoIsReady() async {
    await precacheImage(
      AppLogo.imageFor(context, _logoSize(MediaQuery.sizeOf(context))),
      context,
    );
    if (!mounted || !_firstFrameDeferred) return;
    _controller.forward(from: 0);
    _allowFirstFrame();
  }

  void _allowFirstFrame() {
    if (!_firstFrameDeferred) return;
    _firstFrameDeferred = false;
    WidgetsBinding.instance.allowFirstFrame();
  }

  /// Leaves room for the tagline on short, landscape screens.
  static double _logoSize(Size screen) =>
      math.min(screen.width * 0.68, screen.height * 0.5).clamp(120.0, 320.0);

  @override
  void dispose() {
    _allowFirstFrame();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logoSize = _logoSize(MediaQuery.sizeOf(context));
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Center(child: AppLogo(size: logoSize)),
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 28),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BrandTagline(size: 13.5),
                      SizedBox(height: 16),
                      SizedBox(
                        width: 72,
                        child: LinearProgressIndicator(
                          minHeight: 2.5,
                          color: Brand.gold,
                          backgroundColor: Brand.ivoryWarm,
                          semanticsLabel: AppBrand.name,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
