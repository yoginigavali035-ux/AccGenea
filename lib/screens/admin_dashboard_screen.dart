import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_brand.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/admin_models.dart';
import '../repositories/admin_repository.dart';
import '../state/auth_controller.dart';
import '../widgets/brand_art.dart';
import '../widgets/common.dart';
import 'admin_blocked_items_screen.dart';
import 'admin_hierarchy_graph_screen.dart';
import 'admin_total_members_screen.dart';

enum _AdminTab { hierarchies, users }

enum _HierarchyFilter { all, active, blocked }

enum _UserFilter { all, active, blocked, admin }

/// Mobile-first Admin Control Panel matching AccGenea's web admin capabilities
/// using the existing `/api/admin/*` endpoints.
class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  _AdminTab _tab = _AdminTab.hierarchies;
  _HierarchyFilter _hierarchyFilter = _HierarchyFilter.all;
  _UserFilter _userFilter = _UserFilter.all;

  final _hierarchySearchController = TextEditingController();
  final _userSearchController = TextEditingController();
  final _scrollController = ScrollController();
  final _tabSectionKey = GlobalKey();
  String _hierarchyQuery = '';
  String _userQuery = '';

  List<AdminHierarchy> _hierarchies = const [];
  List<AdminUser> _users = const [];
  bool _loading = true;
  bool _mutating = false;
  bool _navigating = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _hierarchySearchController.dispose();
    _userSearchController.dispose();
    _scrollController.dispose();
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
      if (e.isForbidden) {
        try {
          await auth.refresh();
        } on ApiException {
          // Keep the original server error on screen.
        }
      }
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.message;
      });
    }
  }

  Future<void> _confirmAndLogout() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.signOutConfirmTitle),
        content: Text(l10n.signOutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC81E1E),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context.read<AuthController>().logout();
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _toggleHierarchyBlock(AdminHierarchy hierarchy) async {
    final nextBlocked = !hierarchy.isBlocked;
    final actionLabel = nextBlocked ? 'Block Hierarchy' : 'Unblock Hierarchy';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(actionLabel),
        content: Text(
          nextBlocked
              ? 'Block "${hierarchy.displayName}"? All user accounts in this '
                    'hierarchy will be blocked until unblocked.'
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
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '${hierarchy.displayName} ${nextBlocked ? 'blocked' : 'unblocked'} '
            '($affected user accounts updated).',
          ),
        ),
      );
      await _load(verifySession: false);
    } on ApiException catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _mutating = false);
    }
  }

  Future<void> _toggleUserBlock(AdminUser user) async {
    if (user.isAdmin) return;
    final nextBlocked = !user.isBlocked;
    final actionLabel = nextBlocked ? 'Block User' : 'Unblock User';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(actionLabel),
        content: Text(
          nextBlocked
              ? 'Block ${user.primaryContact} (${user.displayName}) from '
                    'signing in?'
              : 'Restore account access for ${user.primaryContact} '
                    '(${user.displayName})?',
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
      await repo.setUserBlocked(user.id, nextBlocked);
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '${user.primaryContact} ${nextBlocked ? 'blocked' : 'unblocked'}.',
          ),
        ),
      );
      await _load(verifySession: false);
    } on ApiException catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _mutating = false);
    }
  }

  Future<void> _openPasswordTools(AdminUser user) async {
    final updated = await showDialog<String>(
      context: context,
      builder: (_) => _AdminPasswordToolsDialog(
        user: user,
        repository: context.read<AdminRepository>(),
      ),
    );
    if (updated != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$updated (${user.primaryContact})')),
      );
      await _load(verifySession: false);
    }
  }

  void _openGraph(AdminHierarchy hierarchy) {
    if (_navigating) return;
    _navigating = true;
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    Navigator.of(context)
        .push<void>(
          MaterialPageRoute<void>(
            builder: (_) => AdminHierarchyGraphScreen(
              hierarchyId: hierarchy.id,
              initialHierarchy: hierarchy,
              onHierarchyStatusChanged: () => _load(verifySession: false),
            ),
          ),
        )
        .whenComplete(() {
          if (mounted) _navigating = false;
        });
  }

  void _focusDashboardSection(_AdminTab tab) {
    setState(() {
      _tab = tab;
      if (tab == _AdminTab.hierarchies) {
        _hierarchyFilter = _HierarchyFilter.all;
      } else {
        _userFilter = _UserFilter.all;
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _tabSectionKey.currentContext;
      if (target != null && mounted) {
        Scrollable.ensureVisible(
          target,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          alignment: 0.25,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
      }
    });
  }

  Future<void> _openTotalMembers() async {
    if (_navigating) return;
    _navigating = true;
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => AdminTotalMembersScreen(
            initialHierarchies: _hierarchies,
            onHierarchyStatusChanged: () => _load(verifySession: false),
          ),
        ),
      );
    } finally {
      _navigating = false;
    }
  }

  Future<void> _openBlockedItems() async {
    if (_navigating) return;
    _navigating = true;
    var dirty = false;
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => AdminBlockedItemsScreen(
            initialHierarchies: _hierarchies,
            initialUsers: _users,
            onChanged: () => dirty = true,
          ),
        ),
      );
    } finally {
      _navigating = false;
    }
    if (dirty && mounted) {
      await _load(verifySession: false);
    }
  }

  void _openUserDetails(AdminUser user) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Brand.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (_) => _AdminUserDetailsSheet(
        user: user,
        onPasswordTools: () {
          Navigator.of(context).pop();
          _openPasswordTools(user);
        },
        onToggleBlock: user.isAdmin
            ? null
            : () {
                Navigator.of(context).pop();
                _toggleUserBlock(user);
              },
      ),
    );
  }

  List<AdminHierarchy> get _filteredHierarchies {
    final q = _hierarchyQuery.trim().toLowerCase();
    return [
      for (final h in _hierarchies)
        if ((_hierarchyFilter != _HierarchyFilter.active || !h.isBlocked) &&
            (_hierarchyFilter != _HierarchyFilter.blocked || h.isBlocked) &&
            (q.isEmpty ||
                [
                  h.name,
                  h.kul,
                  h.gotra,
                  h.district,
                  h.taluka,
                  h.nativeVillage,
                  h.createdBy?.email,
                  h.createdBy?.mobileE164,
                  h.createdBy?.name,
                ].any((v) => v != null && v.toLowerCase().contains(q))))
          h,
    ];
  }

  List<AdminUser> get _filteredUsers {
    final q = _userQuery.trim().toLowerCase();
    return [
      for (final u in _users)
        if ((_userFilter != _UserFilter.active || !u.isBlocked) &&
            (_userFilter != _UserFilter.blocked || u.isBlocked) &&
            (_userFilter != _UserFilter.admin || u.isAdmin) &&
            (q.isEmpty ||
                [
                  u.name,
                  u.email,
                  u.mobileE164,
                  u.role,
                  u.tree?.name,
                  u.tree?.kul,
                ].any((v) => v != null && v.toLowerCase().contains(q))))
          u,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    if (auth.status != AuthStatus.signedIn || !(auth.user?.isAdmin ?? false)) {
      return const Scaffold(
        backgroundColor: Brand.ivory,
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Administrator privileges are required.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final totalMembers = _hierarchies.fold<int>(
      0,
      (sum, h) => sum + h.memberCount,
    );
    final blockedTotal =
        _hierarchies.where((h) => h.isBlocked).length +
        _users.where((u) => u.isBlocked).length;

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Brand.ivory,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Brand.ivory,
        body: Column(
          children: [
            _AdminHeader(
              adminEmail: auth.user?.email ?? '',
              loading: _loading,
              onRefresh: () => _load(verifySession: true),
              onSignOut: _confirmAndLogout,
            ),
            if (_mutating || (_loading && _hierarchies.isNotEmpty))
              const LinearProgressIndicator(
                minHeight: 2.5,
                color: Brand.emerald,
                backgroundColor: Brand.mintSoft,
              ),
            Expanded(
              child: _loading && _hierarchies.isEmpty && _users.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null && _hierarchies.isEmpty && _users.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: ErrorBanner(
                          _error,
                          onRetry: () => _load(verifySession: true),
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      color: Brand.emerald,
                      onRefresh: () => _load(verifySession: true),
                      child: ListView(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                        children: [
                          if (_error != null)
                            ErrorBanner(
                              _error,
                              onRetry: () => _load(verifySession: true),
                            ),
                          _StatsGrid(
                            hierarchiesCount: _hierarchies.length,
                            totalMembers: totalMembers,
                            usersCount: _users.length,
                            blockedCount: blockedTotal,
                            onTapHierarchies: () =>
                                _focusDashboardSection(_AdminTab.hierarchies),
                            onTapTotalMembers: _openTotalMembers,
                            onTapUsers: () =>
                                _focusDashboardSection(_AdminTab.users),
                            onTapBlocked: _openBlockedItems,
                          ),
                          const SizedBox(height: 14),
                          _AdminTabBar(
                            key: _tabSectionKey,
                            selected: _tab,
                            hierarchiesCount: _hierarchies.length,
                            usersCount: _users.length,
                            onSelected: (next) => setState(() => _tab = next),
                          ),
                          const SizedBox(height: 12),
                          if (_tab == _AdminTab.hierarchies)
                            ..._buildHierarchiesSection()
                          else
                            ..._buildUsersSection(),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildHierarchiesSection() {
    final items = _filteredHierarchies;
    return [
      _SearchField(
        controller: _hierarchySearchController,
        hintText: 'Search family, kul, gotra, village...',
        query: _hierarchyQuery,
        onChanged: (q) => setState(() => _hierarchyQuery = q),
        onClear: () {
          _hierarchySearchController.clear();
          setState(() => _hierarchyQuery = '');
        },
      ),
      const SizedBox(height: 10),
      _FilterChipsRow< _HierarchyFilter >(
        selected: _hierarchyFilter,
        options: const [
          (_HierarchyFilter.all, 'All'),
          (_HierarchyFilter.active, 'Active'),
          (_HierarchyFilter.blocked, 'Blocked'),
        ],
        onSelected: (f) => setState(() => _hierarchyFilter = f),
      ),
      const SizedBox(height: 12),
      if (items.isEmpty)
        const _EmptyAdminCard(
          icon: Icons.account_tree_outlined,
          message: 'No hierarchies found.',
        )
      else
        for (final hierarchy in items)
          _HierarchyCard(
            hierarchy: hierarchy,
            busy: _mutating,
            onViewGraph: () => _openGraph(hierarchy),
            onToggleBlock: () => _toggleHierarchyBlock(hierarchy),
          ),
    ];
  }

  List<Widget> _buildUsersSection() {
    final items = _filteredUsers;
    return [
      _SearchField(
        controller: _userSearchController,
        hintText: 'Search by name, email, WhatsApp, or family...',
        query: _userQuery,
        onChanged: (q) => setState(() => _userQuery = q),
        onClear: () {
          _userSearchController.clear();
          setState(() => _userQuery = '');
        },
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: _FilterChipsRow<_UserFilter>(
              selected: _userFilter,
              options: const [
                (_UserFilter.all, 'All'),
                (_UserFilter.active, 'Active'),
                (_UserFilter.blocked, 'Blocked'),
                (_UserFilter.admin, 'Admin'),
              ],
              onSelected: (f) => setState(() => _userFilter = f),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${items.length}/${_users.length}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Brand.slate500,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      if (items.isEmpty)
        const _EmptyAdminCard(
          icon: Icons.people_outline_rounded,
          message: 'No matching users found.',
        )
      else
        for (final user in items)
          _UserCard(
            user: user,
            busy: _mutating,
            onInspect: () => _openUserDetails(user),
            onPasswordTools: () => _openPasswordTools(user),
            onToggleBlock: user.isAdmin ? null : () => _toggleUserBlock(user),
          ),
    ];
  }
}

class _AdminHeader extends StatelessWidget {
  const _AdminHeader({
    required this.adminEmail,
    required this.loading,
    required this.onRefresh,
    required this.onSignOut,
  });

  final String adminEmail;
  final bool loading;
  final VoidCallback onRefresh;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final topPadding = MediaQuery.paddingOf(context).top;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Container(
        padding: EdgeInsets.fromLTRB(14, topPadding + 10, 10, 12),
      decoration: const BoxDecoration(
        gradient: Brand.headerGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            color: Color(0x28064E46),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const AppLogo(size: 40, framed: true, variant: BrandLogoVariant.emblem),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.admin_panel_settings_rounded,
                      size: 16,
                      color: Brand.goldBright,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        'Admin Control Panel',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: Brand.headingFont,
                          fontFamilyFallback: Brand.fontFallbacks,
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  adminEmail.isNotEmpty
                      ? '${AppBrand.of(context).appName} · $adminEmail'
                      : 'Manage hierarchies, graphs & users',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Brand.goldBright,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.refresh,
            onPressed: loading ? null : onRefresh,
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
          TextButton.icon(
            onPressed: onSignOut,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.white.withValues(alpha: 0.14),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            icon: const Icon(Icons.logout_rounded, size: 16),
            label: Text(
              l10n.signOut,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({
    required this.hierarchiesCount,
    required this.totalMembers,
    required this.usersCount,
    required this.blockedCount,
    required this.onTapHierarchies,
    required this.onTapTotalMembers,
    required this.onTapUsers,
    required this.onTapBlocked,
  });

  final int hierarchiesCount;
  final int totalMembers;
  final int usersCount;
  final int blockedCount;
  final VoidCallback onTapHierarchies;
  final VoidCallback onTapTotalMembers;
  final VoidCallback onTapUsers;
  final VoidCallback onTapBlocked;

  @override
  Widget build(BuildContext context) {
    final cards = [
      (
        label: 'Family Hierarchies',
        value: '$hierarchiesCount',
        icon: Icons.account_tree_rounded,
        accent: Brand.emeraldDark,
        iconBg: Brand.softGreen,
        valueColor: Brand.navy,
        borderColor: Brand.mintBorder,
        onTap: onTapHierarchies,
      ),
      (
        label: 'Total Tree Members',
        value: '$totalMembers',
        icon: Icons.groups_rounded,
        accent: Brand.tealDeep,
        iconBg: Brand.mintSoft,
        valueColor: Brand.emeraldDeep,
        borderColor: Brand.mintBorder,
        onTap: onTapTotalMembers,
      ),
      (
        label: 'Registered Users',
        value: '$usersCount',
        icon: Icons.person_rounded,
        accent: const Color(0xFF4338CA),
        iconBg: const Color(0xFFEEF2FF),
        valueColor: const Color(0xFF3730A3),
        borderColor: Brand.mintBorder,
        onTap: onTapUsers,
      ),
      (
        label: 'Blocked Items',
        value: '$blockedCount',
        icon: Icons.block_rounded,
        accent: const Color(0xFFB91C1C),
        iconBg: const Color(0xFFFEE2E2),
        valueColor: blockedCount > 0 ? const Color(0xFFB91C1C) : Brand.navy,
        borderColor: blockedCount > 0
            ? const Color(0xFFFCA5A5)
            : Brand.mintBorder,
        onTap: onTapBlocked,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final textScale = MediaQuery.textScalerOf(context).scale(12) / 12;
        final width = constraints.maxWidth;
        final singleColumn = width < 296 || (width < 360 && textScale >= 1.55);
        final fourColumn = width >= 660 && textScale <= 1.35;

        if (fourColumn) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (idx, card) in cards.indexed) ...[
                  if (idx > 0) const SizedBox(width: 10),
                  Expanded(child: _StatCard(data: card)),
                ],
              ],
            ),
          );
        }

        if (singleColumn) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (idx, card) in cards.indexed) ...[
                if (idx > 0) const SizedBox(height: 10),
                _StatCard(data: card, horizontal: true),
              ],
            ],
          );
        }

        return Column(
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _StatCard(data: cards[0])),
                  const SizedBox(width: 10),
                  Expanded(child: _StatCard(data: cards[1])),
                ],
              ),
            ),
            const SizedBox(height: 10),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _StatCard(data: cards[2])),
                  const SizedBox(width: 10),
                  Expanded(child: _StatCard(data: cards[3])),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatefulWidget {
  const _StatCard({required this.data, this.horizontal = false});

  final ({
    String label,
    String value,
    IconData icon,
    Color accent,
    Color iconBg,
    Color valueColor,
    Color borderColor,
    VoidCallback onTap,
  }) data;
  final bool horizontal;

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final iconBadge = Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: data.iconBg,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(data.icon, size: 19, color: data.accent),
    );
    final chevron = Icon(
      Icons.chevron_right_rounded,
      size: 18,
      color: data.accent.withValues(alpha: 0.72),
    );

    return Semantics(
      button: true,
      container: true,
      excludeSemantics: true,
      label: '${data.label}: ${data.value}',
      onTap: data.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutCubic,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: Brand.cardShadow,
          ),
          child: Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: data.borderColor),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: data.onTap,
              onHighlightChanged: (v) {
                if (_pressed != v) setState(() => _pressed = v);
              },
              splashColor: data.accent.withValues(alpha: 0.12),
              highlightColor: data.accent.withValues(alpha: 0.06),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: widget.horizontal
                    ? Row(
                        children: [
                          iconBadge,
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              data.label,
                              softWrap: true,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: Brand.navy,
                                height: 1.25,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            data.value,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: data.valueColor,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          chevron,
                        ],
                      )
                    : Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(top: 0, right: 0, child: chevron),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              iconBadge,
                              const SizedBox(height: 8),
                              Text(
                                data.label,
                                textAlign: TextAlign.center,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Brand.navy,
                                  height: 1.25,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                data.value,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                  color: data.valueColor,
                                  height: 1.1,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminTabBar extends StatelessWidget {
  const _AdminTabBar({
    super.key,
    required this.selected,
    required this.hierarchiesCount,
    required this.usersCount,
    required this.onSelected,
  });

  final _AdminTab selected;
  final int hierarchiesCount;
  final int usersCount;
  final ValueChanged<_AdminTab> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Brand.mintSoft.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Brand.mintBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabPill(
              icon: Icons.account_tree_rounded,
              label: 'Hierarchies ($hierarchiesCount)',
              selected: selected == _AdminTab.hierarchies,
              onTap: () => onSelected(_AdminTab.hierarchies),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _TabPill(
              icon: Icons.people_alt_rounded,
              label: 'All Users ($usersCount)',
              selected: selected == _AdminTab.users,
              onTap: () => onSelected(_AdminTab.users),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.tealDeep : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? Brand.goldBright : Brand.tealDeep,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : Brand.tealDeep,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.hintText,
    required this.query,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String hintText;
  final String query;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search_rounded, color: Brand.tealDeep),
        suffixIcon: query.isEmpty
            ? null
            : IconButton(
                tooltip: AppLocalizations.of(context).clearSearch,
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: onClear,
              ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      ),
    );
  }
}

class _FilterChipsRow<T> extends StatelessWidget {
  const _FilterChipsRow({
    required this.selected,
    required this.options,
    required this.onSelected,
  });

  final T selected;
  final List<(T, String)> options;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final (idx, item) in options.indexed) ...[
            if (idx > 0) const SizedBox(width: 8),
            ChoiceChip(
              label: Text(item.$2),
              selected: selected == item.$1,
              selectedColor: Brand.emerald,
              backgroundColor: Colors.white,
              side: BorderSide(
                color: selected == item.$1 ? Brand.emerald : Brand.mintBorder,
              ),
              labelStyle: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: selected == item.$1 ? Colors.white : Brand.tealDeep,
              ),
              showCheckmark: false,
              onSelected: (_) => onSelected(item.$1),
            ),
          ],
        ],
      ),
    );
  }
}

