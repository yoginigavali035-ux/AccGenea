import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';

const privacyPolicyUrl = 'https://acczite.in/privacy-policy';
const accountDeletionUrl = 'https://acczite.in/account-deletion';
const supportEmail = 'support@bizunite.in';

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
            onPressed: () => _requestDeletion(context, email!),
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

/// The server has no deletion endpoint, so the request goes by email.
Future<void> _requestDeletion(BuildContext context, String email) async {
  final l10n = AppLocalizations.of(context);
  final send = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      scrollable: true,
      title: Text(l10n.deleteAccount),
      content: Text(l10n.deleteAccountBody(supportEmail)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.webPage),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFC81E1E),
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.sendRequest),
        ),
      ],
    ),
  );
  if (send == null || !context.mounted) return;
  if (!send) {
    await _open(
      context,
      Uri.parse(accountDeletionUrl),
      l10n.couldNotOpen(accountDeletionUrl),
    );
    return;
  }
  // Written in English, for the support team. Encoded by hand because
  // Uri.queryParameters writes spaces as "+", which mail apps show.
  final subject = Uri.encodeComponent('AccGenea account deletion request');
  final body = Uri.encodeComponent(
    'Please delete my AccGenea account and its data.\n\nAccount email: $email\n',
  );
  await _open(
    context,
    Uri.parse('mailto:$supportEmail?subject=$subject&body=$body'),
    l10n.couldNotOpen(supportEmail),
  );
}
