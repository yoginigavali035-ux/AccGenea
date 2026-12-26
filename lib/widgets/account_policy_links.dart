import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/api_exception.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../state/auth_controller.dart';

const privacyPolicyUrl = 'https://genealogy.acczite.com/privacy-policy';

/// Test seam for the links below.
@visibleForTesting
Future<bool> Function(Uri uri)? debugPolicyLauncherOverride;

/// "Privacy policy" and, for a signed-in user, "Delete account". Google Play
/// requires both to be reachable inside the app.
class AccountPolicyLinks extends StatelessWidget {
  const AccountPolicyLinks({super.key, this.email});

  /// The signed-in user's email. Without it only the privacy policy is shown.
  final String? email;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = TextButton.styleFrom(
      foregroundColor: Brand.tealDeep,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      textStyle: const TextStyle(
        fontFamily: 'PlusJakartaSans',
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        TextButton(
          style: style,
          onPressed: () => _open(
            context,
            Uri.parse(privacyPolicyUrl),
            l10n.couldNotOpen(privacyPolicyUrl),
          ),
          child: Text(l10n.privacyPolicy),
        ),
        if (email != null)
          TextButton(
            style: style,
            onPressed: () => _confirmDeletion(context, email!),
            child: Text(l10n.deleteAccount),
          ),
      ],
    );
  }
}

Future<void> _open(BuildContext context, Uri uri, String failure) async {
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened =
        await (debugPolicyLauncherOverride?.call(uri) ??
            launchUrl(uri, mode: LaunchMode.externalApplication));
  } on Exception {
    opened = false;
  }
  if (!opened) messenger.showSnackBar(SnackBar(content: Text(failure)));
}

Future<void> _confirmDeletion(BuildContext context, String email) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context).accountDeleted;
  final deleted = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _DeleteAccountDialog(email: email),
  );
  if (deleted == true) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog({required this.email});

  final String email;

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  bool _busy = false;
  String? _error;

  Future<void> _delete() async {
    final auth = context.read<AuthController>();
    final navigator = Navigator.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await auth.deleteAccount();
    } on ApiException catch (e) {
      // An expired session closes this dialog and shows the sign-in screen.
      if (!mounted || e.isUnauthorized) return;
      setState(() {
        _busy = false;
        _error = e.message;
      });
      return;
    }
    if (mounted) navigator.pop(true);
    // Also closes the account menu, before the sign-in screen takes over.
    await auth.endDeletedSession();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const red = Color(0xFFC81E1E);
    return PopScope(
      canPop: !_busy,
      child: AlertDialog(
        scrollable: true,
        title: Text(l10n.deleteAccount),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.email,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(l10n.deleteAccountBody),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: red)),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: _busy ? null : () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: red,
              foregroundColor: Colors.white,
            ),
            onPressed: _busy ? null : _delete,
            child: _busy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.deleteAccount),
          ),
        ],
      ),
    );
  }
}
