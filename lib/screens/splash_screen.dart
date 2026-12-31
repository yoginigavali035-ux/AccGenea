import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/brand_art.dart';

/// Shown while the saved session is restored, matching Android's warm-ivory
/// launch theme so startup feels like a single continuous screen.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.onIntroDone});

  final VoidCallback? onIntroDone;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _splashIvory = Color(0xFFFDF8F0);

  bool _logoRequested = false;
  bool _firstFrameDeferred = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_logoRequested) return;
    _logoRequested = true;
    // Hold the native launch frame until the VanshVaat logo image is decoded so
    // there is never a blank flash between native launch and Flutter UI.
    _firstFrameDeferred = true;
    WidgetsBinding.instance.deferFirstFrame();
    _showWhenLogoIsReady();
  }

  Future<void> _showWhenLogoIsReady() async {
    await precacheImage(
      AppLogo.imageFor(context, _logoSize(MediaQuery.sizeOf(context))),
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

  static double _logoSize(Size screen) =>
      math.min(screen.width * 0.62, screen.height * 0.44).clamp(150.0, 280.0);

  @override
  void dispose() {
    _allowFirstFrame();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logoSize = _logoSize(MediaQuery.sizeOf(context));
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: _splashIvory,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _splashIvory,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: AppLogo(size: logoSize),
          ),
        ),
      ),
    );
  }
}
