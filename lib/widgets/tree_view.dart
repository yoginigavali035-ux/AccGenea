import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import '../state/auth_controller.dart';
import '../state/tree_controller.dart';
import '../state/tree_layout_controller.dart';
import 'brand_art.dart';
import 'common.dart';
import 'people_list_view.dart';
import 'tree_layout.dart';
import 'tree_layout_sheet.dart';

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

/// Interactive AccGenea Family Tree view supporting five layouts:
/// Classic, Horizontal, Radial, Compact Hierarchy, and Generation Card Tree.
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
    this.layoutScope = TreeLayoutScope.user,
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
  final TreeLayoutScope layoutScope;

  @override
  State<TreeView> createState() => _TreeViewState();
}

class _TreeViewState extends State<TreeView> with SingleTickerProviderStateMixin {
  static const _minScale = 0.14;
  static const _maxScale = 2.2;
  static const _zoomStep = 0.16;
  static const _canvasLeftPad = 24.0;
  static const _canvasRightPad = 92.0;
  static const _canvasBottomPad = 128.0;

  final _transformController = TransformationController();
  late final AnimationController _animController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
  );
  Animation<Matrix4>? _matrixAnim;

  TreeLayoutController? _layoutController;
  TreeLayoutMode _localLayoutMode = TreeLayoutMode.classic;
  bool _layoutSelectorOpen = false;
  String? _radialFocusId;

  int? _localGeneration;
  PeopleFilter _localFilter = const PeopleFilter();

  late List<Person> _fullPeople;
  late List<Person> _filteredPeople;
  late TreeLayout _layout;
  String? _resolvedSelfId;

  double _viewportW = 0;
  double _viewportH = 0;
  bool _pendingInitialFit = true;
  bool _userAdjustedViewport = false;
  String? _lastAutoFocusedId;

  // Cached connector geometry so pan/zoom/search rebuilds never re-allocate Paths.
  _ConnectorGraph? _cachedGraph;
  TreeLayout? _cachedGraphLayout;
  double? _cachedGraphOffsetX;
  String? _cachedGraphHighlightId;

  TreeLayoutMode get _effectiveLayoutMode =>
      _layoutController?.modeFor(widget.layoutScope) ?? _localLayoutMode;

  int? get _effectiveGeneration =>
      widget.onGenerationChanged != null
      ? widget.selectedGeneration
      : _localGeneration;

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
    TreeLayoutController? nextLayoutController;
    try {
      nextLayoutController = Provider.of<TreeLayoutController?>(
        context,
        listen: false,
      );
    } on ProviderNotFoundException {
      nextLayoutController = null;
    }

    if (!identical(nextLayoutController, _layoutController)) {
      _layoutController?.removeListener(_onLayoutControllerChanged);
      _layoutController = nextLayoutController;
      _layoutController?.addListener(_onLayoutControllerChanged);
      if (_layoutController != null &&
          _layoutController!.modeFor(widget.layoutScope) != _layout.mode) {
        _localLayoutMode = _layoutController!.modeFor(widget.layoutScope);
        _recomputeLayoutOnly();
        _pendingInitialFit = true;
      }
    }

    final prevSelf = _resolvedSelfId;
    _recomputeSelfId();
    if (prevSelf != _resolvedSelfId) {
      if (_effectiveLayoutMode == TreeLayoutMode.radial &&
          _radialFocusId == null) {
        _recomputeLayoutOnly();
        _pendingInitialFit = true;
      }
      setState(() {});
    }
  }

  void _onLayoutControllerChanged() {
    if (!mounted || _layoutController == null) return;
    final nextMode = _layoutController!.modeFor(widget.layoutScope);
    if (nextMode != _localLayoutMode) {
      setState(() {
        _localLayoutMode = nextMode;
        _recomputeLayoutOnly();
        _pendingInitialFit = true;
      });
    }
  }

  @override
  void didUpdateWidget(covariant TreeView old) {
    super.didUpdateWidget(old);
    final oldFull = old.allPeople ?? old.people;
    final newFull = widget.allPeople ?? widget.people;
    final dataChanged =
        !identical(oldFull, newFull) ||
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
        _userAdjustedViewport = false;
      }
    }

    if (widget.selectedPersonId != old.selectedPersonId &&
        widget.selectedPersonId != null &&
        widget.selectedPersonId != _lastAutoFocusedId) {
      _lastAutoFocusedId = widget.selectedPersonId;
      if (_effectiveLayoutMode == TreeLayoutMode.radial &&
          _radialFocusId != widget.selectedPersonId &&
          _filteredPeople.any((p) => p.id == widget.selectedPersonId)) {
        _radialFocusId = widget.selectedPersonId;
        _recomputeLayoutOnly();
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          if (_effectiveLayoutMode == TreeLayoutMode.radial) {
            _focusRadialCenter();
          } else {
            _focusPerson(widget.selectedPersonId!, preferUpperCenter: true);
          }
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

  String? _effectiveRadialFocusId() {
    if (_filteredPeople.isEmpty) return null;
    if (_radialFocusId != null &&
        _filteredPeople.any((p) => p.id == _radialFocusId)) {
      return _radialFocusId;
    }
    if (widget.selectedPersonId != null &&
        _filteredPeople.any((p) => p.id == widget.selectedPersonId)) {
      return widget.selectedPersonId;
    }
    if (_resolvedSelfId != null &&
        _filteredPeople.any((p) => p.id == _resolvedSelfId)) {
      return _resolvedSelfId;
    }
    return _filteredPeople.first.id;
  }

  void _recomputeLayoutOnly() {
    _layout = layoutTreeForMode(
      _filteredPeople,
      _effectiveLayoutMode,
      focusPersonId: _effectiveRadialFocusId(),
    );
  }

  void _recomputeData() {
    _fullPeople = widget.allPeople ?? widget.people;
    _recomputeSelfId();
    final gen = _effectiveGeneration;
    final filter = _effectiveFilter;
    if (widget.allPeople == null && gen == null && filter.count == 0) {
      _filteredPeople = widget.people;
    } else {
      _filteredPeople = [
        for (final p in _fullPeople)
          if ((gen == null || p.generation == gen) && filter.matches(p)) p,
      ];
    }
    _recomputeLayoutOnly();
  }

  @override
  void dispose() {
    _layoutController?.removeListener(_onLayoutControllerChanged);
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
      _transformController.value.storage[0].clamp(_minScale, _maxScale);

  void _stepZoom(double delta) {
    if (_viewportW <= 0 || _viewportH <= 0) return;
    _userAdjustedViewport = true;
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
      ..scaleByDouble(scale, scale, scale, 1);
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

  Rect _usableViewportRect() {
    const left = 14.0;
    // Leave clearance for right-side floating pills (Layout, Filters, Center on Me).
    const rightReserve = 86.0;
    const top = 10.0;
    final bottomReserve = widget.onAddRelative != null ? 68.0 : 14.0;
    final w = math.max(120.0, _viewportW - left - rightReserve);
    final h = math.max(140.0, _viewportH - top - bottomReserve);
    return Rect.fromLTWH(left, top, w, h);
  }

  void _setMatrix(double tx, double ty, double scale, {required bool animate}) {
    final matrix = Matrix4.identity()
      ..translateByDouble(tx, ty, 0, 1)
      ..scaleByDouble(scale, scale, scale, 1);
    if (animate) {
      _animateToMatrix(matrix);
    } else {
      _transformController.value = matrix;
    }
  }

  void _fitAll({bool animate = true}) {
    if (_viewportW <= 0 || _viewportH <= 0 || _layout.positions.isEmpty) return;
    _userAdjustedViewport = true;
    final canvasSize = _canvasSize();
    final originX = _treeOriginX(canvasSize);
    final rect = _usableViewportRect();
    final contentW = math.max(1.0, _layout.size.width + 20);
    final contentH = math.max(1.0, _layout.size.height + 20);
    final fitScale = math
        .min(rect.width / contentW, rect.height / contentH)
        .clamp(_minScale, 1.0);

    final treeCenterX = originX + _layout.size.width / 2;
    final treeCenterY = _layout.size.height / 2;
    final targetTx = rect.center.dx - treeCenterX * fitScale;
    final targetTy = rect.center.dy - treeCenterY * fitScale;
    _setMatrix(targetTx, targetTy, fitScale, animate: animate);
  }

  void _applyInitialViewport({bool animate = false}) {
    if (_viewportW <= 0 || _viewportH <= 0 || _layout.positions.isEmpty) return;
    final canvasSize = _canvasSize();
    final originX = _treeOriginX(canvasSize);
    final rect = _usableViewportRect();
    final contentW = math.max(1.0, _layout.size.width + 20);
    final contentH = math.max(1.0, _layout.size.height + 20);
    final rawFitScale = math.min(rect.width / contentW, rect.height / contentH);
    final isCompact =
        _layout.mode == TreeLayoutMode.compact ||
        _layout.mode == TreeLayoutMode.radial;
    final readableMinScale = isCompact
        ? 0.58
        : (_layout.mode == TreeLayoutMode.generationCard ? 0.52 : 0.48);

    if (rawFitScale >= readableMinScale) {
      final scale = rawFitScale.clamp(readableMinScale, 1.0);
      final treeCenterX = originX + _layout.size.width / 2;
      final treeCenterY = _layout.size.height / 2;
      final tx = rect.center.dx - treeCenterX * scale;
      final ty = rect.center.dy - treeCenterY * scale;
      _setMatrix(tx, ty, scale, animate: animate);
      return;
    }

    // Large or wide families: keep cards immediately readable rather than
    // compressing them into a tiny strip, and center on the primary branch.
    final verticalFit = rect.height / contentH;
    final scale = math
        .max(readableMinScale, math.min(0.76, verticalFit))
        .clamp(readableMinScale, 0.85);

    late final Offset anchorScene;
    late final Offset anchorScreen;
    if (_layout.mode == TreeLayoutMode.radial && _layout.radialCenter != null) {
      anchorScene = _layout.radialCenter! + Offset(originX, 0);
      anchorScreen = rect.center;
    } else if (_layout.mode == TreeLayoutMode.horizontal) {
      anchorScene = Offset(originX, _layout.size.height / 2);
      anchorScreen = Offset(rect.left + 12, rect.center.dy);
    } else {
      final selfPos = _resolvedSelfId != null
          ? _layout.positions[_resolvedSelfId!]
          : null;
      double anchorX;
      if (selfPos != null) {
        anchorX = originX + selfPos.dx + _layout.cardSize.width / 2;
      } else if (_layout.rows.isNotEmpty && _layout.rows.first.people.isNotEmpty) {
        final topRow = _layout.rows.first.people;
        final minTopX = topRow
            .map((p) => _layout.positions[p.id]!.dx)
            .reduce(math.min);
        final maxTopX = topRow
            .map((p) => _layout.positions[p.id]!.dx + _layout.cardSize.width)
            .reduce(math.max);
        anchorX = originX + (minTopX + maxTopX) / 2;
      } else {
        anchorX = originX + _layout.size.width / 2;
      }

      if (_layout.size.height * scale <= rect.height) {
        anchorScene = Offset(anchorX, _layout.size.height / 2);
        anchorScreen = rect.center;
      } else {
        anchorScene = Offset(anchorX, 0);
        anchorScreen = Offset(rect.center.dx, rect.top + 10);
      }
    }

    final tx = anchorScreen.dx - anchorScene.dx * scale;
    final ty = anchorScreen.dy - anchorScene.dy * scale;
    _setMatrix(tx, ty, scale, animate: animate);
  }

  void _focusRadialCenter() {
    final focusId = _layout.radialCenterId;
    if (focusId == null) return;
    _focusPerson(focusId, preferUpperCenter: false);
  }

  void _focusPerson(String personId, {bool preferUpperCenter = false}) {
    if (_viewportW <= 0 || _viewportH <= 0) return;
    final pos = _layout.positions[personId];
    if (pos == null) return;
    _userAdjustedViewport = true;

    final canvasSize = _canvasSize();
    final originX = _treeOriginX(canvasSize);
    final cardSize = _layout.cardSize;
    final cardCenter =
        pos + Offset(originX + cardSize.width / 2, cardSize.height / 2);
    final targetScale = math.max(_currentScale, 0.88).clamp(_minScale, _maxScale);
    final rect = _usableViewportRect();
    final screenCenterY =
        preferUpperCenter ? rect.top + rect.height * 0.34 : rect.center.dy;
    final screenCenterX = rect.center.dx;
    final tx = screenCenterX - cardCenter.dx * targetScale;
    final ty = screenCenterY - cardCenter.dy * targetScale;
    _animateToMatrix(_buildMatrix(targetScale, tx, ty));
  }

  void _centerOnMe() {
    final selfId = _resolvedSelfId;
    if (selfId == null) return;

    if (!_layout.positions.containsKey(selfId)) {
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
      if (_effectiveLayoutMode == TreeLayoutMode.radial) {
        _radialFocusId = selfId;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_effectiveLayoutMode == TreeLayoutMode.radial) {
          setState(() {
            _radialFocusId = selfId;
            _recomputeData();
          });
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _focusPerson(selfId);
          });
        } else {
          _focusPerson(selfId);
        }
      });
      return;
    }

    if (_effectiveLayoutMode == TreeLayoutMode.radial &&
        _layout.radialCenterId != selfId) {
      setState(() {
        _radialFocusId = selfId;
        _recomputeLayoutOnly();
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusPerson(selfId);
      });
      return;
    }
    _focusPerson(selfId);
  }

  void _handleCardTap(Person person) {
    if (_effectiveLayoutMode == TreeLayoutMode.radial &&
        _radialFocusId != person.id) {
      setState(() {
        _radialFocusId = person.id;
        _recomputeLayoutOnly();
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusRadialCenter();
      });
    }
    widget.onSelect(person);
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
    setState(() => _layoutSelectorOpen = true);
    final chosen = await showTreeLayoutSelector(
      context,
      currentMode: _effectiveLayoutMode,
    );
    if (!mounted) return;
    setState(() => _layoutSelectorOpen = false);

    if (chosen != null && chosen != _effectiveLayoutMode) {
      if (chosen == TreeLayoutMode.radial) {
        _radialFocusId =
            widget.selectedPersonId ?? _resolvedSelfId ?? _filteredPeople.firstOrNull?.id;
      }
      _localLayoutMode = chosen;
      await _layoutController?.setMode(chosen, scope: widget.layoutScope);
      if (!mounted) return;
      setState(() {
        _recomputeLayoutOnly();
        _pendingInitialFit = true;
        _userAdjustedViewport = false;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _applyInitialViewport(animate: true);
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
                      final normalizedGen = draft.generations.length == 1
                          ? draft.generations.single
                          : null;
                      final cleanFilter =
                          normalizedGen != null &&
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
                    // Active tree layout canvas.
                    Positioned.fill(
                      child: _filteredPeople.isEmpty
                          ? _EmptyFilteredState(
                              onReset: () {
                                _setGeneration(null);
                                _setFilter(const PeopleFilter());
                              },
                            )
                          : _buildDiagramCanvas(),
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
                              if (_resolvedSelfId != null) ...[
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
                                active: _layoutSelectorOpen,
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
    final dropdown = _GenerationDropdown(
      selectedGeneration: selectedGen,
      generations: generations,
      counts: counts,
      totalCount: _fullPeople.length,
      onSelected: _setGeneration,
    );

    final zoomBar = _filteredPeople.isNotEmpty
        ? _ZoomControlBar(
            controller: _transformController,
            minScale: _minScale,
            maxScale: _maxScale,
            onZoomOut: () => _stepZoom(-_zoomStep),
            onZoomIn: () => _stepZoom(_zoomStep),
            onFitAll: _fitAll,
          )
        : const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final singleRow = constraints.maxWidth >= 384;
        return MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.1,
          child: Container(
            color: Brand.ivory,
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: singleRow
                ? Row(
                    children: [
                      Flexible(child: dropdown),
                      if (_filteredPeople.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 1,
                          height: 22,
                          color: const Color(0xFFD6E5DD),
                        ),
                        const SizedBox(width: 8),
                        zoomBar,
                      ],
                    ],
                  )
                : Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      dropdown,
                      if (_filteredPeople.isNotEmpty) zoomBar,
                    ],
                  ),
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
        final sizeChanged =
            (_viewportW - vw).abs() > 1 || (_viewportH - vh).abs() > 1;
        _viewportW = vw;
        _viewportH = vh;

        if (_pendingInitialFit || (sizeChanged && !_userAdjustedViewport)) {
          _pendingInitialFit = false;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            _applyInitialViewport(animate: false);
          });
        }

        final canvasSize = _canvasSize();
        final originX = _treeOriginX(canvasSize);
        final mode = _layout.mode;
        final highlightId =
            widget.selectedPersonId ??
            (mode == TreeLayoutMode.radial ? _layout.radialCenterId : null);
        final selected = highlightId == null
            ? null
            : _fullPeople.cast<Person?>().firstWhere(
                (p) => p?.id == highlightId,
                orElse: () => null,
              );
        final highlightedParents = selected == null
            ? const <String>{}
            : {for (final l in selected.parents) l.personId};

        final graph = _getCachedConnectors(
          originX: originX,
          highlightId: highlightId,
          highlightedParents: highlightedParents,
        );

        final isCompactCard =
            mode == TreeLayoutMode.compact || mode == TreeLayoutMode.radial;
        final heartRadius = isCompactCard ? 11.0 : 13.0;

        return InteractiveViewer(
          transformationController: _transformController,
          constrained: false,
          boundaryMargin: const EdgeInsets.all(140),
          minScale: _minScale,
          maxScale: _maxScale,
          panEnabled: true,
          scaleEnabled: true,
          onInteractionStart: (_) => _userAdjustedViewport = true,
          child: SizedBox(
            width: canvasSize.width,
            height: canvasSize.height,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // 0. Concentric guide rings for Radial layout.
                if (mode == TreeLayoutMode.radial &&
                    _layout.radialCenter != null)
                  Positioned.fill(
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: _RadialRingsPainter(
                          center: _layout.radialCenter! + Offset(originX, 0),
                          radii: _layout.ringRadii,
                        ),
                      ),
                    ),
                  ),
                // 0b. Generation section bands for Generation Card Tree.
                if (mode == TreeLayoutMode.generationCard)
                  for (final row in _layout.rows)
                    if (row.people.isNotEmpty)
                      _buildGenerationSectionBand(row, originX),
                // 1. Relationship connectors.
                Positioned.fill(
                  child: RepaintBoundary(
                    child: CustomPaint(
                      painter: _LinksPainter(connectors: graph.connectors),
                    ),
                  ),
                ),
                  // 2. Generation banners (Classic / Compact / Generation Card rows or Horizontal columns).
                  if (mode == TreeLayoutMode.classic ||
                      mode == TreeLayoutMode.compact ||
                      mode == TreeLayoutMode.generationCard)
                    for (final row in _layout.rows)
                      if (row.showBanner)
                        _GenerationBanner(
                          generation: row.generation,
                          memberCount: row.people.length,
                          topY:
                              row.topY -
                              (mode == TreeLayoutMode.compact
                                  ? 40
                                  : (mode == TreeLayoutMode.generationCard
                                        ? 56
                                        : 52)),
                          canvasWidth: canvasSize.width,
                          compact: mode == TreeLayoutMode.compact,
                        ),
                  if (mode == TreeLayoutMode.horizontal)
                    for (final col in _layout.columns)
                      _ColumnGenerationBanner(
                        generation: col.generation,
                        memberCount: col.people.length,
                        leftX: originX + col.leftX,
                        columnWidth: _layout.cardSize.width,
                      ),
                  // 3. Explicit spouse heart indicators.
                  for (final heart in graph.hearts)
                    Positioned(
                      left: heart.center.dx - heartRadius,
                      top: heart.center.dy - heartRadius,
                      child: _SpouseHeartBadge(
                        highlighted: heart.highlighted,
                        size: heartRadius * 2,
                      ),
                    ),
                  // 4. Family member cards (using the exact same people list across all modes).
                  for (final person in _filteredPeople)
                    if (_layout.positions[person.id] case final rawPos?)
                      _buildPositionedCard(
                        person: person,
                        pos: rawPos + Offset(originX, 0),
                        cardSize: _layout.cardSize,
                        compact: isCompactCard,
                        isSelfCard:
                            _resolvedSelfId != null &&
                            person.id == _resolvedSelfId,
                        isSelected: widget.selectedPersonId == person.id,
                        isRadialCenter:
                            mode == TreeLayoutMode.radial &&
                            _layout.radialCenterId == person.id,
                        isHighlightedParent:
                            highlightedParents.contains(person.id),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }

  _ConnectorGraph _getCachedConnectors({
    required double originX,
    required String? highlightId,
    required Set<String> highlightedParents,
  }) {
    final cached = _cachedGraph;
    if (cached != null &&
        identical(_cachedGraphLayout, _layout) &&
        _cachedGraphOffsetX == originX &&
        _cachedGraphHighlightId == highlightId) {
      return cached;
    }
    final built = _buildConnectorsForMode(
      people: _filteredPeople,
      layout: _layout,
      offsetX: originX,
      selectedId: highlightId,
      highlightedParentIds: highlightedParents,
    );
    _cachedGraph = built;
    _cachedGraphLayout = _layout;
    _cachedGraphOffsetX = originX;
    _cachedGraphHighlightId = highlightId;
    return built;
  }

  Widget _buildGenerationSectionBand(TreeRow row, double originX) {
    final xs = [
      for (final p in row.people)
        if (_layout.positions[p.id] case final pos?) pos.dx,
    ];
    if (xs.isEmpty) return const SizedBox.shrink();
    final minX = xs.reduce(math.min) + originX - 14;
    final maxX =
        xs.reduce(math.max) + originX + _layout.cardSize.width + 14;
    return Positioned(
      left: minX,
      top: row.topY - 12,
      width: maxX - minX,
      height: _layout.cardSize.height + 24,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.48),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Brand.mintBorder.withValues(alpha: 0.72),
              width: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPositionedCard({
    required Person person,
    required Offset pos,
    required Size cardSize,
    required bool compact,
    required bool isSelfCard,
    required bool isSelected,
    required bool isRadialCenter,
    required bool isHighlightedParent,
  }) {
    final emphasized = isSelected || isRadialCenter;
    Widget card = _layout.mode == TreeLayoutMode.generationCard
        ? _GenerationMemberCard(
            person: person,
            isSelfCard: isSelfCard,
            isSelected: emphasized,
            isHighlightedParent: isHighlightedParent,
            onTap: () => _handleCardTap(person),
          )
        : _TreeMemberCard(
            person: person,
            compact: compact,
            isSelfCard: isSelfCard,
            isSelected: emphasized,
            isHighlightedParent: isHighlightedParent,
            onTap: () => _handleCardTap(person),
          );
    if (emphasized) {
      card = Transform.scale(scale: 1.03, child: card);
    }
    return Positioned.fromRect(rect: pos & cardSize, child: card);
  }
}

class _GenerationDropdown extends StatelessWidget {
  const _GenerationDropdown({
    required this.selectedGeneration,
    required this.generations,
    required this.counts,
    required this.totalCount,
    required this.onSelected,
  });

  static const _allSentinel = -1;

  final int? selectedGeneration;
  final List<int> generations;
  final Map<int, int> counts;
  final int totalCount;
  final ValueChanged<int?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedLabel = selectedGeneration == null
        ? l10n.allGenerations
        : l10n.generationN(selectedGeneration!);

    PopupMenuItem<int> buildItem(
      int value,
      String label,
      int count,
      bool isActive,
    ) {
      return PopupMenuItem<int>(
        value: value,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isActive ? Brand.softGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(
                isActive ? Icons.check_rounded : Icons.layers_outlined,
                size: 16,
                color: isActive ? Brand.emeraldDark : Brand.slate500,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                    color: isActive ? Brand.emeraldDeep : Brand.navy,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: isActive ? Brand.emerald : Brand.ivoryWarm,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isActive ? Colors.white : Brand.tealDeep,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return PopupMenuButton<int>(
      tooltip: l10n.generationHeading,
      initialValue: selectedGeneration ?? _allSentinel,
      color: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Brand.mintBorder),
      ),
      onSelected: (value) => onSelected(value == _allSentinel ? null : value),
      itemBuilder: (_) => [
        buildItem(
          _allSentinel,
          l10n.allGenerations,
          totalCount,
          selectedGeneration == null,
        ),
        for (final g in generations)
          buildItem(
            g,
            l10n.generationN(g),
            counts[g] ?? 0,
            selectedGeneration == g,
          ),
      ],
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selectedGeneration != null
                ? Brand.emerald
                : const Color(0xFFD6E5DD),
            width: selectedGeneration != null ? 1.4 : 1.1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x10064E46),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                selectedLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Brand.tealDeep,
                ),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: Brand.tealDeep,
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoomControlBar extends StatefulWidget {
  const _ZoomControlBar({
    required this.controller,
    required this.minScale,
    required this.maxScale,
    required this.onZoomOut,
    required this.onZoomIn,
    required this.onFitAll,
  });

  final TransformationController controller;
  final double minScale;
  final double maxScale;
  final VoidCallback onZoomOut;
  final VoidCallback onZoomIn;
  final VoidCallback onFitAll;

  @override
  State<_ZoomControlBar> createState() => _ZoomControlBarState();
}

class _ZoomControlBarState extends State<_ZoomControlBar> {
  late int _percent;
  late bool _canZoomOut;
  late bool _canZoomIn;

  @override
  void initState() {
    super.initState();
    _syncMetrics(notify: false);
    widget.controller.addListener(_onMatrixChanged);
  }

  @override
  void didUpdateWidget(covariant _ZoomControlBar old) {
    super.didUpdateWidget(old);
    if (!identical(old.controller, widget.controller)) {
      old.controller.removeListener(_onMatrixChanged);
      widget.controller.addListener(_onMatrixChanged);
      _syncMetrics(notify: false);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onMatrixChanged);
    super.dispose();
  }

  void _onMatrixChanged() => _syncMetrics(notify: true);

  void _syncMetrics({required bool notify}) {
    final scale = widget.controller.value.storage[0].clamp(
      widget.minScale,
      widget.maxScale,
    );
    final nextPct = (scale * 100).round();
    final nextOut = scale > widget.minScale + 0.02;
    final nextIn = scale < widget.maxScale - 0.02;
    if (!notify) {
      _percent = nextPct;
      _canZoomOut = nextOut;
      _canZoomIn = nextIn;
      return;
    }
    if (nextPct != _percent ||
        nextOut != _canZoomOut ||
        nextIn != _canZoomIn) {
      setState(() {
        _percent = nextPct;
        _canZoomOut = nextOut;
        _canZoomIn = nextIn;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return _ZoomControlRow(
      percent: _percent,
      canZoomOut: _canZoomOut,
      canZoomIn: _canZoomIn,
      onZoomOut: widget.onZoomOut,
      onZoomIn: widget.onZoomIn,
      onFitAll: widget.onFitAll,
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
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
    this.active = false,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String tooltip;
  final VoidCallback onTap;
  final int badgeCount;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final bgColor = active
        ? Brand.tealDeep
        : Colors.white.withValues(alpha: 0.96);
    final fgColor = active ? Colors.white : Brand.navy;
    final effectiveIconColor = active ? Colors.white : iconColor;

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.1,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: active
                  ? Brand.emerald
                  : (badgeCount > 0 ? Brand.emerald : const Color(0xFFD6E5DD)),
              width: (active || badgeCount > 0) ? 1.4 : 1,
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
                        Icon(icon, size: 20, color: effectiveIconColor),
                        const SizedBox(height: 3),
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: fgColor,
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
    this.compact = false,
  });

  final int? generation;
  final int memberCount;
  final double topY;
  final double canvasWidth;
  final bool compact;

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
          width: math.max(
            240.0,
            math.min(canvasWidth - 24, compact ? 360 : 430),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 1.3,
                  color: Brand.gold.withValues(alpha: 0.65),
                ),
              ),
              Flexible(
                flex: 0,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: math.max(
                      180.0,
                      math.min(canvasWidth - 48, compact ? 320 : 390),
                    ),
                  ),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: EdgeInsets.symmetric(
                      horizontal: compact ? 11 : 14,
                      vertical: compact ? 3.5 : 5,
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
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        fontSize: compact ? 10 : 11.5,
                        color: Brand.navy,
                      ),
                    ),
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

class _ColumnGenerationBanner extends StatelessWidget {
  const _ColumnGenerationBanner({
    required this.generation,
    required this.memberCount,
    required this.leftX,
    required this.columnWidth,
  });

  final int? generation;
  final int memberCount;
  final double leftX;
  final double columnWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final genText = generation == null
        ? l10n.unlinkedMembers
        : l10n.generationN(generation!);
    return Positioned(
      left: leftX,
      top: 10,
      width: columnWidth,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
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
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textScaler: TextScaler.noScaling,
            style: const TextStyle(fontSize: 11, color: Brand.navy),
          ),
        ),
      ),
    );
  }
}

class _SpouseHeartBadge extends StatelessWidget {
  const _SpouseHeartBadge({required this.highlighted, this.size = 26});

  final bool highlighted;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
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
          size: size * 0.54,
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
    this.compact = false,
  });

  final Person person;
  final bool isSelfCard;
  final bool isSelected;
  final bool isHighlightedParent;
  final VoidCallback onTap;
  final bool compact;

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
          borderRadius: BorderRadius.circular(compact ? 14 : 18),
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
          borderRadius: BorderRadius.circular(compact ? 14 : 18),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                compact ? 7 : 10,
                compact ? 6 : 9,
                compact ? 7 : 10,
                compact ? 6 : 9,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  PersonAvatar(
                    person,
                    radius: compact ? 17 : 23,
                    borderColor: isSelfCard ? Brand.emerald : Brand.gold,
                    borderWidth: compact ? 1.6 : 2,
                    isSelfOverride: isSelfCard,
                  ),
                  SizedBox(width: compact ? 6 : 9),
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
                                      style: TextStyle(
                                        fontSize: compact ? 11.5 : 13.5,
                                        fontWeight: FontWeight.w800,
                                        color: Brand.navy,
                                        height: 1.15,
                                      ),
                                    ),
                                  ),
                                  if (person.gender == Gender.male ||
                                      person.gender == Gender.female) ...[
                                    const SizedBox(width: 2.5),
                                    AssetIcon(
                                      person.gender == Gender.male
                                          ? 'male_icon'
                                          : 'female_icon',
                                      width: compact ? 10.5 : 13,
                                      label: person.gender.label,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (isSelfCard) ...[
                              const SizedBox(width: 3),
                              _CompactYouPill(
                                label: l10n.youBadge.toUpperCase(),
                                compact: compact,
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: compact ? 3 : 5),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: compact ? 6 : 8,
                            vertical: compact ? 1.5 : 2.5,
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
                            style: TextStyle(
                              fontSize: compact ? 9 : 10.5,
                              fontWeight: FontWeight.w700,
                              color: Brand.amberDark,
                              height: 1.15,
                            ),
                          ),
                        ),
                        SizedBox(height: compact ? 3.5 : 6),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: compact ? 5.5 : 7,
                                vertical: compact ? 1.5 : 2,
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
                                style: TextStyle(
                                  fontSize: compact ? 8.5 : 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: Brand.emeraldDeep,
                                ),
                              ),
                            ),
                            if (yearText.isNotEmpty ||
                                (!compact && placeText.isNotEmpty)) ...[
                              SizedBox(width: compact ? 4 : 5),
                              Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      if (yearText.isNotEmpty) ...[
                                        WidgetSpan(
                                          alignment: PlaceholderAlignment.middle,
                                          child: Padding(
                                            padding: const EdgeInsets.only(right: 2),
                                            child: Icon(
                                              Icons.calendar_today_rounded,
                                              size: compact ? 9 : 10.5,
                                              color: Brand.goldText,
                                            ),
                                          ),
                                        ),
                                        TextSpan(
                                          text: yearText,
                                          style: TextStyle(
                                            fontSize: compact ? 8.8 : 10,
                                            fontWeight: FontWeight.w600,
                                            color: Brand.navy,
                                          ),
                                        ),
                                      ],
                                      if (!compact &&
                                          yearText.isNotEmpty &&
                                          placeText.isNotEmpty)
                                        const TextSpan(text: '  '),
                                      if (!compact && placeText.isNotEmpty) ...[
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

class _GenerationMemberCard extends StatelessWidget {
  const _GenerationMemberCard({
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
        : (isHighlightedParent ? Brand.gold : Brand.emerald.withValues(alpha: 0.45));
    final borderWidth = (isSelfCard || isSelected || isHighlightedParent)
        ? 2.2
        : 1.3;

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
                color: Brand.emerald.withValues(alpha: isSelected ? 0.30 : 0.22),
                blurRadius: 14,
                spreadRadius: 0.5,
                offset: const Offset(0, 4),
              )
            else if (isHighlightedParent)
              BoxShadow(
                color: Brand.gold.withValues(alpha: 0.28),
                blurRadius: 12,
                offset: const Offset(0, 4),
              )
            else
              const BoxShadow(
                color: Color(0x14064E46),
                blurRadius: 10,
                offset: Offset(0, 3),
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
              padding: const EdgeInsets.fromLTRB(9, 8, 9, 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Center(
                        child: PersonAvatar(
                          person,
                          radius: 22,
                          borderColor: isSelfCard ? Brand.emerald : Brand.gold,
                          borderWidth: 2,
                          isSelfOverride: isSelfCard,
                        ),
                      ),
                      if (isSelfCard)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: _CompactYouPill(
                            label: l10n.youBadge.toUpperCase(),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          localizedPersonName(context, person),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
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
                          width: 11.5,
                          label: person.gender.label,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Brand.goldSoft.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Brand.goldBorder.withValues(alpha: 0.75),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      relText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9.8,
                        fontWeight: FontWeight.w700,
                        color: Brand.amberDark,
                        height: 1.15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6.5,
                            vertical: 1.5,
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
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Brand.emeraldDeep,
                            ),
                          ),
                        ),
                        if (yearText.isNotEmpty) ...[
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.calendar_today_rounded,
                            size: 9.5,
                            color: Brand.goldText,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            yearText,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                              color: Brand.navy,
                            ),
                          ),
                        ],
                        if (placeText.isNotEmpty) ...[
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.location_on_rounded,
                            size: 10,
                            color: Brand.rose,
                          ),
                          const SizedBox(width: 1.5),
                          Text(
                            placeText,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w500,
                              color: Brand.slate600,
                            ),
                          ),
                        ],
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
  const _CompactYouPill({required this.label, this.compact = false});

  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 4.5 : 6,
        vertical: compact ? 1.5 : 2,
      ),
      decoration: BoxDecoration(
        color: Brand.tealDeep,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Brand.gold, width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.workspace_premium_rounded,
            size: compact ? 8.5 : 10,
            color: Brand.goldBright,
          ),
          const SizedBox(width: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: compact ? 7.5 : 8.5,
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

// ---------------------------------------------------------------------------
// Shared Connector Graph Builders
// ---------------------------------------------------------------------------

class _ConnectorGraph {
  const _ConnectorGraph(this.connectors, this.hearts);

  final List<_ConnectorSpec> connectors;
  final List<_SpouseHeartPlacement> hearts;
}

_ConnectorGraph _buildConnectorsForMode({
  required List<Person> people,
  required TreeLayout layout,
  required double offsetX,
  required String? selectedId,
  required Set<String> highlightedParentIds,
}) {
  return switch (layout.mode) {
    TreeLayoutMode.classic => _buildHierarchyConnectors(
      people: people,
      layout: layout,
      offsetX: offsetX,
      selectedId: selectedId,
      highlightedParentIds: highlightedParentIds,
      spouseSpacing: spouseGap,
      bracketOffset: 16.0,
      heartRadius: 13.0,
      laneBase: 24.0,
    ),
    TreeLayoutMode.compact => _buildHierarchyConnectors(
      people: people,
      layout: layout,
      offsetX: offsetX,
      selectedId: selectedId,
      highlightedParentIds: highlightedParentIds,
      spouseSpacing: compactSpouseGap,
      bracketOffset: 11.0,
      heartRadius: 11.0,
      laneBase: 16.0,
    ),
    TreeLayoutMode.generationCard => _buildHierarchyConnectors(
      people: people,
      layout: layout,
      offsetX: offsetX,
      selectedId: selectedId,
      highlightedParentIds: highlightedParentIds,
      spouseSpacing: generationCardSpouseGap,
      bracketOffset: 16.0,
      heartRadius: 13.0,
      laneBase: 26.0,
    ),
    TreeLayoutMode.horizontal => _buildHorizontalConnectors(
      people: people,
      layout: layout,
      offsetX: offsetX,
      selectedId: selectedId,
      highlightedParentIds: highlightedParentIds,
    ),
    TreeLayoutMode.radial => _buildRadialConnectors(
      people: people,
      layout: layout,
      offsetX: offsetX,
      selectedId: selectedId,
      highlightedParentIds: highlightedParentIds,
    ),
  };
}

_ConnectorGraph _buildHierarchyConnectors({
  required List<Person> people,
  required TreeLayout layout,
  required double offsetX,
  required String? selectedId,
  required Set<String> highlightedParentIds,
  required double spouseSpacing,
  required double bracketOffset,
  required double heartRadius,
  required double laneBase,
}) {
  final connectors = <_ConnectorSpec>[];
  final hearts = <_SpouseHeartPlacement>[];
  final cardSize = layout.cardSize;
  final pos = <String, Offset>{
    for (final e in layout.positions.entries)
      e.key: e.value + Offset(offsetX, 0),
  };

  final coupleTrunkByPair = <String, Offset>{};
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

  for (final (leftId, rightId) in layout.spousePairs) {
    final pLeft = pos[leftId];
    final pRight = pos[rightId];
    if (pLeft == null || pRight == null) continue;

    final pairKey =
        leftId.compareTo(rightId) < 0 ? '$leftId:$rightId' : '$rightId:$leftId';
    final isHighlighted = selectedId == leftId || selectedId == rightId;

    final sameRow = (pLeft.dy - pRight.dy).abs() < 4;
    final gapBetween = pRight.dx - (pLeft.dx + cardSize.width);
    final isAdjacent =
        sameRow && gapBetween >= 8 && gapBetween <= spouseSpacing + 18;

    if (isAdjacent) {
      final lineY = pLeft.dy + cardSize.height * 0.48;
      final start = Offset(pLeft.dx + cardSize.width, lineY);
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

      if (parentPairsWithChildren.contains(pairKey)) {
        final leftBottom = Offset(
          pLeft.dx + cardSize.width / 2,
          pLeft.dy + cardSize.height,
        );
        final rightBottom = Offset(
          pRight.dx + cardSize.width / 2,
          pRight.dy + cardSize.height,
        );
        final bracketY = pLeft.dy + cardSize.height + bracketOffset;
        final trunkTop = Offset(heartCenter.dx, bracketY);
        coupleTrunkByPair[pairKey] = trunkTop;

        connectors.add(
          _ConnectorSpec(
            path: _coupleBracketPath(
              leftBottom,
              rightBottom,
              heartCenter,
              bracketY,
              heartRadius,
            ),
            kind: _ConnectorKind.biological,
            startPoint: leftBottom,
            endPoint: rightBottom,
            highlighted: isHighlighted,
          ),
        );
      }
    } else {
      final start = Offset(
        pLeft.dx + cardSize.width / 2,
        pLeft.dy + cardSize.height,
      );
      final end = Offset(
        pRight.dx + cardSize.width / 2,
        pRight.dy + cardSize.height,
      );
      final bridgeY = math.max(start.dy, end.dy) + bracketOffset + 2;
      final heartCenter = Offset((start.dx + end.dx) / 2, bridgeY);
      connectors.add(
        _ConnectorSpec(
          path: _roundedOrthogonalDownAndAcross(start, end, bridgeY),
          kind: _ConnectorKind.spouse,
          startPoint: start,
          endPoint: end,
          highlighted: isHighlighted,
        ),
      );
      hearts.add(
        _SpouseHeartPlacement(center: heartCenter, highlighted: isHighlighted),
      );
      if (parentPairsWithChildren.contains(pairKey)) {
        coupleTrunkByPair[pairKey] = heartCenter;
      }
    }
  }

  final groupsByChildRowY = <double, List<(List<ParentLink>, List<Person>)>>{};
  for (final group in childGroups.values) {
    final rowY = pos[group.$2.first.id]!.dy;
    groupsByChildRowY.putIfAbsent(rowY, () => []).add(group);
  }

  for (final entry in groupsByChildRowY.entries) {
    final rowGroups = entry.value;
    rowGroups.sort((a, b) {
      double avgChildX(List<Person> list) =>
          list.map((c) => pos[c.id]!.dx).reduce((x, y) => x + y) / list.length;
      return avgChildX(a.$2).compareTo(avgChildX(b.$2));
    });

    for (var idx = 0; idx < rowGroups.length; idx++) {
      final (parentLinks, children) = rowGroups[idx];
      final laneSpread = rowGroups.length == 1
          ? laneBase
          : (laneBase * 0.68 + (idx % 4) * 6.0);

      Offset? coupledTrunk;
      var trunkType = ParentType.biological;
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
          final childTop =
              pos[children.single.id]! + Offset(cardSize.width / 2, 0);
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
          final sortedChildren = [...children]
            ..sort((a, b) => pos[a.id]!.dx.compareTo(pos[b.id]!.dx));
          final minChildX =
              pos[sortedChildren.first.id]!.dx + cardSize.width / 2;
          final maxChildX =
              pos[sortedChildren.last.id]!.dx + cardSize.width / 2;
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
            final childTop = pos[child.id]! + Offset(cardSize.width / 2, 0);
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
        for (var pIdx = 0; pIdx < parentLinks.length; pIdx++) {
          final link = parentLinks[pIdx];
          final pPos = pos[link.personId]!;
          final start = pPos + Offset(cardSize.width / 2, cardSize.height);
          final busY = entry.key - laneSpread - pIdx * 5;
          final kind = _kindFromParentType(link.type);

          for (final child in children) {
            final childTop = pos[child.id]! + Offset(cardSize.width / 2, 0);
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

_ConnectorGraph _buildHorizontalConnectors({
  required List<Person> people,
  required TreeLayout layout,
  required double offsetX,
  required String? selectedId,
  required Set<String> highlightedParentIds,
}) {
  final connectors = <_ConnectorSpec>[];
  final hearts = <_SpouseHeartPlacement>[];
  final cardSize = layout.cardSize;
  final pos = <String, Offset>{
    for (final e in layout.positions.entries)
      e.key: e.value + Offset(offsetX, 0),
  };

  final coupleTrunkByPair = <String, Offset>{};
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

  for (final (topId, bottomId) in layout.spousePairs) {
    final pTop = pos[topId];
    final pBottom = pos[bottomId];
    if (pTop == null || pBottom == null) continue;

    final pairKey =
        topId.compareTo(bottomId) < 0 ? '$topId:$bottomId' : '$bottomId:$topId';
    final isHighlighted = selectedId == topId || selectedId == bottomId;

    final sameCol = (pTop.dx - pBottom.dx).abs() < 4;
    final gapBetween = pBottom.dy - (pTop.dy + cardSize.height);
    final isAdjacent =
        sameCol && gapBetween >= 8 && gapBetween <= horizontalSpouseGap + 18;

    if (isAdjacent) {
      final lineX = pTop.dx + cardSize.width * 0.5;
      final start = Offset(lineX, pTop.dy + cardSize.height);
      final end = Offset(lineX, pBottom.dy);
      final heartCenter = Offset(lineX, (start.dy + end.dy) / 2);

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

      if (parentPairsWithChildren.contains(pairKey)) {
        final topRight = Offset(
          pTop.dx + cardSize.width,
          pTop.dy + cardSize.height / 2,
        );
        final bottomRight = Offset(
          pBottom.dx + cardSize.width,
          pBottom.dy + cardSize.height / 2,
        );
        final bracketX = pTop.dx + cardSize.width + 18;
        final trunkLeft = Offset(bracketX, heartCenter.dy);
        coupleTrunkByPair[pairKey] = trunkLeft;

        connectors.add(
          _ConnectorSpec(
            path: _horizontalCoupleBracketPath(
              topRight,
              bottomRight,
              heartCenter,
              bracketX,
            ),
            kind: _ConnectorKind.biological,
            startPoint: topRight,
            endPoint: bottomRight,
            highlighted: isHighlighted,
          ),
        );
      }
    } else {
      final start = Offset(
        pTop.dx + cardSize.width,
        pTop.dy + cardSize.height / 2,
      );
      final end = Offset(
        pBottom.dx + cardSize.width,
        pBottom.dy + cardSize.height / 2,
      );
      final bridgeX = math.max(start.dx, end.dx) + 20;
      final heartCenter = Offset(bridgeX, (start.dy + end.dy) / 2);
      connectors.add(
        _ConnectorSpec(
          path: _roundedOrthogonalRightAndVertical(start, end, bridgeX),
          kind: _ConnectorKind.spouse,
          startPoint: start,
          endPoint: end,
          highlighted: isHighlighted,
        ),
      );
      hearts.add(
        _SpouseHeartPlacement(center: heartCenter, highlighted: isHighlighted),
      );
      if (parentPairsWithChildren.contains(pairKey)) {
        coupleTrunkByPair[pairKey] = heartCenter;
      }
    }
  }

  final groupsByChildColX = <double, List<(List<ParentLink>, List<Person>)>>{};
  for (final group in childGroups.values) {
    final colX = pos[group.$2.first.id]!.dx;
    groupsByChildColX.putIfAbsent(colX, () => []).add(group);
  }

  for (final entry in groupsByChildColX.entries) {
    final colGroups = entry.value;
    colGroups.sort((a, b) {
      double avgChildY(List<Person> list) =>
          list.map((c) => pos[c.id]!.dy).reduce((x, y) => x + y) / list.length;
      return avgChildY(a.$2).compareTo(avgChildY(b.$2));
    });

    for (var idx = 0; idx < colGroups.length; idx++) {
      final (parentLinks, children) = colGroups[idx];
      final laneSpread = colGroups.length == 1
          ? 34.0
          : (22.0 + (idx % 5) * 9.0);

      Offset? coupledTrunk;
      var trunkType = ParentType.biological;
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
        final busX = entry.key - laneSpread;
        final isBranchHighlighted =
            children.any((c) => c.id == selectedId) ||
            (selectedId != null &&
                (parentLinks[0].personId == selectedId ||
                    parentLinks[1].personId == selectedId));

        if (children.length == 1) {
          final childLeft =
              pos[children.single.id]! + Offset(0, cardSize.height / 2);
          connectors.add(
            _ConnectorSpec(
              path: _roundedHorizontalBranchPath(coupledTrunk, childLeft, busX),
              kind: kind,
              startPoint: coupledTrunk,
              endPoint: childLeft,
              highlighted:
                  isBranchHighlighted &&
                  (children.single.id == selectedId ||
                      highlightedParentIds.contains(parentLinks[0].personId) ||
                      selectedId == parentLinks[0].personId ||
                      selectedId == parentLinks[1].personId),
            ),
          );
        } else {
          final sortedChildren = [...children]
            ..sort((a, b) => pos[a.id]!.dy.compareTo(pos[b.id]!.dy));
          final minChildY =
              pos[sortedChildren.first.id]!.dy + cardSize.height / 2;
          final maxChildY =
              pos[sortedChildren.last.id]!.dy + cardSize.height / 2;
          final busTop = math.min(minChildY, coupledTrunk.dy);
          final busBottom = math.max(maxChildY, coupledTrunk.dy);

          final trunkAndBus = Path()
            ..moveTo(coupledTrunk.dx, coupledTrunk.dy)
            ..lineTo(busX, coupledTrunk.dy)
            ..moveTo(busX, busTop)
            ..lineTo(busX, busBottom);
          connectors.add(
            _ConnectorSpec(
              path: trunkAndBus,
              kind: kind,
              startPoint: coupledTrunk,
              endPoint: Offset(busX, coupledTrunk.dy),
              highlighted: isBranchHighlighted,
            ),
          );

          for (final child in sortedChildren) {
            final childLeft = pos[child.id]! + Offset(0, cardSize.height / 2);
            final childHighlight =
                child.id == selectedId ||
                selectedId == parentLinks[0].personId ||
                selectedId == parentLinks[1].personId;
            connectors.add(
              _ConnectorSpec(
                path: Path()
                  ..moveTo(busX, childLeft.dy)
                  ..lineTo(childLeft.dx, childLeft.dy),
                kind: kind,
                startPoint: Offset(busX, childLeft.dy),
                endPoint: childLeft,
                highlighted: childHighlight,
              ),
            );
          }
        }
      } else {
        for (var pIdx = 0; pIdx < parentLinks.length; pIdx++) {
          final link = parentLinks[pIdx];
          final pPos = pos[link.personId]!;
          final start = pPos + Offset(cardSize.width, cardSize.height / 2);
          final busX = entry.key - laneSpread - pIdx * 7;
          final kind = _kindFromParentType(link.type);

          for (final child in children) {
            final childLeft = pos[child.id]! + Offset(0, cardSize.height / 2);
            final isHighlighted =
                child.id == selectedId || link.personId == selectedId;
            connectors.add(
              _ConnectorSpec(
                path: _roundedHorizontalBranchPath(start, childLeft, busX),
                kind: kind,
                startPoint: start,
                endPoint: childLeft,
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

_ConnectorGraph _buildRadialConnectors({
  required List<Person> people,
  required TreeLayout layout,
  required double offsetX,
  required String? selectedId,
  required Set<String> highlightedParentIds,
}) {
  final connectors = <_ConnectorSpec>[];
  final hearts = <_SpouseHeartPlacement>[];
  final cardSize = layout.cardSize;
  final rects = <String, Rect>{
    for (final e in layout.positions.entries)
      e.key: (e.value + Offset(offsetX, 0)) & cardSize,
  };

  // 1. Spouse connectors.
  for (final (aId, bId) in layout.spousePairs) {
    final rectA = rects[aId];
    final rectB = rects[bId];
    if (rectA == null || rectB == null) continue;
    final start = _rayExitPoint(rectA, rectB.center);
    final end = _rayExitPoint(rectB, rectA.center);
    final mid = Offset((start.dx + end.dx) / 2, (start.dy + end.dy) / 2);
    final highlighted = selectedId == aId || selectedId == bId;

    connectors.add(
      _ConnectorSpec(
        path: Path()
          ..moveTo(start.dx, start.dy)
          ..lineTo(end.dx, end.dy),
        kind: _ConnectorKind.spouse,
        startPoint: start,
        endPoint: end,
        highlighted: highlighted,
      ),
    );
    hearts.add(_SpouseHeartPlacement(center: mid, highlighted: highlighted));
  }

  // 2. Parent -> child connectors.
  for (final child in people) {
    final childRect = rects[child.id];
    if (childRect == null) continue;
    for (final (idx, link) in child.parents.indexed) {
      final parentRect = rects[link.personId];
      if (parentRect == null) continue;
      final start = _rayExitPoint(parentRect, childRect.center);
      final end = _rayExitPoint(childRect, parentRect.center);
      final highlighted =
          child.id == selectedId ||
          link.personId == selectedId ||
          highlightedParentIds.contains(link.personId);

      // Gentle perpendicular bow separates two parents' lines to the same child.
      final delta = end - start;
      final len = delta.distance;
      final path = Path()..moveTo(start.dx, start.dy);
      if (len > 24 && child.parents.length > 1) {
        final normal = Offset(-delta.dy / len, delta.dx / len);
        final bowSign = idx.isEven ? 1.0 : -1.0;
        final ctrl = (start + end) / 2 + normal * (14.0 * bowSign);
        path.quadraticBezierTo(ctrl.dx, ctrl.dy, end.dx, end.dy);
      } else {
        path.lineTo(end.dx, end.dy);
      }

      connectors.add(
        _ConnectorSpec(
          path: path,
          kind: _kindFromParentType(link.type),
          startPoint: start,
          endPoint: end,
          highlighted: highlighted,
        ),
      );
    }
  }

  return _ConnectorGraph(connectors, hearts);
}

/// Returns the point on [rect]'s perimeter along the segment from `rect.center`
/// toward [targetCenter].
Offset _rayExitPoint(Rect rect, Offset targetCenter) {
  final c = rect.center;
  final dx = targetCenter.dx - c.dx;
  final dy = targetCenter.dy - c.dy;
  if (dx == 0 && dy == 0) return c;
  final hw = rect.width / 2;
  final hh = rect.height / 2;
  final sx = dx == 0 ? double.infinity : hw / dx.abs();
  final sy = dy == 0 ? double.infinity : hh / dy.abs();
  final t = math.min(sx, sy);
  return Offset(c.dx + dx * t, c.dy + dy * t);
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
  double heartRadius,
) {
  const r = 10.0;
  final stemTop = math.min(bracketY, heartCenter.dy + heartRadius);
  return Path()
    ..moveTo(heartCenter.dx, stemTop)
    ..lineTo(heartCenter.dx, bracketY)
    ..moveTo(leftBottom.dx, leftBottom.dy)
    ..lineTo(leftBottom.dx, bracketY - r)
    ..quadraticBezierTo(leftBottom.dx, bracketY, leftBottom.dx + r, bracketY)
    ..lineTo(rightBottom.dx - r, bracketY)
    ..quadraticBezierTo(rightBottom.dx, bracketY, rightBottom.dx, bracketY - r)
    ..lineTo(rightBottom.dx, rightBottom.dy);
}

Path _horizontalCoupleBracketPath(
  Offset topRight,
  Offset bottomRight,
  Offset heartCenter,
  double bracketX,
) {
  const r = 10.0;
  return Path()
    ..moveTo(heartCenter.dx, heartCenter.dy)
    ..lineTo(bracketX, heartCenter.dy)
    ..moveTo(topRight.dx, topRight.dy)
    ..lineTo(bracketX - r, topRight.dy)
    ..quadraticBezierTo(bracketX, topRight.dy, bracketX, topRight.dy + r)
    ..lineTo(bracketX, bottomRight.dy - r)
    ..quadraticBezierTo(bracketX, bottomRight.dy, bracketX - r, bottomRight.dy)
    ..lineTo(bottomRight.dx, bottomRight.dy);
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

Path _roundedOrthogonalRightAndVertical(Offset a, Offset b, double x) {
  const r = 10.0;
  final path = Path()..moveTo(a.dx, a.dy);
  if ((b.dy - a.dy).abs() < r * 2) {
    path
      ..lineTo(x, a.dy)
      ..lineTo(x, b.dy)
      ..lineTo(b.dx, b.dy);
    return path;
  }
  final dir = (b.dy - a.dy).sign;
  path
    ..lineTo(x - r, a.dy)
    ..quadraticBezierTo(x, a.dy, x, a.dy + r * dir)
    ..lineTo(x, b.dy - r * dir)
    ..quadraticBezierTo(x, b.dy, x - r, b.dy)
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

Path _roundedHorizontalBranchPath(Offset start, Offset end, double midX) {
  final dy = end.dy - start.dy;
  if (dy.abs() < 3) {
    return Path()
      ..moveTo(start.dx, start.dy)
      ..lineTo(end.dx, end.dy);
  }
  final r = math.min(12.0, dy.abs() / 2);
  final dir = dy.sign;
  return Path()
    ..moveTo(start.dx, start.dy)
    ..lineTo(midX - r, start.dy)
    ..quadraticBezierTo(midX, start.dy, midX, start.dy + r * dir)
    ..lineTo(midX, end.dy - r * dir)
    ..quadraticBezierTo(midX, end.dy, midX + r, end.dy)
    ..lineTo(end.dx, end.dy);
}

class _RadialRingsPainter extends CustomPainter {
  const _RadialRingsPainter({required this.center, required this.radii});

  final Offset center;
  final List<double> radii;

  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()
      ..color = Brand.goldBorder.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (final r in radii) {
      canvas.drawCircle(center, r, ringPaint);
    }
  }

  @override
  bool shouldRepaint(_RadialRingsPainter old) =>
      old.center != center || !identical(old.radii, radii);
}

class _LinksPainter extends CustomPainter {
  const _LinksPainter({required this.connectors});

  final List<_ConnectorSpec> connectors;

  @override
  void paint(Canvas canvas, Size size) {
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
            ? (spec.kind == _ConnectorKind.spouse
                  ? Brand.gold
                  : Brand.emeraldDark)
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
  bool shouldRepaint(_LinksPainter old) => !identical(old.connectors, connectors);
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