class _HierarchyCard extends StatelessWidget {
  const _HierarchyCard({
    required this.hierarchy,
    required this.busy,
    required this.onViewGraph,
    required this.onToggleBlock,
  });

  final AdminHierarchy hierarchy;
  final bool busy;
  final VoidCallback onViewGraph;
  final VoidCallback onToggleBlock;

  @override
  Widget build(BuildContext context) {
    final blocked = hierarchy.isBlocked;
    final location = hierarchy.location;
    final creator = hierarchy.createdBy?.displayContact ?? '';

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: blocked ? const Color(0xFFFCA5A5) : Brand.mintBorder,
        ),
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
                      Text(
                        hierarchy.displayName,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: Brand.navy,
                        ),
                      ),
                      const SizedBox(height: 3),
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
                _StatusBadge(
                  label: blocked ? 'Blocked' : 'Active',
                  blocked: blocked,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _MetaPill('${hierarchy.memberCount} members'),
                _MetaPill('${hierarchy.generationCount} gen'),
                _MetaPill('${hierarchy.userCount} users'),
                if (hierarchy.kul.trim().isNotEmpty)
                  _MetaPill('Kul: ${hierarchy.kul.trim()}', gold: true),
                if (hierarchy.gotra.trim().isNotEmpty)
                  _MetaPill('Gotra: ${hierarchy.gotra.trim()}', gold: true),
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
                    onPressed: busy ? null : onToggleBlock,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      backgroundColor: blocked
                          ? Brand.emerald
                          : const Color(0xFFC81E1E),
                      foregroundColor: Colors.white,
                    ),
                    icon: Icon(
                      blocked ? Icons.lock_open_rounded : Icons.block_rounded,
                      size: 17,
                    ),
                    label: Text(
                      blocked ? 'Unblock Hierarchy' : 'Block Hierarchy',
                    ),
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

