import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/admin_models.dart';
import '../models/person.dart';
import '../repositories/admin_repository.dart';
import '../state/auth_controller.dart';
import '../widgets/admin_member_details_sheet.dart';
import '../widgets/common.dart';
import '../widgets/tree_layout.dart';
import 'admin_hierarchy_graph_screen.dart';

/// Combined member record tying a deduplicated [Person] to their owning
/// [AdminHierarchy] and resolved hierarchy member list for relationship
/// inspection.
class AdminMemberEntry {
  const AdminMemberEntry({
    required this.person,
    required this.hierarchy,
    required this.hierarchyPeople,
  });

  final Person person;
  final AdminHierarchy hierarchy;
  final List<Person> hierarchyPeople;
}

/// Admin directory displaying deduplicated family tree members across all
/// accessible hierarchies, with search, hierarchy & generation filters,
/// incremental pagination, and member detail inspection.
class AdminTotalMembersScreen extends StatefulWidget {
  const AdminTotalMembersScreen({
    super.key,
    this.initialHierarchies = const [],
    this.onHierarchyStatusChanged,
  });

  final List<AdminHierarchy> initialHierarchies;
  final VoidCallback? onHierarchyStatusChanged;

  @override
  State<AdminTotalMembersScreen> createState() =>
      _AdminTotalMembersScreenState();
}

class _AdminTotalMembersScreenState extends State<AdminTotalMembersScreen> {
  static const _batchSize = 4;
  static const _pageSize = 30;

  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  String _query = '';
  String? _selectedHierarchyId;
  String _generationFilter = 'all';
  String _lifeStatusFilter = 'all';
  int _visibleLimit = _pageSize;

