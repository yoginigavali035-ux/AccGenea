import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/admin_models.dart';
import '../repositories/admin_repository.dart';
import '../state/auth_controller.dart';
import '../widgets/common.dart';
import 'admin_hierarchy_graph_screen.dart';

enum _BlockedFilter { all, hierarchies, users }

/// Admin screen listing all blocked family hierarchies and blocked user
/// accounts supported by the existing `/api/admin/*` endpoints, with search,
/// type filter, graph inspection, confirmation dialogs, and unblock actions.
class AdminBlockedItemsScreen extends StatefulWidget {
  const AdminBlockedItemsScreen({
    super.key,
    this.initialHierarchies = const [],
    this.initialUsers = const [],
    this.onChanged,
  });

  final List<AdminHierarchy> initialHierarchies;
  final List<AdminUser> initialUsers;
  final VoidCallback? onChanged;

  @override
  State<AdminBlockedItemsScreen> createState() =>
      _AdminBlockedItemsScreenState();
}

class _AdminBlockedItemsScreenState extends State<AdminBlockedItemsScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  _BlockedFilter _filter = _BlockedFilter.all;

  List<AdminHierarchy> _hierarchies = const [];
  List<AdminUser> _users = const [];
  bool _loading = false;
  bool _mutating = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _hierarchies = widget.initialHierarchies;
    _users = widget.initialUsers;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _load(verifySession: true),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load({bool verifySession = true}) async {
    if (!mounted) return;
    final auth = context.read<AuthController>();
    final repo = context.read<AdminRepository>();

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      if (verifySession) {
        await auth.refresh();
        if (!mounted) return;
      }
      if (auth.status != AuthStatus.signedIn || !(auth.user?.isAdmin ?? false)) {
        setState(() {
          _loading = false;
          _hierarchies = const [];
          _users = const [];
          _error = 'Administrator privileges are required.';
        });
        return;
      }

      final results = await Future.wait([
        repo.listHierarchies(),
        repo.listUsers(),
      ]);
      if (!mounted) return;
      setState(() {
        _hierarchies = results[0] as List<AdminHierarchy>;
        _users = results[1] as List<AdminUser>;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.message;
      });
    }
  }

  List<AdminHierarchy> get _blockedHierarchies => [
    for (final h in _hierarchies)
      if (h.isBlocked) h,
  ];

  List<AdminUser> get _blockedUsers => [
    for (final u in _users)
      if (u.isBlocked) u,
  ];

  Future<void> _confirmUnblockHierarchy(AdminHierarchy hierarchy) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Unblock Hierarchy'),
        content: Text(
          'Unblock "${hierarchy.displayName}" and restore access for its users?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Brand.emerald,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Unblock'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final repo = context.read<AdminRepository>();
    setState(() => _mutating = true);
    try {
      final affected = await repo.setHierarchyBlocked(hierarchy.id, false);
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '${hierarchy.displayName} unblocked ($affected user accounts updated).',
          ),
        ),
      );
      widget.onChanged?.call();
      await _load(verifySession: false);
    } on ApiException catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _mutating = false);
    }
  }

  Future<void> _confirmUnblockUser(AdminUser user) async {
    if (user.isAdmin) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Unblock User'),
        content: Text(
          'Restore account access for ${user.primaryContact} (${user.displayName})?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Brand.emerald,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Unblock'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final repo = context.read<AdminRepository>();
    setState(() => _mutating = true);
    try {
      await repo.setUserBlocked(user.id, false);
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('${user.primaryContact} unblocked.')),
      );
      widget.onChanged?.call();
      await _load(verifySession: false);
    } on ApiException catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _mutating = false);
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

    final l10n = AppLocalizations.of(context);
    final q = _query.trim().toLowerCase();
    final blockedHierarchies = _blockedHierarchies;
    final blockedUsers = _blockedUsers;
    final totalBlocked = blockedHierarchies.length + blockedUsers.length;

    final filteredHierarchies = [
      if (_filter != _BlockedFilter.users)
        for (final h in blockedHierarchies)
          if (q.isEmpty ||
              [
                h.displayName,
                h.name,
                h.kul,
                h.gotra,
                h.location,
                h.createdBy?.email,
              ].any((v) => v != null && v.toLowerCase().contains(q)))
            h,
    ];
    final filteredUsers = [
      if (_filter != _BlockedFilter.hierarchies)
        for (final u in blockedUsers)
          if (q.isEmpty ||
              [
                u.displayName,
                u.email,
                u.mobileE164,
                u.tree?.displayName,
              ].any((v) => v != null && v.toLowerCase().contains(q)))
            u,
    ];

    final hasVisible =
        filteredHierarchies.isNotEmpty || filteredUsers.isNotEmpty;

    return Scaffold(
      backgroundColor: Brand.ivory,
      appBar: AppBar(
        backgroundColor: Brand.tealDeep,
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Blocked Items',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: Brand.headingFont,
                fontFamilyFallback: Brand.fontFallbacks,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Text(
              '$totalBlocked ${totalBlocked == 1 ? 'blocked item' : 'blocked items'}',
              style: const TextStyle(
                fontSize: 11.5,
                color: Brand.goldBright,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.refresh,
            onPressed: _loading ? null : () => _load(verifySession: true),
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_mutating || _loading)
            const LinearProgressIndicator(
              minHeight: 2.5,
              color: Brand.emerald,
              backgroundColor: Brand.mintSoft,
            ),
          Expanded(
            child: RefreshIndicator(
              color: Brand.emerald,
              onRefresh: () => _load(verifySession: true),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                children: [
                  if (_error != null)
                    ErrorBanner(
                      _error,
                      onRetry: () => _load(verifySession: true),
                    ),
                  if (totalBlocked > 0) ...[
                    TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _query = v),
                      decoration: InputDecoration(
                        hintText: 'Search blocked hierarchies or users...',
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Brand.tealDeep,
                        ),
                        suffixIcon: _query.isEmpty
                            ? null
                            : IconButton(
                                tooltip: l10n.clearSearch,
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                              ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final (idx, item) in [
                            (_BlockedFilter.all, 'All ($totalBlocked)'),
                            (
                              _BlockedFilter.hierarchies,
                              'Hierarchies (${blockedHierarchies.length})',
                            ),
                            (
                              _BlockedFilter.users,
                              'Users (${blockedUsers.length})',
                            ),
                          ].indexed) ...[
                            if (idx > 0) const SizedBox(width: 8),
                            ChoiceChip(
                              label: Text(item.$2),
                              selected: _filter == item.$1,
                              selectedColor: Brand.emerald,
                              backgroundColor: Colors.white,
                              side: BorderSide(
                                color: _filter == item.$1
                                    ? Brand.emerald
                                    : Brand.mintBorder,
                              ),
                              labelStyle: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: _filter == item.$1
                                    ? Colors.white
                                    : Brand.tealDeep,
                              ),
                              showCheckmark: false,
                              onSelected: (_) =>
                                  setState(() => _filter = item.$1),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (!hasVisible)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 36,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Brand.mintBorder),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            totalBlocked == 0
                                ? Icons.verified_user_outlined
                                : Icons.search_off_rounded,
                            size: 40,
                            color: totalBlocked == 0
                                ? Brand.emerald
                                : Brand.slate500,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            totalBlocked == 0
                                ? 'No blocked items found'
                                : 'No blocked items match your filter',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Brand.navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            totalBlocked == 0
                                ? 'All family hierarchies and user accounts are currently active.'
                                : 'Try clearing your search query or filter selection.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Brand.slate600,
                            ),
                          ),
                        ],
                      ),
                    )
                  else ...[
                    for (final hierarchy in filteredHierarchies)
                      _BlockedHierarchyCard(
                        hierarchy: hierarchy,
                        busy: _mutating,
                        onViewGraph: () => openScreen(
                          context,
                          AdminHierarchyGraphScreen(
                            hierarchyId: hierarchy.id,
                            initialHierarchy: hierarchy,
                            onHierarchyStatusChanged: () {
                              widget.onChanged?.call();
                              _load(verifySession: false);
                            },
                          ),
                        ),
                        onUnblock: () => _confirmUnblockHierarchy(hierarchy),
                      ),
                    for (final user in filteredUsers)
                      _BlockedUserCard(
                        user: user,
                        busy: _mutating,
                        onUnblock: user.isAdmin
                            ? null
                            : () => _confirmUnblockUser(user),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlockedHierarchyCard extends StatelessWidget {
  const _BlockedHierarchyCard({
    required this.hierarchy,
    required this.busy,
    required this.onViewGraph,
    required this.onUnblock,
  });

  final AdminHierarchy hierarchy;
  final bool busy;
  final VoidCallback onViewGraph;
  final VoidCallback onUnblock;

  @override
  Widget build(BuildContext context) {
    final location = hierarchy.location;
    final creator = hierarchy.createdBy?.displayContact ?? '';

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFFCA5A5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _TypeChip(
                        label: 'Family Hierarchy',
                        icon: Icons.account_tree_outlined,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        hierarchy.displayName,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: Brand.navy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        location.isEmpty ? 'No location' : location,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Brand.slate600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const _BlockedBadge(),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _InfoPill('${hierarchy.memberCount} members'),
                _InfoPill('${hierarchy.generationCount} gen'),
                _InfoPill('${hierarchy.userCount} users'),
                if (hierarchy.kul.trim().isNotEmpty)
                  _InfoPill('Kul: ${hierarchy.kul.trim()}', gold: true),
                if (hierarchy.gotra.trim().isNotEmpty)
                  _InfoPill('Gotra: ${hierarchy.gotra.trim()}', gold: true),
              ],
            ),
            if (creator.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'By: $creator',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11.5, color: Brand.slate500),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onViewGraph,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      backgroundColor: Brand.emeraldLight,
                      foregroundColor: Brand.tealDeep,
                      side: const BorderSide(color: Brand.mintBorder),
                    ),
                    icon: const Icon(Icons.account_tree_outlined, size: 17),
                    label: const Text('View Graph'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: busy ? null : onUnblock,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      backgroundColor: Brand.emerald,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.lock_open_rounded, size: 17),
                    label: const Text('Unblock Hierarchy'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BlockedUserCard extends StatelessWidget {
  const _BlockedUserCard({
    required this.user,
    required this.busy,
    required this.onUnblock,
  });

  final AdminUser user;
  final bool busy;
  final VoidCallback? onUnblock;

  @override
  Widget build(BuildContext context) {
    final treeName = user.tree?.displayName ?? 'None';
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFFCA5A5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _TypeChip(
                        label: 'User Account',
                        icon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        user.displayName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Brand.navy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        user.primaryContact,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Brand.slate600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const _BlockedBadge(),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _InfoPill('Role: ${user.role.toUpperCase()}'),
                _InfoPill('Tree: $treeName'),
              ],
            ),
            if (onUnblock != null) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: busy ? null : onUnblock,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 42),
                  backgroundColor: Brand.emerald,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.lock_open_rounded, size: 17),
                label: const Text('Unblock User'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Brand.ivoryWarm,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Brand.mintBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Brand.tealDeep),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Brand.tealDeep,
            ),
          ),
        ],
      ),
    );
  }
}

class _BlockedBadge extends StatelessWidget {
  const _BlockedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'Blocked',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: Color(0xFFB91C1C),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill(this.text, {this.gold = false});

  final String text;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: gold ? Brand.goldLight : Brand.ivoryWarm,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: gold ? Brand.goldBorder : Brand.slate200),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: gold ? Brand.amberDark : Brand.navy,
        ),
      ),
    );
  }
}