class _UserCard extends StatelessWidget {
  const _UserCard({
    required this.user,
    required this.busy,
    required this.onInspect,
    required this.onPasswordTools,
    required this.onToggleBlock,
  });

  final AdminUser user;
  final bool busy;
  final VoidCallback onInspect;
  final VoidCallback onPasswordTools;
  final VoidCallback? onToggleBlock;

  @override
  Widget build(BuildContext context) {
    final blocked = user.isBlocked;
    final treeName = user.tree?.displayName ?? 'None';

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: blocked ? const Color(0xFFFCA5A5) : Brand.mintBorder,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onInspect,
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
                      if (user.email.isNotEmpty && user.mobileE164.isNotEmpty)
                        Text(
                          user.mobileE164,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Brand.slate500,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _StatusBadge(
                      label: blocked ? 'Blocked' : 'Active',
                      blocked: blocked,
                    ),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: user.isAdmin
                            ? Brand.goldSoft
                            : Brand.ivoryWarm,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: user.isAdmin
                              ? Brand.goldBorder
                              : Brand.slate200,
                        ),
                      ),
                      child: Text(
                        user.role.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: user.isAdmin ? Brand.amberDark : Brand.slate600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _MetaPill('Tree: $treeName'),
                _MetaPill(
                  user.hasPassword ? 'Password: Set' : 'Password: Not set',
                  gold: !user.hasPassword,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: busy ? null : onPasswordTools,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 40),
                      foregroundColor: Brand.tealDeep,
                      side: const BorderSide(color: Brand.mintBorder),
                    ),
                    icon: const Icon(Icons.key_rounded, size: 16),
                    label: const Text('Password'),
                  ),
                ),
                if (onToggleBlock != null) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: busy ? null : onToggleBlock,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        backgroundColor: blocked
                            ? Brand.emerald
                            : const Color(0xFFC81E1E),
                        foregroundColor: Colors.white,
                      ),
                      icon: Icon(
                        blocked
                            ? Icons.lock_open_rounded
                            : Icons.block_rounded,
                        size: 16,
                      ),
                      label: Text(blocked ? 'Unblock' : 'Block'),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _AdminPasswordToolsDialog extends StatefulWidget {
  const _AdminPasswordToolsDialog({
    required this.user,
    required this.repository,
  });

  final AdminUser user;
  final AdminRepository repository;

  @override
  State<_AdminPasswordToolsDialog> createState() =>
      _AdminPasswordToolsDialogState();
}

