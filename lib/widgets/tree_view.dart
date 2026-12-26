import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import '../state/auth_controller.dart';
import '../state/tree_controller.dart';
import 'brand_art.dart';
import 'common.dart';
import 'mobile_tree_view.dart';
import 'people_list_view.dart';
import 'tree_layout.dart';

/// Supported layouts for the Family Tree tab.
enum TreeLayoutMode { hierarchy, branches }

enum _ConnectorKind { biological, adoptive, step, spouse }

class _ConnectorSpec {
  const _ConnectorSpec({
    required this.path,
    required this.kind,
    required this.startPoint,
    required this.endPoint,
    this.highlighted = false,
  });

  final Path path;
  final _ConnectorKind kind;
  final Offset startPoint;
  final Offset endPoint;
  final bool highlighted;
}

class _SpouseHeartPlacement {
  const _SpouseHeartPlacement({
    required this.center,
    required this.highlighted,
  });

  final Offset center;
  final bool highlighted;
}

/// Interactive AccGenea Family Tree view.
///
/// Renders the redesigned generation-by-generation Family Tree diagram with
/// side-by-side spouse heart connectors, branching parent-to-child lines, zoom
/// & Fit All controls, Center on Me, Layout switching, and Filters. Preserves
/// the full relationship context across generation filters.
class TreeView extends StatefulWidget {
  const TreeView({
    super.key,
    required this.people,
    required this.onSelect,
    this.allPeople,
    this.currentUserPersonId,
    this.selectedPersonId,
    this.selectedGeneration,
    this.filter = const PeopleFilter(),
    this.onGenerationChanged,
    this.onFilterChanged,
    this.onAddRelative,
    this.onRefresh,
  });

  /// Visible people or full tree when [allPeople] is omitted.
  final List<Person> people;

  /// Full un-filtered family records used to preserve relationship context,
  /// generation counts, parent highlights, and Center on Me navigation.
  final List<Person>? allPeople;

  /// Authenticated user's linked person ID (`rootPersonId`). Pass empty string
  /// when signed in with no matching record; omit for standalone previews.
  final String? currentUserPersonId;

  final ValueChanged<Person> onSelect;
  final String? selectedPersonId;
  final int? selectedGeneration;
  final PeopleFilter filter;
  final ValueChanged<int?>? onGenerationChanged;
  final ValueChanged<PeopleFilter>? onFilterChanged;
  final VoidCallback? onAddRelative;
  final RefreshCallback? onRefresh;

  @override
  State<TreeView> createState() => _TreeViewState();
}

class _TreeViewState extends State<TreeView> with SingleTickerProviderStateMixin {
  static const _minScale = 0.28;
  static const _maxScale = 2.0;
  static const _zoomStep = 0.16;
  static const _canvasLeftPad = 28.0;
  static const _canvasRightPad = 92.0;
  static const _canvasBottomPad = 128.0;

