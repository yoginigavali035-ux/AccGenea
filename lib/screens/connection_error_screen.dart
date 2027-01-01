import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_brand.dart';
import '../l10n/app_localizations.dart';
import '../repositories/system_repository.dart';
import '../state/auth_controller.dart';
import '../widgets/brand_art.dart';
import '../widgets/common.dart';

/// Shown when a saved session exists but could not be checked.
class ConnectionErrorScreen extends StatefulWidget {
  const ConnectionErrorScreen({super.key});

  @override
  State<ConnectionErrorScreen> createState() => _ConnectionErrorScreenState();
}

class _ConnectionErrorScreenState extends State<ConnectionErrorScreen> {
  bool _busy = false;
  String? _error;

  /// Waits for the server to be up before checking the session again.
  Future<void> _retry() async {
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context);
    final auth = context.read<AuthController>();
    String? error;
    try {
      if (await context.read<SystemRepository>().isHealthy()) {
        await auth.restore();
      } else {
        error = l10n.serverNotReady;
      }
    } on ApiException catch (e) {
      error = e.message;
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppLogo(size: 160, variant: BrandLogoVariant.emblem),
              const SizedBox(height: 12),
              const LocalizedBrandName(fontSize: 24),
              const SizedBox(height: 20),
              const Icon(Icons.cloud_off, size: 40),
              const SizedBox(height: 16),
              ErrorBanner(_error ?? context.watch<AuthController>().error),
              BusyButton(
                label: l10n.tryAgain,
                busy: _busy,
                onPressed: _retry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