class _AdminPasswordToolsDialogState extends State<_AdminPasswordToolsDialog> {
  final _checkController = TextEditingController();
  final _newController = TextEditingController();
  bool _busy = false;
  String? _checkFeedback;
  String? _error;

  @override
  void dispose() {
    _checkController.dispose();
    _newController.dispose();
    super.dispose();
  }

  Future<void> _verifyPassword() async {
    final pwd = _checkController.text;
    if (pwd.isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _checkFeedback = null;
      _error = null;
    });
    try {
      final res = await widget.repository.checkUserPassword(
        widget.user.id,
        pwd,
      );
      if (!mounted) return;
      setState(() {
        _checkFeedback = !res.hasPassword
            ? 'This user has no password set yet.'
            : (res.matches
                  ? 'Password matches.'
                  : 'Password does not match.');
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setPassword() async {
    final next = _newController.text;
    if (next.length < 6) {
      setState(() => _error = 'Password must be at least 6 characters.');
      return;
    }
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final msg = await widget.repository.setUserPassword(
        widget.user.id,
        next,
      );
      if (mounted) Navigator.of(context).pop(msg);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('User Password Tools'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.user.primaryContact,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Brand.slate500,
              ),
            ),
            const SizedBox(height: 12),
            if (_error != null) ErrorBanner(_error),
            const Text(
              'Check / Verify Password',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Brand.navy,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _checkController,
                    decoration: const InputDecoration(
                      hintText: 'Enter password to verify',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _busy ? null : _verifyPassword,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 44),
                    backgroundColor: Brand.tealDeep,
                  ),
                  child: const Text('Check'),
                ),
              ],
            ),
            if (_checkFeedback != null) ...[
              const SizedBox(height: 6),
              Text(
                _checkFeedback!,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Brand.emeraldDeep,
                ),
              ),
            ],
            const Divider(height: 24),
            const Text(
              'Set / Reset Password',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Brand.navy,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _newController,
              decoration: const InputDecoration(
                hintText: 'New password (min 6 chars)',
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: _busy ? null : _setPassword,
              child: const Text('Update Password'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(AppLocalizations.of(context).close),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.blocked});

  final String label;
  final bool blocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: blocked ? const Color(0xFFFEE2E2) : Brand.softGreen,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: blocked ? const Color(0xFFB91C1C) : Brand.emeraldDeep,
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill(this.text, {this.gold = false});

  final String text;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: gold ? Brand.goldLight : Brand.ivoryWarm,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: gold ? Brand.goldBorder : Brand.slate200,
        ),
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

