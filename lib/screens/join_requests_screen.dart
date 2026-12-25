import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/json.dart';
import '../l10n/app_localizations.dart';
import '../models/join_request.dart';
import '../state/tree_controller.dart';
import '../widgets/common.dart';

class JoinRequestsScreen extends StatefulWidget {
  const JoinRequestsScreen({super.key});

  @override
  State<JoinRequestsScreen> createState() => _JoinRequestsScreenState();
}

class _JoinRequestsScreenState extends State<JoinRequestsScreen> {
  bool _busy = false;
  String? _error;

  Future<void> _review(
    Future<void> Function(String) action,
    String id,
    String done,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final tree = context.read<TreeController>();
    setState(() {
      _busy = true;
      _error = null;
    });
    String? error;
    try {
      await action(id);
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } on ApiException catch (e) {
      error = e.message;
      // It may already have been reviewed on the website.
      await tree.load();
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
    final tree = context.watch<TreeController>();
    final requests = tree.joinRequests;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.joinRequestsTitle)),
      body: RefreshIndicator(
        onRefresh: tree.load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: pagePadding(context),
          children: [
            ErrorBanner(_error),
            ErrorBanner(tree.joinRequestsError, onRetry: tree.load),
            if (requests.isEmpty && tree.joinRequestsError == null)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  l10n.noPendingRequests,
                  textAlign: TextAlign.center,
                ),
              ),
            for (final request in requests) _card(context, tree, request),
          ],
        ),
      ),
    );
  }

  Widget _card(
    BuildContext context,
    TreeController tree,
    JoinRequestItem request,
  ) {
    final l10n = AppLocalizations.of(context);
    return SectionCard(
      title: request.requesterEmail,
      children: [
        Text(
          request.isTreeJoin
              ? l10n.wantsToJoinTree(localizedText(context, request.personName))
              : l10n.wantsToClaimRecord(
                  localizedText(context, request.personName),
                ),
        ),
        if (request.createdAt != null)
          Text(l10n.sentOnDate('${formatDateOnly(request.createdAt!.toLocal())}')),
        const SizedBox(height: 12),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _busy
                    ? null
                    : () => _review(
                        tree.reject,
                        request.id,
                        l10n.requestRejected,
                      ),
                child: Text(l10n.reject),
              ),
            ),
            Expanded(
              child: FilledButton(
                onPressed: _busy
                    ? null
                    : () => _review(
                        tree.approve,
                        request.id,
                        l10n.requestApproved,
                      ),
                child: Text(l10n.approve),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
