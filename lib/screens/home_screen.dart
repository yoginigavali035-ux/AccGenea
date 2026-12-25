import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/person.dart';
import '../state/auth_controller.dart';
import '../state/tree_controller.dart';
import '../widgets/add_relative_sheet.dart';
import '../widgets/brand_art.dart';
import '../widgets/common.dart';
import '../widgets/member_details_sheet.dart';
import '../widgets/mobile_header.dart';
import '../widgets/people_list_view.dart';
import '../widgets/tree_view.dart';
import '../widgets/vanshavali_view.dart';
import 'edit_tree_screen.dart';
import 'join_requests_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<(String, String)> _tabs(AppLocalizations l10n) => [
    ('nav_tree', l10n.treeTab),
    ('nav_vanshavali', l10n.vanshavali),
    ('nav_list', l10n.listTab),
  ];

  int _tab = 0;

  /// Tabs are built on first use and then keep their state.
  final _opened = {0};
  int? _generation;
  String? _selectedPersonId;

  // Cached so the diagram is only laid out again when its input changes.
  List<Person>? _source;
  int? _sourceGeneration;
  List<Person> _visible = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted) return;
    final tree = context.read<TreeController>();
    final auth = context.read<AuthController>();
    await tree.load();
    if (!tree.membershipLost) return;
    try {
      await auth.refresh();
    } on ApiException {
      // The tree error is already on screen, with a retry button.
    }
  }

  Future<void> _logout() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context.read<AuthController>().logout();
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  void _open(Widget screen) => openScreen(context, screen);

  Future<void> _openPerson(Person person) async {
    setState(() => _selectedPersonId = person.id);
    await showMemberDetailsSheet(context, person.id);
    if (mounted && _selectedPersonId == person.id) {
      setState(() => _selectedPersonId = null);
    }
  }

  void _selectTab(int tab) {
    FocusScope.of(context).unfocus();
    setState(() {
      _tab = tab;
      _opened.add(tab);
    });
  }

  /// "Asha Patil's Vanshavali" is shown above the words "Family Tree".
  String _familyName(String? treeName, AppLocalizations l10n) {
    final name = (treeName ?? '')
        .replaceFirst(RegExp(r'\s+(Vanshavali|Family Tree)$'), '')
        .trim();
    return name.isEmpty ? l10n.appName : capitalizeWords(name);
  }

  List<Person> _filter(List<Person> people, int? generation) {
    if (!identical(people, _source) || generation != _sourceGeneration) {
      _source = people;
      _sourceGeneration = generation;
      _visible = generation == null
          ? people
          : [
              for (final p in people)
                if (p.generation == generation) p,
            ];
    }
    return _visible;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tabs = _tabs(l10n);
    final controller = context.watch<TreeController>();
    final people = controller.people;
    final details = controller.tree?.details;

    final counts = <int, int>{};
    for (final p in people) {
      final g = p.generation;
      if (g != null) counts[g] = (counts[g] ?? 0) + 1;
    }
    // The selected generation can disappear after a deletion.
    final generation = counts.containsKey(_generation) ? _generation : null;
    final visible = _filter(people, generation);
    final requests = controller.joinRequests.length;
    final rootId = controller.tree?.rootPersonId;
    final me = rootId == null ? null : controller.person(rootId);
    // Wide and landscape screens keep their height for the content.
    final wide = MediaQuery.sizeOf(context).width >= 600;

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Brand.tealDeep,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Brand.ivory,
        body: Column(
          children: [
            MobileTreeHeader(
              title: localizedText(context, _familyName(details?.name, l10n)),
              memberCount: people.length,
              pendingRequests: requests,
              userEmail: context.read<AuthController>().user?.email ?? '',
              me: me,
              details: details,
              onOpenNotifications: () => _open(const JoinRequestsScreen()),
              onOpenMe: _openPerson,
              onRefresh: _load,
              onEditDetails: (d) => _open(EditTreeScreen(details: d)),
              onLogout: _logout,
            ),
            Expanded(
              child: Row(
                children: [
                  if (wide) _rail(tabs),
                  Expanded(
                    child: controller.tree == null
                        ? Center(
                            child: controller.error == null
                                ? const CircularProgressIndicator()
                                : Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: ErrorBanner(
                                      controller.error,
                                      onRetry: _load,
                                    ),
                                  ),
                          )
                        : Column(
                            children: [
                              if (controller.loading)
                                const LinearProgressIndicator(
                                  minHeight: 2.5,
                                  color: Brand.emerald,
                                  backgroundColor: Brand.mintSoft,
                                ),
                              if (controller.error != null)
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    12,
                                    16,
                                    0,
                                  ),
                                  child: ErrorBanner(
                                    controller.error,
                                    onRetry: _load,
                                  ),
                                ),
                              Expanded(
                                child: IndexedStack(
                                  index: _tab,
                                  sizing: StackFit.expand,
                                  children: [
                                    _treeTab(counts, generation, visible),
                                    if (_opened.contains(1))
                                      VanshavaliView(
                                        details: details,
                                        people: people,
                                        onSelect: _openPerson,
                                        onEdit: details == null
                                            ? null
                                            : () => _open(
                                                EditTreeScreen(
                                                  details: details,
                                                ),
                                              ),
                                        onRefresh: _load,
                                      )
                                    else
                                      const SizedBox.shrink(),
                                    if (_opened.contains(2))
                                      PeopleListView(
                                        people: people,
                                        onSelect: _openPerson,
                                        onRefresh: _load,
                                      )
                                    else
                                      const SizedBox.shrink(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: wide
            ? null
            : _MobileBottomNav(
                selectedIndex: _tab,
                tabs: tabs,
                onSelect: _selectTab,
              ),
      ),
    );
  }

  Widget _treeTab(Map<int, int> counts, int? generation, List<Person> visible) {
    final tree = context.read<TreeController>();
    final people = tree.people;
    return Column(
      children: [
        _generationFilter(counts, people.length, generation),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: TreeView(
              key: ValueKey(generation),
              people: visible,
              selectedPersonId: _selectedPersonId,
              onSelect: _openPerson,
              onRefresh: _load,
            ),
          ),
        ),
        // Below the tree rather than over it, so that it never hides a card.
        if (people.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 12, 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: _AddRelativePillButton(
                onPressed: () => showAddRelativeSheet(
                  context,
                  targetPersonId: tree.tree?.rootPersonId ?? people.first.id,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _rail(List<(String, String)> tabs) => NavigationRail(
    backgroundColor: Colors.white,
    indicatorColor: Brand.mintSoft,
    selectedIconTheme: const IconThemeData(color: Brand.emeraldDeep),
    selectedLabelTextStyle: const TextStyle(
      color: Brand.emeraldDeep,
      fontWeight: FontWeight.w700,
    ),
    labelType: NavigationRailLabelType.all,
    scrollable: true,
    selectedIndex: _tab,
    onDestinationSelected: _selectTab,
    destinations: [
      for (final (icon, label) in tabs)
        NavigationRailDestination(
          icon: AssetIcon(icon, width: 26, color: Brand.tealDeep),
          label: Text(label),
        ),
    ],
  );

  Widget _generationFilter(Map<int, int> counts, int total, int? selected) {
    final l10n = AppLocalizations.of(context);
    final generations = counts.keys.toList()..sort();
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.25,
      child: SizedBox(
        height: 52,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          children: [
            for (final g in [null, ...generations])
              _GenerationFilterPill(
                label: g == null
                    ? l10n.allCount(total)
                    : l10n.genCount(g, counts[g]!),
                selected: g == selected,
                showCheckmark: g == selected,
                onTap: () => setState(() => _generation = g),
              ),
          ],
        ),
      ),
    );
  }
}

class _GenerationFilterPill extends StatelessWidget {
  const _GenerationFilterPill({
    required this.label,
    required this.selected,
    required this.showCheckmark,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool showCheckmark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 180),
        scale: selected ? 1.03 : 1.0,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                gradient: selected ? Brand.emeraldGradient : null,
                color: selected ? null : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: selected ? Brand.emerald : const Color(0xFFD6E5DD),
                  width: 1.1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: selected
                        ? const Color(0x33059669)
                        : const Color(0x100B3B36),
                    blurRadius: selected ? 10 : 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showCheckmark) ...[
                    const Icon(
                      Icons.check_rounded,
                      size: 15,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 5),
                  ],
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : Brand.navy,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddRelativePillButton extends StatefulWidget {
  const _AddRelativePillButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_AddRelativePillButton> createState() => _AddRelativePillButtonState();
}

class _AddRelativePillButtonState extends State<_AddRelativePillButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) => MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.25,
    child: GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: Brand.emeraldGradient,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0x66A7F3D0), width: 1.1),
            boxShadow: const [
              BoxShadow(
                color: Color(0x45059669),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: widget.onPressed,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.person_add_alt_1_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        AppLocalizations.of(context).addRelative,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _MobileBottomNav extends StatelessWidget {
  const _MobileBottomNav({
    required this.selectedIndex,
    required this.tabs,
    required this.onSelect,
  });

  final int selectedIndex;

  /// Picture and label.
  final List<(String, String)> tabs;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: Container(
        decoration: const BoxDecoration(
          gradient: Brand.headerGradient,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          boxShadow: [
            BoxShadow(
              color: Color(0x280B3B36),
              blurRadius: 14,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 62),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  for (final (i, item) in tabs.indexed) ...[
                    if (i > 0)
                      Container(
                        width: 1,
                        height: 28,
                        color: Colors.white.withValues(alpha: 0.16),
                      ),
                    Expanded(
                      child: InkWell(
                        onTap: () => onSelect(i),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedScale(
                                duration: const Duration(milliseconds: 200),
                                scale: selectedIndex == i ? 1.12 : 1.0,
                                child: AssetIcon(
                                  item.$1,
                                  width: 30,
                                  height: 23,
                                  color: selectedIndex == i
                                      ? Brand.goldBright
                                      : Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                item.$2,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: selectedIndex == i
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selectedIndex == i
                                      ? Brand.goldBright
                                      : Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 4),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                curve: Curves.easeOutCubic,
                                height: 3,
                                width: selectedIndex == i ? 34 : 0,
                                decoration: BoxDecoration(
                                  color: Brand.gold,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