class _EmptyAdminCard extends StatelessWidget {
  const _EmptyAdminCard({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Brand.mintBorder),
      ),
      child: Column(
        children: [
          Icon(icon, size: 36, color: Brand.slate500),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Brand.slate600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminUserDetailsSheet extends StatelessWidget {
  const _AdminUserDetailsSheet({
    required this.user,
    required this.onPasswordTools,
    this.onToggleBlock,
  });

  final AdminUser user;
  final VoidCallback onPasswordTools;
  final VoidCallback? onToggleBlock;

  @override
  Widget build(BuildContext context) {
    final blocked = user.isBlocked;
    final treeName = user.tree?.displayName ?? 'None';

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.80,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(18, 14, 10, 14),
            decoration: const BoxDecoration(gradient: Brand.headerGradient),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white.withValues(alpha: 0.16),
                  child: const Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.displayName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: Brand.headingFont,
                          fontFamilyFallback: Brand.fontFallbacks,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${user.role.toUpperCase()} · ${blocked ? 'Blocked' : 'Active'}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: blocked
                              ? const Color(0xFFFCA5A5)
                              : Brand.goldBright,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: AppLocalizations.of(context).close,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ],
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionCard(
                    title: 'Account Details',
                    children: [
                      _detailRow('User ID', user.id),
                      _detailRow('Name', user.displayName),
                      if (user.email.isNotEmpty)
                        _detailRow('Email', user.email),
                      if (user.mobileE164.isNotEmpty)
                        _detailRow('WhatsApp / Mobile', user.mobileE164),
                      _detailRow('Role', user.role.toUpperCase()),
                      _detailRow('Status', blocked ? 'Blocked' : 'Active'),
                      _detailRow('Family Hierarchy', treeName),
                      if (user.tree != null && user.tree!.kul.trim().isNotEmpty)
                        _detailRow('Kul', user.tree!.kul.trim()),
                      _detailRow(
                        'Password',
                        user.hasPassword ? 'Set' : 'Not set',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onPasswordTools,
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 44),
                            foregroundColor: Brand.tealDeep,
                            side: const BorderSide(color: Brand.mintBorder),
                          ),
                          icon: const Icon(Icons.key_rounded, size: 17),
                          label: const Text('Password Tools'),
                        ),
                      ),
                      if (onToggleBlock != null) ...[
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: onToggleBlock,
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(0, 44),
                              backgroundColor: blocked
                                  ? Brand.emerald
                                  : const Color(0xFFC81E1E),
                              foregroundColor: Colors.white,
                            ),
                            icon: Icon(
                              blocked
                                  ? Icons.lock_open_rounded
                                  : Icons.block_rounded,
                              size: 17,
                            ),
                            label: Text(blocked ? 'Unblock User' : 'Block User'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Brand.slate500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: Brand.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