  final _transformController = TransformationController();
  late final AnimationController _animController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
  );
  Animation<Matrix4>? _matrixAnim;

  TreeLayoutMode _layoutMode = TreeLayoutMode.hierarchy;
  int? _localGeneration;
  PeopleFilter _localFilter = const PeopleFilter();

  late List<Person> _fullPeople;
  late List<Person> _filteredPeople;
  late TreeLayout _layout;
  String? _resolvedSelfId;

  double _viewportW = 0;
  double _viewportH = 0;
  bool _pendingInitialFit = true;
  String? _lastAutoFocusedId;

  int? get _effectiveGeneration =>
      widget.onGenerationChanged != null ? widget.selectedGeneration : _localGeneration;

  PeopleFilter get _effectiveFilter =>
      widget.onFilterChanged != null ? widget.filter : _localFilter;

  @override
  void initState() {
    super.initState();
    _animController.addListener(_tickMatrixAnimation);
    _recomputeData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final prevSelf = _resolvedSelfId;
    _recomputeSelfId();
    if (prevSelf != _resolvedSelfId) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant TreeView old) {
    super.didUpdateWidget(old);
    final oldFull = old.allPeople ?? old.people;
    final newFull = widget.allPeople ?? widget.people;
    final dataChanged = !identical(oldFull, newFull) ||
        !identical(old.people, widget.people) ||
        old.selectedGeneration != widget.selectedGeneration ||
        old.filter.count != widget.filter.count ||
        !_setEquals(old.filter.generations, widget.filter.generations) ||
        !_setEquals(old.filter.genders, widget.filter.genders) ||
        !_setEquals(old.filter.relations, widget.filter.relations) ||
        old.currentUserPersonId != widget.currentUserPersonId;

    if (dataChanged) {
      final previousCount = _filteredPeople.length;
      _recomputeData();
      if (_filteredPeople.length != previousCount ||
          old.selectedGeneration != widget.selectedGeneration) {
        _pendingInitialFit = true;
      }
    }

    if (widget.selectedPersonId != old.selectedPersonId &&
        widget.selectedPersonId != null &&
        widget.selectedPersonId != _lastAutoFocusedId) {
      _lastAutoFocusedId = widget.selectedPersonId;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusPerson(widget.selectedPersonId!, preferUpperCenter: true);
        }
      });
    } else if (widget.selectedPersonId == null) {
      _lastAutoFocusedId = null;
    }
  }

  static bool _setEquals<T>(Set<T> a, Set<T> b) =>
      a.length == b.length && a.containsAll(b);

  void _recomputeSelfId() {
    if (widget.currentUserPersonId != null) {
      _resolvedSelfId = resolveCurrentUserPersonId(
        _fullPeople,
        authRootPersonId: widget.currentUserPersonId,
      );
      return;
    }
    AuthController? auth;
    TreeController? tree;
    try {
      auth = Provider.of<AuthController?>(context, listen: false);
    } on ProviderNotFoundException {
      auth = null;
    }
    try {
      tree = Provider.of<TreeController?>(context, listen: false);
    } on ProviderNotFoundException {
      tree = null;
    }
    _resolvedSelfId = resolveCurrentUserPersonId(
      _fullPeople,
      authRootPersonId: auth?.user?.rootPersonId,
      treeRootPersonId: tree?.tree?.rootPersonId,
    );
  }

  void _recomputeData() {
    _fullPeople = widget.allPeople ?? widget.people;
    _recomputeSelfId();
    final gen = _effectiveGeneration;
    final filter = _effectiveFilter;
    if (widget.allPeople == null &&
        gen == null &&
        filter.count == 0) {
      _filteredPeople = widget.people;
    } else {
      _filteredPeople = [
        for (final p in _fullPeople)
          if ((gen == null || p.generation == gen) && filter.matches(p)) p,
      ];
    }
    _layout = layoutTree(_filteredPeople);
  }

  @override
  void dispose() {
    _animController.removeListener(_tickMatrixAnimation);
    _animController.dispose();
    _transformController.dispose();
    super.dispose();
  }

  void _tickMatrixAnimation() {
    final anim = _matrixAnim;
    if (anim != null) {
      _transformController.value = anim.value;
    }
  }

  void _animateToMatrix(Matrix4 target) {
    _animController.stop();
    _matrixAnim = Matrix4Tween(
      begin: _transformController.value.clone(),
      end: target,
    ).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _animController
      ..reset()
      ..forward();
  }

  double get _currentScale =>
      _transformController.value.getMaxScaleOnAxis().clamp(_minScale, _maxScale);

  void _stepZoom(double delta) {
    if (_viewportW <= 0 || _viewportH <= 0) return;
    final oldScale = _currentScale;
    final nextScale = (oldScale + delta).clamp(_minScale, _maxScale);
    if ((nextScale - oldScale).abs() < 0.005) return;

    final current = _transformController.value;
    final focalScreen = Offset(_viewportW / 2, _viewportH / 2);
    final focalScene = MatrixUtils.transformPoint(
      Matrix4.inverted(current),
      focalScreen,
    );
    final tx = focalScreen.dx - focalScene.dx * nextScale;
    final ty = focalScreen.dy - focalScene.dy * nextScale;
    final next = _buildMatrix(nextScale, tx, ty);
    _animateToMatrix(next);
  }

  Matrix4 _buildMatrix(double scale, double tx, double ty) {
    final clamped = _clampTranslation(scale, tx, ty);
    return Matrix4.identity()
      ..translateByDouble(clamped.dx, clamped.dy, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  Offset _clampTranslation(double scale, double tx, double ty) {
    if (_viewportW <= 0 || _viewportH <= 0) return Offset(tx, ty);
    final canvasSize = _canvasSize();
    final scaledW = canvasSize.width * scale;
    final scaledH = canvasSize.height * scale;
    const slack = 120.0;
    final minX = math.min(slack, _viewportW - scaledW - slack);
    final maxX = math.max(slack, _viewportW - slack);
    final minY = math.min(slack, _viewportH - scaledH - slack);
    final maxY = math.max(slack, _viewportH - slack);
    return Offset(tx.clamp(minX, maxX), ty.clamp(minY, maxY));
  }

  Size _canvasSize() {
    final width = math.max(
      _viewportW,
      _layout.size.width + _canvasLeftPad + _canvasRightPad,
    );
    final height = math.max(
      _viewportH,
      _layout.size.height + _canvasBottomPad,
    );
    return Size(width, height);
  }

  double _treeOriginX(Size canvasSize) {
    final usableW = canvasSize.width - _canvasLeftPad - _canvasRightPad;
    final centered = _canvasLeftPad + (usableW - _layout.size.width) / 2;
    return math.max(_canvasLeftPad, centered);
  }

  void _fitAll({bool animate = true}) {
    if (_viewportW <= 0 || _viewportH <= 0 || _layout.positions.isEmpty) return;
    final canvasSize = _canvasSize();
    final originX = _treeOriginX(canvasSize);
    final contentW = math.max(1.0, _layout.size.width + 32);
    final contentH = math.max(1.0, _layout.size.height + 24);
    final availW = math.max(120.0, _viewportW - 64);
    final availH = math.max(140.0, _viewportH - 36);
    final fitScale = math
        .min(availW / contentW, availH / contentH)
        .clamp(_minScale, 1.0);

    final treeCenterX = originX + _layout.size.width / 2;
    final treeCenterY = _layout.size.height / 2 + 8;
    final targetTx = (_viewportW - 44) / 2 - treeCenterX * fitScale;
    final targetTy = _viewportH / 2 - treeCenterY * fitScale;
    final matrix = Matrix4.identity()
      ..translateByDouble(targetTx, targetTy, 0, 1)
      ..scaleByDouble(fitScale, fitScale, 1, 1);

    if (animate) {
      _animateToMatrix(matrix);
    } else {
      _transformController.value = matrix;
    }
  }

  void _focusPerson(String personId, {bool preferUpperCenter = false}) {
    if (_viewportW <= 0 || _viewportH <= 0) return;
    final pos = _layout.positions[personId];
    if (pos == null) return;

    final canvasSize = _canvasSize();
    final originX = _treeOriginX(canvasSize);
    final cardCenter = pos + Offset(originX + nodeSize.width / 2, nodeSize.height / 2);
    final targetScale = math.max(_currentScale, 0.88).clamp(_minScale, _maxScale);
    final screenCenterY = preferUpperCenter ? _viewportH * 0.34 : _viewportH * 0.46;
    final screenCenterX = (_viewportW - 32) / 2;
    final tx = screenCenterX - cardCenter.dx * targetScale;
    final ty = screenCenterY - cardCenter.dy * targetScale;
    _animateToMatrix(_buildMatrix(targetScale, tx, ty));
  }

  void _centerOnMe() {
    final selfId = _resolvedSelfId;
    if (selfId == null) return;

    if (!_layout.positions.containsKey(selfId)) {
      // Clear active filters only when YOU is hidden by a filter.
      if (widget.onGenerationChanged != null) {
        widget.onGenerationChanged!(null);
      } else {
        setState(() {
          _localGeneration = null;
          _recomputeData();
        });
      }
      if (widget.onFilterChanged != null) {
        widget.onFilterChanged!(const PeopleFilter());
      } else {
        setState(() {
          _localFilter = const PeopleFilter();
          _recomputeData();
        });
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusPerson(selfId);
      });
      return;
    }
    _focusPerson(selfId);
  }

  void _setGeneration(int? gen) {
    if (widget.onGenerationChanged != null) {
      widget.onGenerationChanged!(gen);
    } else {
      setState(() {
        _localGeneration = gen;
        _recomputeData();
        _pendingInitialFit = true;
      });
    }
  }

  void _setFilter(PeopleFilter next) {
    if (widget.onFilterChanged != null) {
      widget.onFilterChanged!(next);
    } else {
      setState(() {
        _localFilter = next;
        _recomputeData();
        _pendingInitialFit = true;
      });
    }
  }

  Future<void> _openLayoutSheet() async {
    final l10n = AppLocalizations.of(context);
    final chosen = await showModalBottomSheet<TreeLayoutMode>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Brand.ivory,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.layoutLabel,
              style: const TextStyle(
                fontFamily: Brand.headingFont,
                fontFamilyFallback: Brand.fontFallbacks,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Brand.navy,
              ),
            ),
            const SizedBox(height: 12),
            _LayoutOptionTile(
              icon: Icons.account_tree_rounded,
              title: l10n.treeLayoutHierarchy,
              subtitle: l10n.treeLayoutHierarchyDesc,
              selected: _layoutMode == TreeLayoutMode.hierarchy,
              onTap: () => Navigator.of(ctx).pop(TreeLayoutMode.hierarchy),
            ),
            const SizedBox(height: 8),
            _LayoutOptionTile(
              icon: Icons.view_agenda_outlined,
              title: l10n.treeLayoutBranches,
              subtitle: l10n.treeLayoutBranchesDesc,
              selected: _layoutMode == TreeLayoutMode.branches,
              onTap: () => Navigator.of(ctx).pop(TreeLayoutMode.branches),
            ),
          ],
        ),
      ),
    );
    if (chosen != null && chosen != _layoutMode && mounted) {
      setState(() {
        _layoutMode = chosen;
        if (chosen == TreeLayoutMode.hierarchy) _pendingInitialFit = true;
      });
    }
  }

  Future<void> _openFilterSheet() async {
    final l10n = AppLocalizations.of(context);
    final generations = {
      for (final p in _fullPeople) p.generation,
    }.toList()
      ..sort((a, b) {
        if (a == null) return 1;
        if (b == null) return -1;
        return a.compareTo(b);
      });
    final genders = {for (final p in _fullPeople) p.gender}.toList()
      ..sort((a, b) => a.index.compareTo(b.index));
    final relations = {
      for (final p in _fullPeople) relationLabel(p, l10n),
    }.toList()
      ..sort();

    var draft = _effectiveFilter;
    var draftGen = _effectiveGeneration;
    if (draftGen != null && !draft.generations.contains(draftGen)) {
      draft = PeopleFilter(
        generations: {draftGen},
        genders: draft.genders,
        relations: draft.relations,
      );
    }

    final result = await showModalBottomSheet<(int?, PeopleFilter)>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Brand.ivory,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          void toggleGen(int? g) {
            final next = {...draft.generations};
            if (!next.add(g)) next.remove(g);
            setSheetState(() {
              draft = PeopleFilter(
                generations: next,
                genders: draft.genders,
                relations: draft.relations,
              );
              draftGen = next.length == 1 ? next.single : null;
            });
          }

          void toggleGender(Gender g) {
            final next = {...draft.genders};
            if (!next.add(g)) next.remove(g);
            setSheetState(() {
              draft = PeopleFilter(
                generations: draft.generations,
                genders: next,
                relations: draft.relations,
              );
            });
          }

          void toggleRelation(String r) {
            final next = {...draft.relations};
            if (!next.add(r)) next.remove(r);
            setSheetState(() {
              draft = PeopleFilter(
                generations: draft.generations,
                genders: draft.genders,
                relations: next,
              );
            });
          }

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.62,
            maxChildSize: 0.88,
            minChildSize: 0.4,
            builder: (_, scroll) => Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.filterMembers,
                          style: const TextStyle(
                            fontFamily: Brand.headingFont,
                            fontFamilyFallback: Brand.fontFallbacks,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Brand.navy,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setSheetState(() {
                            draft = const PeopleFilter();
                            draftGen = null;
                          });
                        },
                        child: Text(l10n.resetFilters),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      controller: scroll,
                      children: [
                        _FilterHeading(l10n.generationHeading),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            for (final g in generations)
                              FilterChip(
                                label: Text(
                                  g == null
                                      ? l10n.unlinked
                                      : l10n.genShort(g),
                                ),
                                selected: draft.generations.contains(g),
                                selectedColor: Brand.mintSoft,
                                checkmarkColor: Brand.emeraldDeep,
                                onSelected: (_) => toggleGen(g),
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _FilterHeading(l10n.genderHeading),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            for (final g in genders)
                              FilterChip(
                                label: Text(genderLabel(g, l10n)),
                                selected: draft.genders.contains(g),
                                selectedColor: Brand.mintSoft,
                                checkmarkColor: Brand.emeraldDeep,
                                onSelected: (_) => toggleGender(g),
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _FilterHeading(l10n.relationshipHeading),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            for (final r in relations)
                              FilterChip(
                                label: Text(r),
                                selected: draft.relations.contains(r),
                                selectedColor: Brand.mintSoft,
                                checkmarkColor: Brand.emeraldDeep,
                                onSelected: (_) => toggleRelation(r),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () {
                      final normalizedGen =
                          draft.generations.length == 1 ? draft.generations.single : null;
                      final cleanFilter = normalizedGen != null &&
                              draft.generations.length == 1
                          ? PeopleFilter(
                              genders: draft.genders,
                              relations: draft.relations,
                            )
                          : draft;
                      Navigator.of(ctx).pop((normalizedGen, cleanFilter));
                    },
                    child: Text(l10n.applyFilters),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (result != null && mounted) {
      _setGeneration(result.$1);
      _setFilter(result.$2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final counts = <int, int>{};
    for (final p in _fullPeople) {
      final g = p.generation;
      if (g != null) counts[g] = (counts[g] ?? 0) + 1;
    }
    final generations = counts.keys.toList()..sort();
    final activeGen = counts.containsKey(_effectiveGeneration)
        ? _effectiveGeneration
        : null;
    final activeFilterCount =
        _effectiveFilter.count + (activeGen != null ? 1 : 0);

    return Column(
      children: [
        _buildTopControlsBar(l10n, counts, generations, activeGen),
        Expanded(
          child: _fullPeople.isEmpty
              ? _EmptyTreeState(label: l10n.noFamilyMembersYet)
              : Stack(
                  children: [
                    // Warm ivory botanical backdrop.
                    const Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(painter: _BotanicalBackdropPainter()),
                      ),
                    ),
                    // Active tree layout.
                    Positioned.fill(
                      child: _filteredPeople.isEmpty
                          ? _EmptyFilteredState(
                              onReset: () {
                                _setGeneration(null);
                                _setFilter(const PeopleFilter());
                              },
                            )
                          : (_layoutMode == TreeLayoutMode.branches
                                ? MobileTreeView(
                                    people: _filteredPeople,
                                    selectedPersonId: widget.selectedPersonId,
                                    onSelect: widget.onSelect,
                                    onRefresh: widget.onRefresh,
                                  )
                                : _buildDiagramCanvas()),
                    ),
                    // Right-side floating controls (Center on Me, Layout, Filters).
                    Positioned(
                      right: 10,
                      top: 8,
                      bottom: widget.onAddRelative != null ? 68 : 10,
                      child: Align(
                        alignment: Alignment.topRight,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_layoutMode == TreeLayoutMode.hierarchy &&
                                  _resolvedSelfId != null) ...[
                                _FloatingControlPill(
                                  icon: Icons.my_location_rounded,
                                  iconColor: Brand.emerald,
                                  label: l10n.centerOnMe,
                                  tooltip: l10n.centerOnMe,
                                  onTap: _centerOnMe,
                                ),
                                const SizedBox(height: 8),
                              ],
                              _FloatingControlPill(
                                icon: Icons.account_tree_outlined,
                                iconColor: Brand.tealDeep,
                                label: l10n.layoutLabel,
                                tooltip: l10n.layoutLabel,
                                onTap: _openLayoutSheet,
                              ),
                              const SizedBox(height: 8),
                              _FloatingControlPill(
                                icon: Icons.tune_rounded,
                                iconColor: Brand.tealDeep,
                                label: l10n.filtersLabel,
                                tooltip: l10n.filtersLabel,
                                badgeCount: activeFilterCount,
                                onTap: _openFilterSheet,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Bottom-right Add Relative CTA.
                    if (widget.onAddRelative != null && _fullPeople.isNotEmpty)
                      Positioned(
                        right: 14,
                        bottom: 14,
                        child: _AddRelativeFloatingButton(
                          label: l10n.addRelative,
                          onPressed: widget.onAddRelative!,
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildTopControlsBar(
    AppLocalizations l10n,
    Map<int, int> counts,
    List<int> generations,
    int? selectedGen,
  ) {
    final chips = [
      for (final g in [null, ...generations])
        _GenerationPill(
          label: g == null
              ? l10n.allCount(_fullPeople.length)
              : l10n.genCount(g, counts[g]!),
          selected: g == selectedGen,
          onTap: () => _setGeneration(g),
        ),
    ];

    final zoomBar = _layoutMode == TreeLayoutMode.hierarchy && _filteredPeople.isNotEmpty
        ? ValueListenableBuilder<Matrix4>(
            valueListenable: _transformController,
            builder: (context, matrix, _) {
              final scale = matrix.getMaxScaleOnAxis().clamp(_minScale, _maxScale);
              return _ZoomControlRow(
                percent: (scale * 100).round(),
                canZoomOut: scale > _minScale + 0.02,
                canZoomIn: scale < _maxScale - 0.02,
                onZoomOut: () => _stepZoom(-_zoomStep),
                onZoomIn: () => _stepZoom(_zoomStep),
                onFitAll: _fitAll,
              );
            },
          )
        : const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final singleRow = constraints.maxWidth >= 560;
        if (singleRow) {
          return Container(
            color: Brand.ivory,
            padding: const EdgeInsets.fromLTRB(10, 8, 12, 6),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(children: chips),
                  ),
                ),
                const SizedBox(width: 8),
                zoomBar,
              ],
            ),
          );
        }
        return Container(
          color: Brand.ivory,
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: chips),
              ),
              if (_layoutMode == TreeLayoutMode.hierarchy &&
                  _filteredPeople.isNotEmpty) ...[
                const SizedBox(height: 6),
                Align(alignment: Alignment.centerRight, child: zoomBar),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildDiagramCanvas() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final vw = constraints.maxWidth;
        final vh = constraints.maxHeight;
        final sizeChanged = (_viewportW - vw).abs() > 1 || (_viewportH - vh).abs() > 1;
        _viewportW = vw;
        _viewportH = vh;

        if (_pendingInitialFit || sizeChanged) {
          final shouldFit = _pendingInitialFit;
          _pendingInitialFit = false;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            if (shouldFit) {
              _fitAll(animate: false);
            }
          });
        }

        final canvasSize = _canvasSize();
        final originX = _treeOriginX(canvasSize);
        final selected = widget.selectedPersonId == null
            ? null
            : _fullPeople.cast<Person?>().firstWhere(
                (p) => p?.id == widget.selectedPersonId,
                orElse: () => null,
              );
        final highlightedParents = selected == null
            ? const <String>{}
            : {for (final l in selected.parents) l.personId};

        final graph = _buildConnectors(
          people: _filteredPeople,
          layout: _layout,
          offsetX: originX,
          selectedId: widget.selectedPersonId,
          highlightedParentIds: highlightedParents,
        );

        return InteractiveViewer(
          transformationController: _transformController,
          constrained: false,
          boundaryMargin: const EdgeInsets.all(140),
          minScale: _minScale,
          maxScale: _maxScale,
          panEnabled: true,
          scaleEnabled: true,
          child: RepaintBoundary(
            child: SizedBox(
              width: canvasSize.width,
              height: canvasSize.height,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // 1. Relationship connectors.
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _LinksPainter(connectors: graph.connectors),
                    ),
                  ),
                  // 2. Generation banners (painted above vertical trunk lines).
                  for (final row in _layout.rows)
                    _GenerationBanner(
                      generation: row.generation,
                      memberCount: row.people.length,
                      topY: row.topY - 52,
                      canvasWidth: canvasSize.width,
                    ),
                  // 3. Explicit spouse heart indicators.
                  for (final heart in graph.hearts)
                    Positioned(
                      left: heart.center.dx - 13,
                      top: heart.center.dy - 13,
                      child: _SpouseHeartBadge(highlighted: heart.highlighted),
                    ),
                  // 4. Family member cards.
                  for (final row in _layout.rows)
                    for (final person in row.people)
                      _buildPositionedCard(
                        person: person,
                        pos: _layout.positions[person.id]! + Offset(originX, 0),
                        isSelfCard: _resolvedSelfId != null && person.id == _resolvedSelfId,
                        isSelected: widget.selectedPersonId == person.id,
                        isHighlightedParent: highlightedParents.contains(person.id),
                      ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPositionedCard({
    required Person person,
    required Offset pos,
    required bool isSelfCard,
    required bool isSelected,
    required bool isHighlightedParent,
  }) {
    return Positioned.fromRect(
      rect: pos & nodeSize,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        scale: isSelected ? 1.03 : 1.0,
        child: _TreeMemberCard(
          person: person,
          isSelfCard: isSelfCard,
          isSelected: isSelected,
          isHighlightedParent: isHighlightedParent,
          onTap: () => widget.onSelect(person),
        ),
      ),
    );
  }
}

class _GenerationPill extends StatelessWidget {
  const _GenerationPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6.5),
            decoration: BoxDecoration(
              gradient: selected ? Brand.emeraldGradient : null,
              color: selected ? null : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? Brand.emerald : const Color(0xFFD6E5DD),
                width: 1.1,
              ),
              boxShadow: [
                BoxShadow(
                  color: selected
                      ? const Color(0x2E07966E)
                      : const Color(0x0E064E46),
                  blurRadius: selected ? 8 : 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                  const SizedBox(width: 4),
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
    );
  }
}

class _ZoomControlRow extends StatelessWidget {
  const _ZoomControlRow({
    required this.percent,
    required this.canZoomOut,
    required this.canZoomIn,
    required this.onZoomOut,
    required this.onZoomIn,
    required this.onFitAll,
  });

  final int percent;
  final bool canZoomOut;
  final bool canZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onZoomIn;
  final VoidCallback onFitAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.1,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFD6E5DD)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0E064E46),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _ZoomIconButton(
                    icon: Icons.remove_rounded,
                    tooltip: l10n.zoomOut,
                    enabled: canZoomOut,
                    onTap: onZoomOut,
                  ),
                  Container(width: 1, height: 18, color: const Color(0xFFE2E8F0)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 9),
                    child: Text(
                      '$percent%',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Brand.navy,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  Container(width: 1, height: 18, color: const Color(0xFFE2E8F0)),
                  _ZoomIconButton(
                    icon: Icons.add_rounded,
                    tooltip: l10n.zoomIn,
                    enabled: canZoomIn,
                    onTap: onZoomIn,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: Color(0xFFD6E5DD)),
              ),
              elevation: 1,
              shadowColor: const Color(0x18064E46),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: onFitAll,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.fit_screen_rounded,
                        size: 16,
                        color: Brand.navy,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.fitAll,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Brand.navy,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoomIconButton extends StatelessWidget {
  const _ZoomIconButton({
    required this.icon,
    required this.tooltip,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: enabled ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
          child: Icon(
            icon,
            size: 17,
            color: enabled ? Brand.navy : Brand.slate300,
          ),
        ),
      ),
    );
  }
}

class _FloatingControlPill extends StatelessWidget {
  const _FloatingControlPill({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.tooltip,
    required this.onTap,
    this.badgeCount = 0,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String tooltip;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.1,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: Colors.white.withValues(alpha: 0.96),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: badgeCount > 0 ? Brand.emerald : const Color(0xFFD6E5DD),
              width: badgeCount > 0 ? 1.4 : 1,
            ),
          ),
          elevation: 3,
          shadowColor: const Color(0x22064E46),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 64, maxWidth: 74),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 20, color: iconColor),
                        const SizedBox(height: 3),
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Brand.navy,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                    if (badgeCount > 0)
                      Positioned(
                        top: -4,
                        right: -2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: Brand.emerald,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$badgeCount',
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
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
    );
  }
}

class _AddRelativeFloatingButton extends StatelessWidget {
  const _AddRelativeFloatingButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: Brand.emeraldGradient,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Brand.gold.withValues(alpha: 0.45), width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0x40064E46),
              blurRadius: 14,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.person_add_alt_1_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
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

class _GenerationBanner extends StatelessWidget {
  const _GenerationBanner({
    required this.generation,
    required this.memberCount,
    required this.topY,
    required this.canvasWidth,
  });

  final int? generation;
  final int memberCount;
  final double topY;
  final double canvasWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final genText = generation == null
        ? l10n.unlinkedMembers
        : l10n.generationN(generation!);
    return Positioned(
      left: 0,
      right: 0,
      top: topY,
      child: Center(
        child: SizedBox(
          width: math.min(canvasWidth - 40, 390),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 1.3,
                  color: Brand.gold.withValues(alpha: 0.65),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFDEDC0), Color(0xFFF6D984)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Brand.goldBorder, width: 1.1),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x188A6116),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text.rich(
                  TextSpan(
                    text: genText,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                    children: [
                      TextSpan(
                        text: '  •  ${l10n.memberCount(memberCount)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  textScaler: TextScaler.noScaling,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Brand.navy,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 1.3,
                  color: Brand.gold.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpouseHeartBadge extends StatelessWidget {
  const _SpouseHeartBadge({required this.highlighted});

  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: highlighted ? Brand.goldLight : Colors.white,
        border: Border.all(
          color: highlighted ? Brand.emerald : Brand.gold,
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22064E46),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.favorite_rounded,
          size: 14,
          color: Brand.gold,
          semanticLabel: AppLocalizations.of(context).marriedTo,
        ),
      ),
    );
  }
}

class _TreeMemberCard extends StatelessWidget {
  const _TreeMemberCard({
    required this.person,
    required this.isSelfCard,
    required this.isSelected,
    required this.isHighlightedParent,
    required this.onTap,
  });

  final Person person;
  final bool isSelfCard;
  final bool isSelected;
  final bool isHighlightedParent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final backgroundColor = isSelfCard
        ? Brand.softGreen
        : (isHighlightedParent ? const Color(0xFFFFFDF4) : Colors.white);
    final borderColor = isSelfCard || isSelected
        ? Brand.emerald
        : (isHighlightedParent ? Brand.gold : Brand.mintBorder);
    final borderWidth = (isSelfCard || isSelected || isHighlightedParent)
        ? 2.1
        : 1.2;

    final birthYear = person.dateOfBirth?.year;
    final deathYear = person.deathDate?.year;
    final yearText = birthYear != null
        ? (deathYear != null ? '$birthYear–$deathYear' : '$birthYear')
        : (deathYear != null ? '?–$deathYear' : '');
    final placeRaw = person.birthplace.split(',').first.trim();
    final placeText = placeRaw.isEmpty ? '' : capitalizeWords(placeRaw);
    final relText = isSelfCard
        ? l10n.selfRelationLabel
        : relationLabel(person, l10n);

    return MediaQuery.withNoTextScaling(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor, width: borderWidth),
          boxShadow: [
            if (isSelfCard || isSelected)
              BoxShadow(
                color: Brand.emerald.withValues(alpha: isSelected ? 0.34 : 0.24),
                blurRadius: isSelected ? 18 : 14,
                spreadRadius: isSelected ? 1.5 : 0.5,
                offset: const Offset(0, 5),
              )
            else if (isHighlightedParent)
              BoxShadow(
                color: Brand.gold.withValues(alpha: 0.30),
                blurRadius: 14,
                offset: const Offset(0, 4),
              )
            else
              const BoxShadow(
                color: Color(0x16064E46),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 9, 10, 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  PersonAvatar(
                    person,
                    radius: 23,
                    borderColor: isSelfCard ? Brand.emerald : Brand.gold,
                    borderWidth: 2,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      localizedPersonName(context, person),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w800,
                                        color: Brand.navy,
                                        height: 1.15,
                                      ),
                                    ),
                                  ),
                                  if (person.gender == Gender.male ||
                                      person.gender == Gender.female) ...[
                                    const SizedBox(width: 3),
                                    AssetIcon(
                                      person.gender == Gender.male
                                          ? 'male_icon'
                                          : 'female_icon',
                                      width: 13,
                                      label: person.gender.label,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (isSelfCard) ...[
                              const SizedBox(width: 4),
                              _CompactYouPill(
                                label: l10n.youBadge.toUpperCase(),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 5),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2.5,
                          ),
                          decoration: BoxDecoration(
                            color: Brand.goldSoft.withValues(alpha: 0.72),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Brand.goldBorder.withValues(alpha: 0.7),
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            relText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Brand.amberDark,
                              height: 1.15,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Brand.softGreen,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Brand.mintBorder,
                                  width: 0.8,
                                ),
                              ),
                              child: Text(
                                person.generation == null
                                    ? l10n.unlinked
                                    : l10n.genShort(person.generation!),
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: Brand.emeraldDeep,
                                ),
                              ),
                            ),
                            if (yearText.isNotEmpty || placeText.isNotEmpty) ...[
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      if (yearText.isNotEmpty) ...[
                                        const WidgetSpan(
                                          alignment: PlaceholderAlignment.middle,
                                          child: Padding(
                                            padding: EdgeInsets.only(right: 2.5),
                                            child: Icon(
                                              Icons.calendar_today_rounded,
                                              size: 10.5,
                                              color: Brand.goldText,
                                            ),
                                          ),
                                        ),
                                        TextSpan(
                                          text: yearText,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: Brand.navy,
                                          ),
                                        ),
                                      ],
                                      if (yearText.isNotEmpty &&
                                          placeText.isNotEmpty)
                                        const TextSpan(text: '  '),
                                      if (placeText.isNotEmpty) ...[
                                        const WidgetSpan(
                                          alignment: PlaceholderAlignment.middle,
                                          child: Padding(
                                            padding: EdgeInsets.only(right: 1.5),
                                            child: Icon(
                                              Icons.location_on_rounded,
                                              size: 11,
                                              color: Brand.rose,
                                            ),
                                          ),
                                        ),
                                        TextSpan(
                                          text: placeText,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Brand.slate600,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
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

class _CompactYouPill extends StatelessWidget {
  const _CompactYouPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Brand.tealDeep,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Brand.gold, width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.workspace_premium_rounded,
            size: 10,
            color: Brand.goldBright,
          ),
          const SizedBox(width: 2.5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectorGraph {
  const _ConnectorGraph(this.connectors, this.hearts);

  final List<_ConnectorSpec> connectors;
  final List<_SpouseHeartPlacement> hearts;
}

_ConnectorGraph _buildConnectors({
  required List<Person> people,
  required TreeLayout layout,
  required double offsetX,
  required String? selectedId,
  required Set<String> highlightedParentIds,
}) {
  final connectors = <_ConnectorSpec>[];
  final hearts = <_SpouseHeartPlacement>[];
  final pos = <String, Offset>{
    for (final e in layout.positions.entries)
      e.key: e.value + Offset(offsetX, 0),
  };

  // Track whether both parents of any visible child form a horizontal couple.
  final coupleTrunkByPair = <String, Offset>{};
  final spouseBridgeMidByPair = <String, Offset>{};

  // Group children by exact sorted parent-ID set so each branch gets an
  // isolated horizontal bus lane (prevents overlapping rails across families).
  final childGroups = <String, (List<ParentLink>, List<Person>)>{};
  for (final child in people) {
    if (!pos.containsKey(child.id) || child.parents.isEmpty) continue;
    final visibleParents = [
      for (final link in child.parents)
        if (pos.containsKey(link.personId)) link,
    ];
    if (visibleParents.isEmpty) continue;
    final keyIds = [for (final l in visibleParents) l.personId]..sort();
    final key = keyIds.join('|');
    childGroups.putIfAbsent(key, () => (visibleParents, <Person>[])).$2.add(child);
  }

  // Track couples that have visible children so we draw their downward stem.
  final parentPairsWithChildren = <String>{};
  for (final entry in childGroups.values) {
    final pLinks = entry.$1;
    if (pLinks.length == 2) {
      final a = pLinks[0].personId;
      final b = pLinks[1].personId;
      final pairKey = a.compareTo(b) < 0 ? '$a:$b' : '$b:$a';
      parentPairsWithChildren.add(pairKey);
    }
  }

  // 1. Explicit spouse connections (`person.spouses` only).
  for (final (leftId, rightId) in layout.spousePairs) {
    final pLeft = pos[leftId];
    final pRight = pos[rightId];
    if (pLeft == null || pRight == null) continue;

    final pairKey =
        leftId.compareTo(rightId) < 0 ? '$leftId:$rightId' : '$rightId:$leftId';
    final isHighlighted = selectedId == leftId || selectedId == rightId;

    final sameRow = (pLeft.dy - pRight.dy).abs() < 4;
    final gapBetween = pRight.dx - (pLeft.dx + nodeSize.width);
    final isAdjacent = sameRow && gapBetween >= 8 && gapBetween <= spouseGap + 18;

    if (isAdjacent) {
      final lineY = pLeft.dy + nodeSize.height * 0.48;
      final start = Offset(pLeft.dx + nodeSize.width, lineY);
      final end = Offset(pRight.dx, lineY);
      final heartCenter = Offset((start.dx + end.dx) / 2, lineY);

      connectors.add(
        _ConnectorSpec(
          path: Path()
            ..moveTo(start.dx, start.dy)
            ..lineTo(end.dx, end.dy),
          kind: _ConnectorKind.spouse,
          startPoint: start,
          endPoint: end,
          highlighted: isHighlighted,
        ),
      );
      hearts.add(
        _SpouseHeartPlacement(center: heartCenter, highlighted: isHighlighted),
      );
      spouseBridgeMidByPair[pairKey] = heartCenter;

      if (parentPairsWithChildren.contains(pairKey)) {
        final leftBottom = Offset(
          pLeft.dx + nodeSize.width / 2,
          pLeft.dy + nodeSize.height,
        );
        final rightBottom = Offset(
          pRight.dx + nodeSize.width / 2,
          pRight.dy + nodeSize.height,
        );
        final bracketY = pLeft.dy + nodeSize.height + 16;
        final trunkTop = Offset(heartCenter.dx, bracketY);
        coupleTrunkByPair[pairKey] = trunkTop;

        // Clean U-bracket under both married parents + vertical stem from heart.
        final bracketPath = _coupleBracketPath(
          leftBottom,
          rightBottom,
          heartCenter,
          bracketY,
        );
        connectors.add(
          _ConnectorSpec(
            path: bracketPath,
            kind: _ConnectorKind.biological,
            startPoint: leftBottom,
            endPoint: rightBottom,
            highlighted: isHighlighted,
          ),
        );
      }
    } else {
      // Non-adjacent or cross-slot spouse bridge (e.g. multiple spouses).
      final start = Offset(
        pLeft.dx + nodeSize.width / 2,
        pLeft.dy + nodeSize.height,
      );
      final end = Offset(
        pRight.dx + nodeSize.width / 2,
        pRight.dy + nodeSize.height,
      );
      final bridgeY = math.max(start.dy, end.dy) + 18;
      final path = _roundedOrthogonalDownAndAcross(start, end, bridgeY);
      final heartCenter = Offset((start.dx + end.dx) / 2, bridgeY);
      connectors.add(
        _ConnectorSpec(
          path: path,
          kind: _ConnectorKind.spouse,
          startPoint: start,
          endPoint: end,
          highlighted: isHighlighted,
        ),
      );
      hearts.add(
        _SpouseHeartPlacement(center: heartCenter, highlighted: isHighlighted),
      );
      spouseBridgeMidByPair[pairKey] = heartCenter;
      if (parentPairsWithChildren.contains(pairKey)) {
        coupleTrunkByPair[pairKey] = heartCenter;
      }
    }
  }

  // 2. Assign non-overlapping horizontal distribution rail lanes per child row.
  final groupsByChildRowY = <double, List<(List<ParentLink>, List<Person>)>>{};
  for (final group in childGroups.values) {
    final rowY = pos[group.$2.first.id]!.dy;
    groupsByChildRowY.putIfAbsent(rowY, () => []).add(group);
  }

  for (final entry in groupsByChildRowY.entries) {
    final rowGroups = entry.value;
    // Sort left-to-right by average child X so rails remain visually balanced.
    rowGroups.sort((a, b) {
      double avgChildX(List<Person> list) =>
          list.map((c) => pos[c.id]!.dx).reduce((x, y) => x + y) / list.length;
      return avgChildX(a.$2).compareTo(avgChildX(b.$2));
    });

    for (var idx = 0; idx < rowGroups.length; idx++) {
      final (parentLinks, children) = rowGroups[idx];
      final laneSpread = rowGroups.length == 1
          ? 24.0
          : (16.0 + (idx % 4) * 7.0);

      // Pair trunk if two parents form a married couple.
      Offset? coupledTrunk;
      ParentType trunkType = ParentType.biological;
      if (parentLinks.length == 2) {
        final a = parentLinks[0].personId;
        final b = parentLinks[1].personId;
        final pairKey = a.compareTo(b) < 0 ? '$a:$b' : '$b:$a';
        coupledTrunk = coupleTrunkByPair[pairKey];
        if (parentLinks.any((l) => l.type == ParentType.step)) {
          trunkType = ParentType.step;
        } else if (parentLinks.any((l) => l.type == ParentType.adoptive)) {
          trunkType = ParentType.adoptive;
        }
      }

      if (coupledTrunk != null) {
        final kind = _kindFromParentType(trunkType);
        final busY = entry.key - laneSpread;
        final isBranchHighlighted =
            children.any((c) => c.id == selectedId) ||
            (selectedId != null &&
                (parentLinks[0].personId == selectedId ||
                    parentLinks[1].personId == selectedId));

        if (children.length == 1) {
          final childTop = pos[children.single.id]! + Offset(nodeSize.width / 2, 0);
          connectors.add(
            _ConnectorSpec(
              path: _roundedBranchPath(coupledTrunk, childTop, busY),
              kind: kind,
              startPoint: coupledTrunk,
              endPoint: childTop,
              highlighted:
                  isBranchHighlighted &&
                  (children.single.id == selectedId ||
                      highlightedParentIds.contains(parentLinks[0].personId) ||
                      selectedId == parentLinks[0].personId ||
                      selectedId == parentLinks[1].personId),
            ),
          );
        } else {
          // Shared trunk down to sibling bus, then individual smooth drops.
          final sortedChildren = [...children]
            ..sort((a, b) => pos[a.id]!.dx.compareTo(pos[b.id]!.dx));
          final minChildX = pos[sortedChildren.first.id]!.dx + nodeSize.width / 2;
          final maxChildX = pos[sortedChildren.last.id]!.dx + nodeSize.width / 2;
          final busLeft = math.min(minChildX, coupledTrunk.dx);
          final busRight = math.max(maxChildX, coupledTrunk.dx);

          final trunkAndBus = Path()
            ..moveTo(coupledTrunk.dx, coupledTrunk.dy)
            ..lineTo(coupledTrunk.dx, busY)
            ..moveTo(busLeft, busY)
            ..lineTo(busRight, busY);
          connectors.add(
            _ConnectorSpec(
              path: trunkAndBus,
              kind: kind,
              startPoint: coupledTrunk,
              endPoint: Offset(coupledTrunk.dx, busY),
              highlighted: isBranchHighlighted,
            ),
          );

          for (final child in sortedChildren) {
            final childTop = pos[child.id]! + Offset(nodeSize.width / 2, 0);
            final childHighlight =
                child.id == selectedId ||
                selectedId == parentLinks[0].personId ||
                selectedId == parentLinks[1].personId;
            connectors.add(
              _ConnectorSpec(
                path: Path()
                  ..moveTo(childTop.dx, busY)
                  ..lineTo(childTop.dx, childTop.dy),
                kind: kind,
                startPoint: Offset(childTop.dx, busY),
                endPoint: childTop,
                highlighted: childHighlight,
              ),
            );
          }
        }
      } else {
        // Individual parent -> child links (single parent or unmarried co-parents).
        for (var pIdx = 0; pIdx < parentLinks.length; pIdx++) {
          final link = parentLinks[pIdx];
          final pPos = pos[link.personId]!;
          final start = pPos + Offset(nodeSize.width / 2, nodeSize.height);
          final busY = entry.key - laneSpread - pIdx * 5;
          final kind = _kindFromParentType(link.type);

          for (final child in children) {
            final childTop = pos[child.id]! + Offset(nodeSize.width / 2, 0);
            final isHighlighted =
                child.id == selectedId || link.personId == selectedId;
            connectors.add(
              _ConnectorSpec(
                path: _roundedBranchPath(start, childTop, busY),
                kind: kind,
                startPoint: start,
                endPoint: childTop,
                highlighted: isHighlighted,
              ),
            );
          }
        }
      }
    }
  }

  return _ConnectorGraph(connectors, hearts);
}

_ConnectorKind _kindFromParentType(ParentType type) => switch (type) {
  ParentType.biological => _ConnectorKind.biological,
  ParentType.adoptive => _ConnectorKind.adoptive,
  ParentType.step => _ConnectorKind.step,
};

Path _coupleBracketPath(
  Offset leftBottom,
  Offset rightBottom,
  Offset heartCenter,
  double bracketY,
) {
  const r = 10.0;
  final path = Path()
    ..moveTo(heartCenter.dx, heartCenter.dy + 13)
    ..lineTo(heartCenter.dx, bracketY)
    ..moveTo(leftBottom.dx, leftBottom.dy)
    ..lineTo(leftBottom.dx, bracketY - r)
    ..quadraticBezierTo(leftBottom.dx, bracketY, leftBottom.dx + r, bracketY)
    ..lineTo(rightBottom.dx - r, bracketY)
    ..quadraticBezierTo(rightBottom.dx, bracketY, rightBottom.dx, bracketY - r)
    ..lineTo(rightBottom.dx, rightBottom.dy);
  return path;
}

Path _roundedOrthogonalDownAndAcross(Offset a, Offset b, double y) {
  const r = 10.0;
  final path = Path()..moveTo(a.dx, a.dy);
  if ((b.dx - a.dx).abs() < r * 2) {
    path
      ..lineTo(a.dx, y)
      ..lineTo(b.dx, y)
      ..lineTo(b.dx, b.dy);
    return path;
  }
  final dir = (b.dx - a.dx).sign;
  path
    ..lineTo(a.dx, y - r)
    ..quadraticBezierTo(a.dx, y, a.dx + r * dir, y)
    ..lineTo(b.dx - r * dir, y)
    ..quadraticBezierTo(b.dx, y, b.dx, y - r)
    ..lineTo(b.dx, b.dy);
  return path;
}

Path _roundedBranchPath(Offset start, Offset end, double midY) {
  final dx = end.dx - start.dx;
  if (dx.abs() < 3) {
    return Path()
      ..moveTo(start.dx, start.dy)
      ..lineTo(end.dx, end.dy);
  }
  final r = math.min(12.0, dx.abs() / 2);
  final dir = dx.sign;
  return Path()
    ..moveTo(start.dx, start.dy)
    ..lineTo(start.dx, midY - r)
    ..quadraticBezierTo(start.dx, midY, start.dx + r * dir, midY)
    ..lineTo(end.dx - r * dir, midY)
    ..quadraticBezierTo(end.dx, midY, end.dx, midY + r)
    ..lineTo(end.dx, end.dy);
}

class _LinksPainter extends CustomPainter {
  const _LinksPainter({required this.connectors});

  final List<_ConnectorSpec> connectors;

  @override
  void paint(Canvas canvas, Size size) {
    // Draw non-highlighted first, highlighted on top.
    for (final highlightedPass in [false, true]) {
      for (final spec in connectors) {
        if (spec.highlighted != highlightedPass) continue;
        final baseColor = switch (spec.kind) {
          _ConnectorKind.biological => Brand.emerald,
          _ConnectorKind.adoptive => Brand.teal,
          _ConnectorKind.step => Brand.gold,
          _ConnectorKind.spouse => Brand.gold,
        };
        final color = spec.highlighted
            ? (spec.kind == _ConnectorKind.spouse ? Brand.gold : Brand.emeraldDark)
            : baseColor;

        if (spec.highlighted) {
          canvas.drawPath(
            spec.path,
            Paint()
              ..color = Brand.gold.withValues(alpha: 0.34)
              ..strokeWidth = 6.2
              ..style = PaintingStyle.stroke
              ..strokeCap = StrokeCap.round
              ..strokeJoin = StrokeJoin.round,
          );
        }

        final paint = Paint()
          ..color = color.withValues(alpha: spec.highlighted ? 1.0 : 0.88)
          ..strokeWidth = spec.highlighted ? 3.1 : 2.3
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;

        if (spec.kind == _ConnectorKind.adoptive ||
            spec.kind == _ConnectorKind.step) {
          _drawDashed(
            canvas,
            spec.path,
            paint,
            spec.kind == _ConnectorKind.adoptive ? 8.0 : 4.5,
            5.0,
          );
        } else {
          canvas.drawPath(spec.path, paint);
        }

        if (spec.kind != _ConnectorKind.spouse) {
          canvas.drawCircle(
            spec.endPoint,
            spec.highlighted ? 4.2 : 3.2,
            Paint()..color = spec.highlighted ? Brand.gold : Brand.emerald,
          );
        }
      }
    }
  }

  void _drawDashed(
    Canvas canvas,
    Path path,
    Paint paint,
    double dash,
    double gap,
  ) {
    final step = dash + gap;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += step) {
        final end = math.min(metric.length, d + dash);
        if (end > d) {
          canvas.drawPath(metric.extractPath(d, end), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_LinksPainter old) => old.connectors != connectors;
}

class _BotanicalBackdropPainter extends CustomPainter {
  const _BotanicalBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final leafPaint = Paint()
      ..color = Brand.emerald.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill;
    final stemPaint = Paint()
      ..color = Brand.emerald.withValues(alpha: 0.16)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    void drawSprig(Offset origin, double dirX) {
      final stem = Path()
        ..moveTo(origin.dx, origin.dy)
        ..quadraticBezierTo(
          origin.dx + 34 * dirX,
          origin.dy - 14,
          origin.dx + 66 * dirX,
          origin.dy - 36,
        );
      canvas.drawPath(stem, stemPaint);
      for (var i = 1; i <= 5; i++) {
        final t = i / 5.5;
        final cx = origin.dx + 64 * t * dirX;
        final cy = origin.dy - 34 * t;
        canvas.save();
        canvas.translate(cx, cy);
        canvas.rotate(0.55 * dirX * (i.isEven ? 1 : -0.55));
        canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: 15, height: 6.5),
          leafPaint,
        );
        canvas.restore();
      }
    }

    drawSprig(const Offset(4, 72), 1);
    drawSprig(Offset(size.width - 4, 86), -1);

    // Subtle soft-green rolling ground silhouette at the bottom.
    final hillPaint = Paint()
      ..color = Brand.emerald.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    final hill = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height - 54)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height - 86,
        size.width * 0.55,
        size.height - 46,
      )
      ..quadraticBezierTo(
        size.width * 0.82,
        size.height - 14,
        size.width,
        size.height - 62,
      )
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(hill, hillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LayoutOptionTile extends StatelessWidget {
  const _LayoutOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.softGreen : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? Brand.emerald : Brand.mintBorder,
          width: selected ? 1.8 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: selected ? Brand.emeraldDeep : Brand.tealDeep,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Brand.navy,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Brand.slate600),
        ),
        trailing: selected
            ? const Icon(Icons.check_circle_rounded, color: Brand.emerald)
            : null,
      ),
    );
  }
}

class _FilterHeading extends StatelessWidget {
  const _FilterHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: Brand.emeraldDeep,
        ),
      ),
    );
  }
}

class _EmptyTreeState extends StatelessWidget {
  const _EmptyTreeState({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Brand.mintBorder),
            boxShadow: Brand.cardShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.park_outlined, size: 48, color: Brand.emerald),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: Brand.headingFont,
                  fontFamilyFallback: Brand.fontFallbacks,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Brand.navy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyFilteredState extends StatelessWidget {
  const _EmptyFilteredState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.noMatchingMembers,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Brand.navy,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onReset,
              child: Text(l10n.resetFilters),
            ),
          ],
        ),
      ),
    );
  }
}
