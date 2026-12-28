import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/admin_models.dart';
import '../models/person.dart';
import '../repositories/admin_repository.dart';
import '../state/auth_controller.dart';
import '../state/tree_layout_controller.dart';
import '../widgets/admin_member_details_sheet.dart';
import '../widgets/common.dart';
import '../widgets/tree_layout.dart';
import '../widgets/tree_view.dart';

/// Interactive Family Tree graph view for administrators inspecting a specific
/// family hierarchy via `GET /api/admin/hierarchies/:id/graph`.
class AdminHierarchyGraphScreen extends StatefulWidget {
  const AdminHierarchyGraphScreen({
    super.key,
    required this.hierarchyId,
    this.initialHierarchy,
    this.onHierarchyStatusChanged,
  });

  final String hierarchyId;
  final AdminHierarchy? initialHierarchy;
  final VoidCallback? onHierarchyStatusChanged;

  @override
  State<AdminHierarchyGraphScreen> createState() =>
      _AdminHierarchyGraphScreenState();
}

class _AdminHierarchyGraphScreenState extends State<AdminHierarchyGraphScreen> {
  AdminHierarchyGraph? _graph;
  bool _loading = true;
  bool _mutating = false;
  String? _error;
  String? _selectedPersonId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted) return;
    final auth = context.read<AuthController>();
    if (auth.status != AuthStatus.signedIn || !(auth.user?.isAdmin ?? false)) {
      setState(() {
        _loading = false;
        _error = 'Administrator access required.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await context
          .read<AdminRepository>()
          .getHierarchyGraph(widget.hierarchyId);
      if (!mounted) return;
      final normalizedPeople = resolveMissingGenerations(result.people);
      setState(() {
        _graph = AdminHierarchyGraph(
          tree: result.tree,
          people: normalizedPeople,
        );
        _loading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.isForbidden) {
        try {
          await auth.refresh();
        } on ApiException {
          // Keep current error message if refresh fails.
        }
      }
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.message;
      });
    }
  }

  Future<void> _toggleBlock(AdminHierarchy hierarchy) async {
    final nextBlocked = !hierarchy.isBlocked;
    final actionLabel = nextBlocked ? 'Block Hierarchy' : 'Unblock Hierarchy';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(actionLabel),
        content: Text(
          nextBlocked
              ? 'Block "${hierarchy.displayName}"? All user accounts in this '
                    'hierarchy will lose access until unblocked.'
              : 'Unblock "${hierarchy.displayName}" and restore access for '
                    'its users?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: nextBlocked
                  ? const Color(0xFFC81E1E)
                  : Brand.emerald,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(nextBlocked ? 'Block' : 'Unblock'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final repo = context.read<AdminRepository>();
    setState(() => _mutating = true);
    try {
      final affected = await repo.setHierarchyBlocked(hierarchy.id, nextBlocked);
      if (!mounted) return;
      widget.onHierarchyStatusChanged?.call();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '${hierarchy.displayName} ${nextBlocked ? 'blocked' : 'unblocked'} '
            '($affected user accounts updated).',
          ),
        ),
      );
      await _load();
    } on ApiException catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _mutating = false);
    }
  }

  Future<void> _openPersonDetails(Person person) async {
    final people = _graph?.people ?? const <Person>[];
    setState(() => _selectedPersonId = person.id);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Brand.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (_) => AdminMemberDetailsSheet(
        initialPerson: person,
        people: people,
        hierarchy: _graph?.tree ?? widget.initialHierarchy,
        onPersonSelected: (nextId) {
          if (mounted) setState(() => _selectedPersonId = nextId);
        },
      ),
    );
    if (mounted) {
      setState(() => _selectedPersonId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    if (auth.status != AuthStatus.signedIn || !(auth.user?.isAdmin ?? false)) {
      return Scaffold(
        backgroundColor: Brand.ivory,
        appBar: AppBar(title: const Text('Access Denied')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Administrator privileges are required to view this page.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final hierarchy = _graph?.tree ?? widget.initialHierarchy;
    final people = _graph?.people ?? const <Person>[];
    final title = hierarchy?.displayName.isNotEmpty == true
        ? hierarchy!.displayName
        : 'Family Hierarchy Graph';

    return Scaffold(
      backgroundColor: Brand.ivory,
      appBar: AppBar(
        backgroundColor: Brand.tealDeep,
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: Brand.headingFont,
                fontFamilyFallback: Brand.fontFallbacks,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            if (!_loading && _graph != null)
              Text(
                '${people.length} ${people.length == 1 ? 'member' : 'members'}'
                '${hierarchy?.isBlocked == true ? ' · Blocked' : ' · Active'}',
                style: TextStyle(
                  fontSize: 11.5,
                  color: hierarchy?.isBlocked == true
                      ? const Color(0xFFFCA5A5)
                      : Brand.goldBright,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
        actions: [
          if (hierarchy != null)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: TextButton.icon(
                onPressed: _mutating ? null : () => _toggleBlock(hierarchy),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: hierarchy.isBlocked
                      ? Brand.emerald
                      : const Color(0xFFC81E1E),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: Icon(
                  hierarchy.isBlocked
                      ? Icons.lock_open_rounded
                      : Icons.block_rounded,
                  size: 15,
                ),
                label: Text(
                  hierarchy.isBlocked ? 'Unblock' : 'Block',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          IconButton(
            tooltip: AppLocalizations.of(context).refresh,
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
          if (_mutating || (_loading && _graph != null))
            const LinearProgressIndicator(
              minHeight: 2.5,
              color: Brand.emerald,
              backgroundColor: Brand.mintSoft,
            ),
          if (hierarchy?.isBlocked == true)
            Container(
              width: double.infinity,
              color: const Color(0xFFFEF2F2),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: const Row(
                children: [
                  Icon(
                    Icons.block_rounded,
                    size: 16,
                    color: Color(0xFFB91C1C),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This family hierarchy is currently blocked.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFB91C1C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _loading && _graph == null
                ? const Center(child: CircularProgressIndicator())
                : _error != null && _graph == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: ErrorBanner(_error, onRetry: _load),
                    ),
                  )
                : TreeView(
                    allPeople: people,
                    people: people,
                    currentUserPersonId: auth.user?.rootPersonId ?? '',
                    selectedPersonId: _selectedPersonId,
                    onSelect: _openPersonDetails,
                    onRefresh: _load,
                    layoutScope: TreeLayoutScope.admin,
                  ),
          ),
        ],
      ),
      ),
    );
  }
}
