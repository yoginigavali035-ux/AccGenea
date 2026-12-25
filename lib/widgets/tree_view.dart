import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../models/person.dart';
import 'common.dart';
import 'mobile_tree_view.dart';
import 'tree_layout.dart';

enum _ConnectorKind { biological, adoptive, step, spouse, sibling }

class _ConnectorSpec {
  const _ConnectorSpec({
    required this.path,
    required this.startY,
    required this.endY,
    required this.kind,
    required this.startPoint,
    required this.endPoint,
  });

  final Path path;
  final double startY;
  final double endY;
  final _ConnectorKind kind;
  final Offset startPoint;
  final Offset endPoint;
}

/// Responsive Family Tree entry point.
///
/// Uses [MobileTreeView] (vertical generation sections with full-width or
/// adaptive 2-column readable cards) on mobile screens (`< 600` dp), and retains
/// the wider 2D diagram on tablets/desktops (`>= 600` dp).
class TreeView extends StatelessWidget {
  const TreeView({
    super.key,
    required this.people,
    required this.onSelect,
    this.selectedPersonId,
    this.onRefresh,
  });

  final List<Person> people;
  final ValueChanged<Person> onSelect;
  final String? selectedPersonId;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < 600) {
        return MobileTreeView(
          people: people,
          selectedPersonId: selectedPersonId,
          onSelect: onSelect,
          onRefresh: onRefresh,
        );
      }
      return _WideTreeView(
        people: people,
        selectedPersonId: selectedPersonId,
        onSelect: onSelect,
      );
    },
  );
}

class _WideTreeView extends StatefulWidget {
  const _WideTreeView({
    required this.people,
    required this.onSelect,
    this.selectedPersonId,
  });

  final List<Person> people;
  final ValueChanged<Person> onSelect;
  final String? selectedPersonId;

  @override
  State<_WideTreeView> createState() => _WideTreeViewState();
}

class _WideTreeViewState extends State<_WideTreeView> {
  static const _minScale = 0.55;
  static const _maxScale = 2.2;
  static const _sidePadding = 16.0;
  static const _bottomPadding = 112.0;

  final _verticalScroll = ScrollController();
  final _horizontalScroll = ScrollController();

  late TreeLayout _layout = layoutTree(widget.people);
  final Map<int, Offset> _pointers = {};
  double _scale = 1.0;
  double _pinchBaseScale = 1.0;
  double _pinchBaseDist = 0;
  Offset _pinchBaseFocal = Offset.zero;
  double _pinchBaseVScroll = 0;
  double _pinchBaseHScroll = 0;
  bool _pinching = false;
  bool _needsCenter = true;
  double _lastViewportW = 0;
  double _lastViewportH = 0;
  String? _tappedPersonId;

  @override
  void didUpdateWidget(_WideTreeView old) {
    super.didUpdateWidget(old);
    if (!identical(old.people, widget.people)) {
      _layout = layoutTree(widget.people);
      _needsCenter = true;
    }
  }

  @override
  void dispose() {
    _verticalScroll.dispose();
    _horizontalScroll.dispose();
    super.dispose();
  }

  void _handlePointerDown(PointerDownEvent event) {
    _pointers[event.pointer] = event.position;
    if (_pointers.length == 2) {
      final pts = _pointers.values.toList();
      _pinchBaseDist = math.max(1.0, (pts[0] - pts[1]).distance);
      _pinchBaseScale = _scale;
      _pinchBaseFocal = (pts[0] + pts[1]) / 2;
      _pinchBaseVScroll = _verticalScroll.hasClients
          ? _verticalScroll.offset
          : 0;
      _pinchBaseHScroll = _horizontalScroll.hasClients
          ? _horizontalScroll.offset
          : 0;
      setState(() => _pinching = true);
    }
  }