  List<AdminHierarchy> _hierarchies = const [];
  List<AdminMemberEntry> _members = const [];
  bool _loading = true;
  int _loadedHierarchies = 0;
  int _totalHierarchies = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _hierarchies = widget.initialHierarchies;
    _scrollController.addListener(_handleScroll);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _load(refreshHierarchies: widget.initialHierarchies.isEmpty),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 280) {
      final filteredCount = _filteredMembers.length;
      if (_visibleLimit < filteredCount) {
        setState(() {
          _visibleLimit = math.min(filteredCount, _visibleLimit + _pageSize);
        });
      }
    }
  }

  Future<void> _load({bool refreshHierarchies = true}) async {
    if (!mounted) return;
    final auth = context.read<AuthController>();
    final repo = context.read<AdminRepository>();

    setState(() {
      _loading = true;
      _error = null;
      _loadedHierarchies = 0;
      _visibleLimit = _pageSize;
    });

    try {
      if (auth.status != AuthStatus.signedIn || !(auth.user?.isAdmin ?? false)) {
        setState(() {
          _loading = false;
          _members = const [];
          _error = 'Administrator privileges are required.';
        });
        return;
      }

      final hierarchies = refreshHierarchies || _hierarchies.isEmpty
          ? await repo.listHierarchies()
          : _hierarchies;
      if (!mounted) return;

      setState(() {
        _hierarchies = hierarchies;
        _totalHierarchies = hierarchies.length;
        _members = const [];
      });

      if (hierarchies.isEmpty) {
        setState(() => _loading = false);
        return;
      }

      final seenMemberKeys = <String>{};
      final combined = <AdminMemberEntry>[];
      var loaded = 0;
      var failed = 0;
      String? lastError;

      for (var i = 0; i < hierarchies.length; i += _batchSize) {
        final end = math.min(i + _batchSize, hierarchies.length);
        final batch = hierarchies.sublist(i, end);

        final graphs = await Future.wait([
          for (final h in batch)
            repo
                .getHierarchyGraph(h.id)
                .then<(AdminHierarchy, AdminHierarchyGraph?, String?)>(
                  (graph) => (graph.tree, graph, null),
                )
                .catchError((Object e) {
                  final msg = e is ApiException ? e.message : e.toString();
                  return (h, null, msg);
                }),
        ]);
        if (!mounted) return;

        for (final (hierarchy, graph, err) in graphs) {
          loaded++;
          if (graph == null) {
            failed++;
            lastError = err;
            continue;
          }
          final resolvedPeople = resolveMissingGenerations(graph.people);
          for (final person in resolvedPeople) {
            final dedupKey = person.id.trim().isNotEmpty
                ? 'id:${person.id.trim()}'
                : 'fallback:${hierarchy.id}:${person.displayName}:${person.dateOfBirth?.toIso8601String() ?? ''}';
            if (!seenMemberKeys.add(dedupKey)) continue;
            combined.add(
              AdminMemberEntry(
                person: person,
                hierarchy: hierarchy,
                hierarchyPeople: resolvedPeople,
              ),
            );
          }
        }

        setState(() {
          _members = List<AdminMemberEntry>.unmodifiable(combined);
          _loadedHierarchies = loaded;
          if (combined.isEmpty && failed == loaded && lastError != null) {
            _error = lastError;
          }
        });
      }

      if (!mounted) return;
      setState(() {
        _loading = false;
        if (combined.isNotEmpty) {
          _error = failed > 0
              ? 'Could not load members from $failed of ${hierarchies.length} hierarchies.'
              : null;
        }
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.message;
      });
    }
  }

  List<int?> get _availableGenerations {
    final gens = <int>{};
    var hasUnlinked = false;
    for (final entry in _members) {
      if (_selectedHierarchyId != null &&
          entry.hierarchy.id != _selectedHierarchyId) {
        continue;
      }
      final g = entry.person.generation;
      if (g == null) {
        hasUnlinked = true;
      } else {
        gens.add(g);
      }
    }
    final sorted = gens.toList()..sort();
    return [
      for (final g in sorted) g,
      if (hasUnlinked) null,
    ];
  }

  List<AdminMemberEntry> get _filteredMembers {
    final q = _query.trim().toLowerCase();
    return [
      for (final entry in _members)
        if ((_selectedHierarchyId == null ||
                entry.hierarchy.id == _selectedHierarchyId) &&
            (_generationFilter == 'all' ||
                (_generationFilter == 'unlinked'
                    ? entry.person.generation == null
                    : entry.person.generation ==
                          int.tryParse(_generationFilter))) &&
            (_lifeStatusFilter == 'all' ||
                (_lifeStatusFilter == 'alive'
                    ? entry.person.isAlive
                    : entry.person.isDeceased)) &&
            (q.isEmpty ||
                entry.person.displayName.toLowerCase().contains(q) ||
                entry.person.birthplace.toLowerCase().contains(q) ||
                entry.person.currentAddress.toLowerCase().contains(q) ||
                entry.hierarchy.displayName.toLowerCase().contains(q) ||
                (entry.person.relationToUser?.toLowerCase().contains(q) ??
                    false)))
          entry,
    ];
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedHierarchyId = null;
      _generationFilter = 'all';
      _lifeStatusFilter = 'all';
      _visibleLimit = _pageSize;
    });
  }

  void _openMemberDetails(AdminMemberEntry entry) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Brand.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (_) => AdminMemberDetailsSheet(
        initialPerson: entry.person,
        people: entry.hierarchyPeople,
        hierarchy: entry.hierarchy,
        onViewGraph: () => openScreen(
          context,
          AdminHierarchyGraphScreen(
            hierarchyId: entry.hierarchy.id,
            initialHierarchy: entry.hierarchy,
            onHierarchyStatusChanged: widget.onHierarchyStatusChanged,
          ),
        ),
      ),
    );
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
    final filtered = _filteredMembers;
    final visibleCount = math.min(_visibleLimit, filtered.length);
    final availableGens = _availableGenerations;
    final hasActiveFilters =
        _query.trim().isNotEmpty ||
        _selectedHierarchyId != null ||
        _generationFilter != 'all' ||
        _lifeStatusFilter != 'all';
    final aliveMembersCount = _members.where((e) => e.person.isAlive).length;
    final deceasedMembersCount = _members.length - aliveMembersCount;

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
              'Total Tree Members',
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
              _loading
                  ? 'Loading $_loadedHierarchies/$_totalHierarchies hierarchies...'
                  : hasActiveFilters
                  ? '${filtered.length} of ${_members.length} members'
                  : '${_members.length} ${_members.length == 1 ? 'member' : 'members'} across ${_hierarchies.length} ${_hierarchies.length == 1 ? 'hierarchy' : 'hierarchies'}',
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
        actions: [
          IconButton(
            tooltip: l10n.refresh,
            onPressed: _loading ? null : () => _load(refreshHierarchies: true),
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_loading)
            const LinearProgressIndicator(
              minHeight: 2.5,
              color: Brand.emerald,
              backgroundColor: Brand.mintSoft,
            ),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(
                bottom: BorderSide(color: Brand.mintBorder),
              ),
              boxShadow: [
                BoxShadow(
                  color: Brand.tealDeep.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (q) => setState(() {
                    _query = q;
                    _visibleLimit = _pageSize;
                  }),
                  decoration: InputDecoration(
                    hintText: 'Search member by name, birthplace, family...',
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
                              setState(() {
                                _query = '';
                                _visibleLimit = _pageSize;
                              });
                            },
                          ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: _FilterDropdown<String>(
                        label: 'Hierarchy',
                        value: _selectedHierarchyId ?? '',
                        items: [
                          DropdownMenuItem<String>(
                            value: '',
                            child: Text(
                              'All Hierarchies (${_hierarchies.length})',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          for (final h in _hierarchies)
                            DropdownMenuItem<String>(
                              value: h.id,
                              child: Text(
                                '${h.displayName} (${h.memberCount})',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (val) => setState(() {
                          _selectedHierarchyId =
                              (val == null || val.isEmpty) ? null : val;
                          _generationFilter = 'all';
                          _visibleLimit = _pageSize;
                        }),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: _FilterDropdown<String>(
                        label: 'Generation',
                        value: _generationFilter,
                        items: [
                          const DropdownMenuItem<String>(
                            value: 'all',
                            child: Text(
                              'All Gens',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          for (final g in availableGens)
                            DropdownMenuItem<String>(
                              value: g == null ? 'unlinked' : '$g',
                              child: Text(
                                g == null ? l10n.unlinked : l10n.generationN(g),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (val) => setState(() {
                          _generationFilter = val ?? 'all';
                          _visibleLimit = _pageSize;
                        }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final (key, label) in [
                        ('all', l10n.allCount(_members.length)),
                        ('alive', l10n.aliveCount(aliveMembersCount)),
                        ('deceased', l10n.deceasedCount(deceasedMembersCount)),
                      ]) ...[
                        ChoiceChip(
                          label: Text(label),
                          selected: _lifeStatusFilter == key,
                          selectedColor: Brand.emerald,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: _lifeStatusFilter == key
                                ? Brand.emerald
                                : Brand.mintBorder,
                          ),
                          labelStyle: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _lifeStatusFilter == key
                                ? Colors.white
                                : Brand.navy,
                          ),
                          onSelected: (_) => setState(() {
                            _lifeStatusFilter = key;
                            _visibleLimit = _pageSize;
                          }),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),
                if (hasActiveFilters)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Showing ${filtered.length} matching '
                            '${filtered.length == 1 ? 'member' : 'members'}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Brand.emeraldDeep,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: _clearFilters,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.filter_alt_off_rounded, size: 15),
                          label: const Text('Clear Filters'),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _loading && _members.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null && _members.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: ErrorBanner(
                        _error,
                        onRetry: () => _load(refreshHierarchies: true),
                      ),
                    ),
                  )
                : RefreshIndicator(
                    color: Brand.emerald,
                    onRefresh: () => _load(refreshHierarchies: true),
                    child: filtered.isEmpty
                        ? ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(20),
                            children: [
                              if (_error != null)
                                ErrorBanner(
                                  _error,
                                  onRetry: () => _load(refreshHierarchies: true),
                                ),
                              _EmptyMembersCard(
                                hasFilters: hasActiveFilters,
                                onClear: _clearFilters,
                              ),
                            ],
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                            itemCount:
                                visibleCount +
                                (_error != null ? 1 : 0) +
                                (visibleCount < filtered.length ? 1 : 0),
                            itemBuilder: (context, index) {
                              var cursor = index;
                              if (_error != null) {
                                if (cursor == 0) {
                                  return ErrorBanner(
                                    _error,
                                    onRetry: () =>
                                        _load(refreshHierarchies: true),
                                  );
                                }
                                cursor--;
                              }
                              if (cursor < visibleCount) {
                                final entry = filtered[cursor];
                                return _AdminMemberListCard(
                                  entry: entry,
                                  onTap: () => _openMemberDetails(entry),
                                );
                              }
                              final remaining = filtered.length - visibleCount;
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                child: OutlinedButton.icon(
                                  onPressed: () => setState(() {
                                    _visibleLimit = math.min(
                                      filtered.length,
                                      _visibleLimit + _pageSize,
                                    );
                                  }),
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(double.infinity, 44),
                                    foregroundColor: Brand.tealDeep,
                                    side: const BorderSide(
                                      color: Brand.mintBorder,
                                    ),
                                  ),
                                  icon: const Icon(Icons.expand_more_rounded),
                                  label: Text(
                                    'Load more ($remaining remaining)',
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          isDense: true,
          items: items,
          onChanged: onChanged,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: Brand.navy,
          ),
        ),
      ),
    );
  }
}

class _AdminMemberListCard extends StatelessWidget {
  const _AdminMemberListCard({required this.entry, required this.onTap});

  final AdminMemberEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final person = entry.person;
    final genText = person.generation == null
        ? l10n.unlinked
        : l10n.generationN(person.generation!);
    final genderText = genderLabel(person.gender, l10n);
    final relText = relationLabel(person, l10n);
    final birthplace = person.birthplace.trim();

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Brand.mintBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonAvatar(
                person,
                radius: 24,
                borderColor: Brand.gold,
                borderWidth: 1.8,
                isSelfOverride: false,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            person.displayName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Brand.navy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: Brand.slate500,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _MemberPill(
                          label: entry.hierarchy.displayName,
                          icon: Icons.account_tree_outlined,
                          bg: Brand.softGreen,
                          fg: Brand.emeraldDeep,
                          border: Brand.mintBorder,
                        ),
                        _MemberPill(
                          label: genText,
                          bg: Brand.goldLight,
                          fg: Brand.amberDark,
                          border: Brand.goldBorder,
                        ),
                        _MemberPill(
                          label: genderText,
                          bg: Brand.ivoryWarm,
                          fg: Brand.navy,
                          border: Brand.slate200,
                        ),
                        _MemberPill(
                          label: relText,
                          bg: Brand.ivoryWarm,
                          fg: Brand.tealDeep,
                          border: Brand.mintBorder,
                        ),
                        LifeStatusBadge(
                          isAlive: person.isAlive,
                          compact: true,
                          light: true,
                        ),
                      ],
                    ),
                    if (person.dateOfBirth != null ||
                        person.deathDate != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 13.5,
                            color: Brand.goldText,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            person.isDeceased
                                ? '${person.dateOfBirth?.year ?? '?'} – ${person.deathDate?.year ?? '?'}'
                                : l10n.bornYearLabel(person.dateOfBirth!.year),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Brand.navy,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (person.isAlive &&
                        person.currentAddress.trim().isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.home_outlined,
                            size: 14,
                            color: Brand.slate500,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              person.currentAddress.trim(),
                              style: const TextStyle(
                                fontSize: 12,
                                color: Brand.slate600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else if (birthplace.isNotEmpty) ...[
                      const SizedBox(height: 7),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: Brand.slate500,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              birthplace,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Brand.slate600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberPill extends StatelessWidget {
  const _MemberPill({
    required this.label,
    required this.bg,
    required this.fg,
    required this.border,
    this.icon,
  });

  final String label;
  final Color bg;
  final Color fg;
  final Color border;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: fg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyMembersCard extends StatelessWidget {
  const _EmptyMembersCard({required this.hasFilters, required this.onClear});

  final bool hasFilters;
  final VoidCallback onClear;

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
          const Icon(Icons.groups_outlined, size: 38, color: Brand.slate500),
          const SizedBox(height: 8),
          Text(
            hasFilters
                ? 'No members match your search or filters.'
                : 'No family tree members found.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Brand.slate600,
            ),
          ),
          if (hasFilters) ...[
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: onClear,
              child: const Text('Clear Filters'),
            ),
          ],
        ],
      ),
    );
  }
}
