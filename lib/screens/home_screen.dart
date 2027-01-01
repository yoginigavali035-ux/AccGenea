import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_brand.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/person.dart';
import '../state/auth_controller.dart';
import '../state/name_localization_controller.dart';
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
  PeopleFilter _treeFilter = const PeopleFilter();
  String? _selectedPersonId;

  bool _searchOpen = false;
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  final _searchQuery = ValueNotifier<String>('');

  // Cached so the diagram is only laid out again when its input changes.
  List<Person>? _source;
  int? _sourceGeneration;
  List<Person> _visible = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _searchQuery.dispose();
    super.dispose();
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
    await showMemberDetailsSheet(
      context,
      person.id,
      onPersonChanged: (nextId) {
        if (!mounted) return;
        final controller = context.read<TreeController>();
        final nextPerson = controller.person(nextId);
        setState(() {
          _selectedPersonId = nextId;
          // Ensure navigated parent/spouse/child is visible if filtered out.
          if (nextPerson != null &&
              _generation != null &&
              nextPerson.generation != _generation) {
            _generation = null;
          }
          if (nextPerson != null &&
              _treeFilter.count > 0 &&
              !_treeFilter.matches(nextPerson)) {
            _treeFilter = const PeopleFilter();
          }
        });
      },
    );
    if (mounted) {
      setState(() => _selectedPersonId = null);
    }
  }

  void _selectTab(int tab) {
    FocusScope.of(context).unfocus();
    setState(() {
      _tab = tab;
      _opened.add(tab);
      if (tab != 0 && _searchOpen) {
        _searchOpen = false;
        _searchController.clear();
        _searchQuery.value = '';
      }
    });
  }

  void _toggleSearch() {
    if (_searchOpen) {
      _closeSearch();
    } else {
      setState(() {
        _searchOpen = true;
        if (_tab != 0) {
          _tab = 0;
          _opened.add(0);
        }
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _searchFocusNode.requestFocus();
      });
    }
  }

  void _clearOrCloseSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      _searchQuery.value = '';
      _searchFocusNode.requestFocus();
    } else {
      _closeSearch();
    }
  }

  void _closeSearch() {
    FocusScope.of(context).unfocus();
    _searchController.clear();
    _searchQuery.value = '';
    setState(() {
      _searchOpen = false;
    });
  }

  Future<void> _selectSearchResult(Person person) async {
    _closeSearch();
    setState(() {
      _tab = 0;
      _opened.add(0);
      if (_generation != null && person.generation != _generation) {
        _generation = null;
      }
      if (_treeFilter.count > 0 && !_treeFilter.matches(person)) {
        _treeFilter = const PeopleFilter();
      }
      _selectedPersonId = person.id;
    });
    await _openPerson(person);
  }

  /// "Asha Patil's Vanshavali" -> "Asha Patil's" shown beside "Family Tree".
  String _familyName(String? treeName, Person? me, AppLocalizations l10n) {
    final name = (treeName ?? '')
        .replaceFirst(
          RegExp(r'\s+(Vanshavali|Family Tree)$', caseSensitive: false),
          '',
        )
        .trim();
    if (name.isNotEmpty) return capitalizeWords(name);
    if (me != null && me.displayName.trim().isNotEmpty) {
      return "${me.displayName}'s";
    }
    return l10n.appName;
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
    final authRootId = context.read<AuthController>().user?.rootPersonId;
    final rootId = (authRootId != null && authRootId.isNotEmpty)
        ? authRootId
        : (controller.tree?.rootPersonId ?? '');
    final me = rootId.isEmpty ? null : controller.person(rootId);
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
              title: localizedText(
                context,
                _familyName(details?.name, me, l10n),
              ),
              memberCount: people.length,
              pendingRequests: requests,
              userEmail: context.read<AuthController>().user?.email ?? '',
              me: me,
              details: details,
              searchOpen: _searchOpen,
              searchController: _searchController,
              searchFocusNode: _searchFocusNode,
              onToggleSearch: people.isEmpty ? null : _toggleSearch,
              onSearchChanged: (q) => _searchQuery.value = q,
              onClearSearch: _clearOrCloseSearch,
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
                                child: Stack(
                                  children: [
                                    IndexedStack(
                                      index: _tab,
                                      sizing: StackFit.expand,
                                      children: [
                                        _treeTab(
                                          counts,
                                          generation,
                                          visible,
                                          rootId,
                                        ),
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
                                    if (_searchOpen)
                                      ValueListenableBuilder<String>(
                                        valueListenable: _searchQuery,
                                        builder: (_, query, _) =>
                                            query.trim().isEmpty
                                            ? const SizedBox.shrink()
                                            : _TreeSearchOverlay(
                                                people: people,
                                                filter: _treeFilter.within(
                                                  people,
                                                  l10n,
                                                ),
                                                controller: controller,
                                                query: query,
                                                onSelect: _selectSearchResult,
                                                onDismiss: _closeSearch,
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

  Widget _treeTab(
    Map<int, int> counts,
    int? generation,
    List<Person> visible,
    String rootId,
  ) {
    final tree = context.read<TreeController>();
    final people = tree.people;
    return TreeView(
      allPeople: people,
      people: visible,
      currentUserPersonId: rootId,
      selectedPersonId: _selectedPersonId,
      selectedGeneration: generation,
      filter: _treeFilter.within(people, AppLocalizations.of(context)),
      onGenerationChanged: (gen) => setState(() => _generation = gen),
      onFilterChanged: (next) => setState(() => _treeFilter = next),
      onSelect: _openPerson,
      onAddRelative: people.isEmpty
          ? null
          : () => showAddRelativeSheet(
              context,
              targetPersonId:
                  _selectedPersonId ?? tree.tree?.rootPersonId ?? people.first.id,
            ),
      onRefresh: _load,
    );
  }

  Widget _rail(List<(String, String)> tabs) => NavigationRail(
    backgroundColor: Colors.white,
    indicatorColor: Brand.mintSoft,
    leading: Padding(
      padding: const EdgeInsets.fromLTRB(6, 10, 6, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          AppLogo(size: 40, framed: true, variant: BrandLogoVariant.emblem),
          SizedBox(height: 4),
          LocalizedBrandName(fontSize: 11, color: Brand.tealDeep),
        ],
      ),
    ),
    selectedIconTheme: const IconThemeData(color: Brand.emeraldDeep),
    selectedLabelTextStyle: const TextStyle(
      fontFamily: Brand.textFont,
      fontFamilyFallback: Brand.fontFallbacks,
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

class _TreeSearchOverlay extends StatelessWidget {
  const _TreeSearchOverlay({
    required this.people,
    this.filter = const PeopleFilter(),
    required this.controller,
    required this.query,
    required this.onSelect,
    required this.onDismiss,
  });

  final List<Person> people;
  final PeopleFilter filter;
  final TreeController controller;
  final String query;
  final ValueChanged<Person> onSelect;
  final VoidCallback onDismiss;

  String _contextSummary(
    BuildContext context,
    AppLocalizations l10n,
    Person p,
  ) {
    final parts = <String>[relationLabel(p, l10n)];
    if (p.parents.isNotEmpty) {
      final pNames = [
        for (final link in p.parents)
          if (controller.person(link.personId) case final parent?)
            localizedPersonName(context, parent),
      ];
      if (pNames.isNotEmpty) {
        parts.add(l10n.parentsLabel(pNames.join(' & ')));
      }
    } else if (p.spouses.isNotEmpty) {
      final sNames = [
        for (final id in p.spouses)
          if (controller.person(id) case final spouse?)
            localizedPersonName(context, spouse),
      ];
      if (sNames.isNotEmpty) {
        parts.add(l10n.spouseLabel(sNames.join(', ')));
      }
    }
    return parts.join('  •  ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final langCode = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    NameLocalizationController? names;
    try {
      names = Provider.of<NameLocalizationController?>(context);
    } on ProviderNotFoundException {
      names = null;
    }

    final rawMatches = findPeople(
      people,
      query,
      filter,
      l10n,
      names,
      langCode,
    );
    final seenIds = <String>{};
    final matches = [
      for (final p in rawMatches)
        if (seenIds.add(p.id)) p,
    ];

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: onDismiss,
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.14)),
          ),
        ),
        Positioned(
          top: 6,
          left: 12,
          right: 12,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560, maxHeight: 300),
              child: Material(
                color: Colors.white,
                elevation: 8,
                shadowColor: const Color(0x2E064E46),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Brand.mintBorder),
                ),
                clipBehavior: Clip.antiAlias,
                child: matches.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 22,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 20,
                              color: Brand.slate500,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                l10n.noFamilyMembersFound,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: Brand.slate600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        itemCount: matches.length,
                        separatorBuilder: (_, _) => const Divider(
                          height: 1,
                          indent: 58,
                          color: Brand.slate200,
                        ),
                        itemBuilder: (ctx, i) {
                          final person = matches[i];
                          return ListTile(
                            dense: true,
                            leading: PersonAvatar(person, radius: 18),
                            title: PersonName(
                              person,
                              maxLines: 1,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Brand.navy,
                              ),
                            ),
                            subtitle: Text(
                              _contextSummary(ctx, l10n, person),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Brand.slate600,
                              ),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Brand.softGreen,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Brand.mintBorder),
                              ),
                              child: Text(
                                person.generation == null
                                    ? l10n.unlinked
                                    : l10n.genShort(person.generation!),
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: Brand.emeraldDeep,
                                ),
                              ),
                            ),
                            onTap: () => onSelect(person),
                          );
                        },
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