  void _handlePointerMove(PointerMoveEvent event) {
    if (!_pointers.containsKey(event.pointer)) return;
    _pointers[event.pointer] = event.position;
    if (_pointers.length == 2 && _pinchBaseDist > 0) {
      final pts = _pointers.values.toList();
      final dist = (pts[0] - pts[1]).distance;
      final nextScale = (_pinchBaseScale * (dist / _pinchBaseDist)).clamp(
        _minScale,
        _maxScale,
      );
      if ((nextScale - _scale).abs() < 0.002) return;
      final ratio = nextScale / _pinchBaseScale;
      setState(() => _scale = nextScale);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_verticalScroll.hasClients) {
          final targetV =
              (_pinchBaseVScroll + _pinchBaseFocal.dy) * ratio -
              _pinchBaseFocal.dy;
          _verticalScroll.jumpTo(
            targetV.clamp(0.0, _verticalScroll.position.maxScrollExtent),
          );
        }
        if (_horizontalScroll.hasClients) {
          final targetH =
              (_pinchBaseHScroll + _pinchBaseFocal.dx) * ratio -
              _pinchBaseFocal.dx;
          _horizontalScroll.jumpTo(
            targetH.clamp(0.0, _horizontalScroll.position.maxScrollExtent),
          );
        }
      });
    }
  }

  void _handlePointerUpOrCancel(PointerEvent event) {
    _pointers.remove(event.pointer);
    if (_pinching && _pointers.length < 2) {
      setState(() => _pinching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.people.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Brand.mintBorder),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x140B3B36),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.park_outlined, size: 48, color: Brand.emerald),
                const SizedBox(height: 12),
                Text(
                  AppLocalizations.of(context).noFamilyMembersYet,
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final viewportW = constraints.maxWidth;
        final viewportH = constraints.maxHeight;
        final canvasW = math.max(
          viewportW,
          _layout.size.width + _sidePadding * 2,
        );
        final canvasH = math.max(
          viewportH,
          _layout.size.height + _bottomPadding,
        );
        final treeOriginX = (canvasW - _layout.size.width) / 2;

        if (_needsCenter ||
            (_lastViewportW - viewportW).abs() > 1 ||
            (_lastViewportH - viewportH).abs() > 1) {
          _lastViewportW = viewportW;
          _lastViewportH = viewportH;
          if (_needsCenter) {
            _needsCenter = false;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted || !_horizontalScroll.hasClients) return;
              final maxH = _horizontalScroll.position.maxScrollExtent;
              if (maxH > 0) {
                _horizontalScroll.jumpTo(maxH / 2);
              }
            });
          }
        }

        final scaledW = math.max(viewportW, canvasW * _scale);
        final scaledH = math.max(viewportH, canvasH * _scale);
        final scrollPhysics = _pinching
            ? const NeverScrollableScrollPhysics()
            : const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              );

        final connectors = _buildConnectors(
          widget.people,
          _layout,
          treeOriginX,
        );

        return Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: _handlePointerDown,
          onPointerMove: _handlePointerMove,
          onPointerUp: _handlePointerUpOrCancel,
          onPointerCancel: _handlePointerUpOrCancel,
          child: SingleChildScrollView(
            controller: _verticalScroll,
            physics: scrollPhysics,
            child: SingleChildScrollView(
              controller: _horizontalScroll,
              scrollDirection: Axis.horizontal,
              physics: scrollPhysics,
              child: SizedBox(
                width: scaledW,
                height: scaledH,
                child: Transform.scale(
                  scale: _scale,
                  alignment: Alignment.topLeft,
                  child: SizedBox(
                    width: canvasW,
                    height: canvasH,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Subtle botanical Warm Ivory background accent.
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: CustomPaint(
                              painter: _BotanicalBackgroundPainter(),
                            ),
                          ),
                        ),
                        // Static relationship connector lines.
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: CustomPaint(
                              painter: _LinksPainter(connectors: connectors),
                            ),
                          ),
                        ),
                        // Generation banners.
                        for (final row in _layout.rows)
                          _GenerationBanner(
                            generation: row.generation,
                            topY: row.topY - 38,
                            canvasWidth: canvasW,
                          ),
                        // Family member cards.
                        for (final row in _layout.rows)
                          for (final person in row.people)
                            _buildPositionedCard(
                              person: person,
                              pos:
                                  _layout.positions[person.id]! +
                                  Offset(treeOriginX, 0),
                            ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPositionedCard({required Person person, required Offset pos}) {
    final isSelected =
        widget.selectedPersonId == person.id || _tappedPersonId == person.id;
    return Positioned.fromRect(
      rect: pos & nodeSize,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        scale: isSelected ? 1.04 : 1.0,
        child: _PersonCard(
          person: person,
          selected: isSelected,
          onTap: () {
            setState(() => _tappedPersonId = person.id);
            Future<void>.delayed(const Duration(milliseconds: 260), () {
              if (mounted && _tappedPersonId == person.id) {
                setState(() => _tappedPersonId = null);
              }
            });
            widget.onSelect(person);
          },
        ),
      ),
    );
  }
}

class _GenerationBanner extends StatelessWidget {
  const _GenerationBanner({
    required this.generation,
    required this.topY,
    required this.canvasWidth,
  });

  final int? generation;
  final double topY;
  final double canvasWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = generation == null
        ? l10n.unlinkedMembers
        : l10n.generationN(generation!);
    return Positioned(
      left: 0,
      right: 0,
      top: topY,
      child: Center(
        child: SizedBox(
          width: math.min(canvasWidth - 32, 320),
          child: Row(
            children: [
              const Expanded(child: _DashedGoldRule()),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFF8E1), Color(0xFFFDE68A)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Brand.goldBorder, width: 1.1),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18B48422),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  label,
                  textScaler: TextScaler.noScaling,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Brand.amberDark,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const Expanded(child: _DashedGoldRule()),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedGoldRule extends StatelessWidget {
  const _DashedGoldRule();

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(double.infinity, 2),
    painter: _DashedRulePainter(),
  );
}

class _DashedRulePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Brand.gold.withValues(alpha: 0.55)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (double x = 0; x < size.width; x += 7) {
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(math.min(x + 3.5, size.width), size.height / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PersonCard extends StatelessWidget {
  const _PersonCard({
    required this.person,
    required this.selected,
    required this.onTap,
  });

  final Person person;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final topAccent = person.isSelf
        ? Brand.emerald
        : switch (person.gender) {
            Gender.female => const Color(0xFFF59E0B),
            Gender.male => const Color(0xFF0D9488),
            _ => const Color(0xFF8B5CF6),
          };
    final borderColor = (person.isSelf || selected)
        ? Brand.emerald
        : topAccent.withValues(alpha: 0.45);
    final generation = person.generation;
    final birthYear = person.dateOfBirth?.year;
    final deathYear = person.deathDate?.year;
    final yearText = birthYear != null
        ? (deathYear != null ? '$birthYear–$deathYear' : '$birthYear')
        : (deathYear != null ? '?–$deathYear' : '');
    final place = person.currentPlace.isNotEmpty
        ? person.currentPlace
        : person.birthplace;

    return MediaQuery.withNoTextScaling(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: person.isSelf ? const Color(0xFFF4FDF8) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: borderColor,
            width: (person.isSelf || selected) ? 2.0 : 1.2,
          ),
          boxShadow: [
            if (person.isSelf || selected)
              BoxShadow(
                color: Brand.emerald.withValues(alpha: selected ? 0.36 : 0.24),
                blurRadius: selected ? 18 : 14,
                spreadRadius: selected ? 2 : 1,
                offset: const Offset(0, 4),
              )
            else
              const BoxShadow(
                color: Color(0x140B3B36),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(height: 4, color: topAccent),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(9, 5, 9, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(1.5),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: person.isSelf
                                          ? Brand.emerald
                                          : topAccent.withValues(alpha: 0.6),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: PersonAvatar(person, radius: 15),
                                ),
                                if (person.isSelf) ...[
                                  const SizedBox(height: 2),
                                  _YouPill(),
                                ],
                              ],
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: _GenBadge(
                                      label: generation == null
                                          ? AppLocalizations.of(context).unlinked
                                          : AppLocalizations.of(
                                              context,
                                            ).genShort(generation),
                                      isSelf: person.isSelf,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  PersonName(
                                    person,
                                    maxLines: 2,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Brand.navy,
                                      height: 1.12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Brand.goldLight,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Brand.amberBorder,
                                    width: 0.8,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.person_rounded,
                                      size: 10,
                                      color: Brand.goldText,
                                    ),
                                    const SizedBox(width: 3),
                                    Flexible(
                                      child: Text(
                                        relationLabel(person),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          color: Brand.amberDark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (yearText.isNotEmpty || place.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              if (yearText.isNotEmpty) ...[
                                const Icon(
                                  Icons.calendar_today_rounded,
                                  size: 10,
                                  color: Brand.goldText,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  yearText,
                                  style: const TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w600,
                                    color: Brand.slate600,
                                  ),
                                ),
                              ],
                              if (yearText.isNotEmpty && place.isNotEmpty)
                                const SizedBox(width: 6),
                              if (place.isNotEmpty) ...[
                                const Icon(
                                  Icons.location_on_rounded,
                                  size: 10,
                                  color: Brand.rose,
                                ),
                                const SizedBox(width: 2),
                                Expanded(
                                  child: Text(
                                    place,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w500,
                                      color: Brand.slate600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ],
                    ),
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

class _GenBadge extends StatelessWidget {
  const _GenBadge({required this.label, required this.isSelf});

  final String label;
  final bool isSelf;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1.5),
    decoration: BoxDecoration(
      color: isSelf ? Brand.mintSoft : Brand.ivoryWarm,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: isSelf ? Brand.emerald : Brand.goldBorder,
        width: 0.8,
      ),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w700,
        color: isSelf ? Brand.emeraldDeep : Brand.amberDark,
      ),
    ),
  );
}

class _YouPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
      ),
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x33D97706),
          blurRadius: 4,
          offset: Offset(0, 1),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.workspace_premium_rounded,
          size: 9,
          color: Colors.white,
        ),
        const SizedBox(width: 2),
        Text(
          AppLocalizations.of(context).youBadge,
          style: const TextStyle(
            fontSize: 8.5,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ],
    ),
  );
}

List<_ConnectorSpec> _buildConnectors(
  List<Person> people,
  TreeLayout layout,
  double offsetX,
) {
  final specs = <_ConnectorSpec>[];
  final pos = <String, Offset>{
    for (final e in layout.positions.entries)
      e.key: e.value + Offset(offsetX, 0),
  };
  final byId = {for (final p in people) p.id: p};

  // 1. Spouse bridges (drawn once per couple).
  final drawnCouples = <String>{};
  final coupleMid = <String, Offset>{};
  for (final person in people) {
    final at = pos[person.id];
    if (at == null) continue;
    for (final spouseId in person.spouses) {
      final other = pos[spouseId];
      if (other == null) continue;
      final pairKey = person.id.compareTo(spouseId) < 0
          ? '${person.id}:$spouseId'
          : '$spouseId:${person.id}';
      if (!drawnCouples.add(pairKey)) continue;

      final left = at.dx <= other.dx ? at : other;
      final right = at.dx <= other.dx ? other : at;
      final p1 = left + Offset(nodeSize.width * 0.65, nodeSize.height);
      final p2 = right + Offset(nodeSize.width * 0.35, nodeSize.height);
      final bridgeY = p1.dy + 16;
      final path = _roundedOrthogonalDownAndAcross(p1, p2, bridgeY);
      final mid = Offset((p1.dx + p2.dx) / 2, bridgeY);
      coupleMid[pairKey] = mid;

      specs.add(
        _ConnectorSpec(
          path: path,
          startY: p1.dy,
          endY: bridgeY,
          kind: _ConnectorKind.spouse,
          startPoint: p1,
          endPoint: p2,
        ),
      );
    }
  }

  // 2. Parent-to-child branches (anchored at couple bridge when both parents
  //    form a visible couple, otherwise at the individual parent's bottom).
  for (final child in people) {
    final childPos = pos[child.id];
    if (childPos == null || child.parents.isEmpty) continue;
    final childTop = childPos + Offset(nodeSize.width / 2, 0);

    final visibleLinks = [
      for (final link in child.parents)
        if (pos.containsKey(link.personId)) link,
    ];
    if (visibleLinks.isEmpty) continue;

    // Group two spouse parents into a single shared trunk.
    if (visibleLinks.length == 2) {
      final a = visibleLinks[0];
      final b = visibleLinks[1];
      final aPerson = byId[a.personId];
      if (aPerson != null && aPerson.spouses.contains(b.personId)) {
        final pairKey = a.personId.compareTo(b.personId) < 0
            ? '${a.personId}:${b.personId}'
            : '${b.personId}:${a.personId}';
        final start = coupleMid[pairKey];
        if (start != null) {
          final kind =
              a.type == ParentType.biological && b.type == ParentType.biological
              ? _ConnectorKind.biological
              : (a.type == ParentType.step || b.type == ParentType.step
                    ? _ConnectorKind.step
                    : _ConnectorKind.adoptive);
          final branchY = childTop.dy - 22;
          specs.add(
            _ConnectorSpec(
              path: _roundedBranchPath(start, childTop, branchY),
              startY: start.dy,
              endY: childTop.dy,
              kind: kind,
              startPoint: start,
              endPoint: childTop,
            ),
          );
          continue;
        }
      }
    }

    for (final link in visibleLinks) {
      final parentPos = pos[link.personId]!;
      final start = parentPos + Offset(nodeSize.width / 2, nodeSize.height);
      final branchY = childTop.dy - 22;
      final kind = switch (link.type) {
        ParentType.biological => _ConnectorKind.biological,
        ParentType.adoptive => _ConnectorKind.adoptive,
        ParentType.step => _ConnectorKind.step,
      };
      specs.add(
        _ConnectorSpec(
          path: _roundedBranchPath(start, childTop, branchY),
          startY: start.dy,
          endY: childTop.dy,
          kind: kind,
          startPoint: start,
          endPoint: childTop,
        ),
      );
    }
  }

  // 3. Sibling horizontal connections along the shared child branch rail.
  final byParentSet = <String, List<Offset>>{};
  for (final p in people) {
    final pPos = pos[p.id];
    if (pPos == null || p.parents.isEmpty) continue;
    final parentIds = [
      for (final l in p.parents)
        if (pos.containsKey(l.personId)) l.personId,
    ]..sort();
    if (parentIds.isEmpty) continue;
    byParentSet
        .putIfAbsent(parentIds.join('|'), () => [])
        .add(pPos + Offset(nodeSize.width / 2, 0));
  }
  for (final tops in byParentSet.values) {
    if (tops.length < 2) continue;
    tops.sort((a, b) => a.dx.compareTo(b.dx));
    final railY = tops.first.dy - 22;
    final left = Offset(tops.first.dx, railY);
    final right = Offset(tops.last.dx, railY);
    final siblingPath = Path()
      ..moveTo(left.dx, left.dy)
      ..lineTo(right.dx, right.dy);
    specs.add(
      _ConnectorSpec(
        path: siblingPath,
        startY: railY - 6,
        endY: railY + 12,
        kind: _ConnectorKind.sibling,
        startPoint: left,
        endPoint: right,
      ),
    );
  }

  return specs;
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
  path
    ..lineTo(a.dx, y - r)
    ..quadraticBezierTo(a.dx, y, a.dx + r, y)
    ..lineTo(b.dx - r, y)
    ..quadraticBezierTo(b.dx, y, b.dx, y - r)
    ..lineTo(b.dx, b.dy);
  return path;
}

Path _roundedBranchPath(Offset start, Offset end, double midY) {
  final dx = end.dx - start.dx;
  if (dx.abs() < 4) {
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
  _LinksPainter({required this.connectors});

  final List<_ConnectorSpec> connectors;

  @override
  void paint(Canvas canvas, Size size) {
    for (final spec in connectors) {
      final color = switch (spec.kind) {
        _ConnectorKind.biological => Brand.emerald,
        _ConnectorKind.adoptive => Brand.teal,
        _ConnectorKind.step => Brand.gold,
        _ConnectorKind.spouse => const Color(0xFFD97706),
        _ConnectorKind.sibling => Brand.emeraldDark,
      };

      final glowPaint = Paint()
        ..color = color.withValues(alpha: 0.16)
        ..strokeWidth = spec.kind == _ConnectorKind.sibling ? 5.0 : 6.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      final linePaint = Paint()
        ..color = color.withValues(
          alpha: spec.kind == _ConnectorKind.sibling ? 0.55 : 0.92,
        )
        ..strokeWidth = spec.kind == _ConnectorKind.spouse ? 2.4 : 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      if (spec.kind == _ConnectorKind.adoptive ||
          spec.kind == _ConnectorKind.step) {
        final dashLen = spec.kind == _ConnectorKind.adoptive ? 8.0 : 4.0;
        const gapLen = 5.0;
        _drawDashed(canvas, spec.path, linePaint, dashLen, gapLen);
      } else {
        canvas.drawPath(spec.path, glowPaint);
        canvas.drawPath(spec.path, linePaint);
      }

      _drawEndpointNode(canvas, spec.startPoint, color);
      _drawEndpointNode(canvas, spec.endPoint, color);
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

  void _drawEndpointNode(Canvas canvas, Offset center, Color color) {
    canvas.drawCircle(
      center,
      5.0,
      Paint()..color = color.withValues(alpha: 0.2),
    );
    canvas.drawCircle(
      center,
      2.5,
      Paint()..color = color.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(_LinksPainter old) => old.connectors != connectors;
}

class _BotanicalBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final leafPaint = Paint()
      ..color = Brand.gold.withValues(alpha: 0.10)
      ..style = PaintingStyle.fill;
    final stemPaint = Paint()
      ..color = Brand.gold.withValues(alpha: 0.12)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    void drawBranch(Offset origin, double dirX) {
      final stem = Path()
        ..moveTo(origin.dx, origin.dy)
        ..quadraticBezierTo(
          origin.dx + 42 * dirX,
          origin.dy - 46,
          origin.dx + 72 * dirX,
          origin.dy - 98,
        );
      canvas.drawPath(stem, stemPaint);
      for (var i = 1; i <= 4; i++) {
        final t = i / 4.5;
        final cx = origin.dx + 70 * t * dirX;
        final cy = origin.dy - 94 * t;
        canvas.save();
        canvas.translate(cx, cy);
        canvas.rotate(0.45 * dirX * (i.isEven ? 1 : -0.4));
        canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: 16, height: 7),
          leafPaint,
        );
        canvas.restore();
      }
    }

    drawBranch(const Offset(0, 170), 1);
    drawBranch(Offset(size.width, 210), -1);
    if (size.height > 460) {
      drawBranch(const Offset(0, 520), 1);
      drawBranch(Offset(size.width, 560), -1);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
