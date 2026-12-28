import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../state/tree_layout_controller.dart';

/// Opens the "Choose Family Tree Layout" selector panel.
///
/// Selecting a card updates only the local draft state; the chosen
/// [TreeLayoutMode] is returned only when the user taps Apply.
Future<TreeLayoutMode?> showTreeLayoutSelector(
  BuildContext context, {
  required TreeLayoutMode currentMode,
}) {
  final size = MediaQuery.sizeOf(context);
  final useSidePanel = size.width >= 680;

  if (useSidePanel) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return showGeneralDialog<TreeLayoutMode>(
      context: context,
      barrierDismissible: true,
      barrierLabel: AppLocalizations.of(context).close,
      barrierColor: Colors.black.withValues(alpha: 0.28),
      transitionDuration: const Duration(milliseconds: 240),
      transitionBuilder: (ctx, anim, _, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: Offset(isRtl ? -1 : 1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
      pageBuilder: (ctx, _, _) => SafeArea(
        child: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 368),
              child: Material(
                color: Colors.white,
                elevation: 14,
                shadowColor: const Color(0x33064E46),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: const BorderSide(color: Brand.mintBorder),
                ),
                clipBehavior: Clip.antiAlias,
                child: _TreeLayoutSelectorBody(
                  initialMode: currentMode,
                  isSidePanel: true,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  return showModalBottomSheet<TreeLayoutMode>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    clipBehavior: Clip.antiAlias,
    builder: (ctx) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: size.height * 0.88),
      child: _TreeLayoutSelectorBody(
        initialMode: currentMode,
        isSidePanel: false,
      ),
    ),
  );
}

class _TreeLayoutSelectorBody extends StatefulWidget {
  const _TreeLayoutSelectorBody({
    required this.initialMode,
    required this.isSidePanel,
  });

  final TreeLayoutMode initialMode;
  final bool isSidePanel;

  @override
  State<_TreeLayoutSelectorBody> createState() =>
      _TreeLayoutSelectorBodyState();
}

class _TreeLayoutSelectorBodyState extends State<_TreeLayoutSelectorBody> {
  late TreeLayoutMode _draftMode = widget.initialMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = [
      (
        mode: TreeLayoutMode.classic,
        title: l10n.layoutClassicTitle,
        description: l10n.layoutClassicDesc,
      ),
      (
        mode: TreeLayoutMode.horizontal,
        title: l10n.layoutHorizontalTitle,
        description: l10n.layoutHorizontalDesc,
      ),
      (
        mode: TreeLayoutMode.radial,
        title: l10n.layoutRadialTitle,
        description: l10n.layoutRadialDesc,
      ),
      (
        mode: TreeLayoutMode.compact,
        title: l10n.layoutCompactTitle,
        description: l10n.layoutCompactDesc,
      ),
      (
        mode: TreeLayoutMode.generationCard,
        title: l10n.layoutGenerationCardTitle,
        description: l10n.layoutGenerationCardDesc,
      ),
    ];

    return Column(
      mainAxisSize: widget.isSidePanel ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!widget.isSidePanel)
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Brand.slate300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 10, 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.chooseTreeLayoutTitle,
                      style: const TextStyle(
                        fontFamily: Brand.headingFont,
                        fontFamilyFallback: Brand.fontFallbacks,
                        fontSize: 18.5,
                        fontWeight: FontWeight.w800,
                        color: Brand.navy,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.chooseTreeLayoutSubtitle,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Brand.slate600,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.close,
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.close_rounded,
                  color: Brand.navy,
                  size: 22,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Flexible(
          child: ListView.separated(
            shrinkWrap: !widget.isSidePanel,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            itemCount: options.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, index) {
              final opt = options[index];
              final selected = _draftMode == opt.mode;
              return _LayoutOptionCard(
                mode: opt.mode,
                title: opt.title,
                description: opt.description,
                selected: selected,
                onTap: () => setState(() => _draftMode = opt.mode),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: Brand.emeraldGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33064E46),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => Navigator.of(context).pop(_draftMode),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.applyLayout,
                        style: const TextStyle(
                          fontSize: 15,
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
        ),
      ],
    );
  }
}

class _LayoutOptionCard extends StatelessWidget {
  const _LayoutOptionCard({
    required this.mode,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final TreeLayoutMode mode;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: selected ? Brand.softGreen : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? Brand.emerald : const Color(0xFFD6E5DD),
          width: selected ? 1.8 : 1.1,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: Brand.emerald.withValues(alpha: 0.14),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : const [
                BoxShadow(
                  color: Color(0x0A064E46),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(11),
            child: Row(
              children: [
                Container(
                  width: 82,
                  height: 60,
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : Brand.ivory,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: selected
                          ? Brand.emerald.withValues(alpha: 0.35)
                          : const Color(0xFFE1ECE6),
                    ),
                  ),
                  child: CustomPaint(
                    painter: _LayoutPreviewPainter(mode: mode),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Brand.navy,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Brand.slate600,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? Brand.emerald : Colors.transparent,
                    border: Border.all(
                      color: selected ? Brand.emerald : Brand.slate300,
                      width: 1.6,
                    ),
                  ),
                  child: selected
                      ? const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 14,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LayoutPreviewPainter extends CustomPainter {
  const _LayoutPreviewPainter({required this.mode});

  final TreeLayoutMode mode;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Brand.tealDeep
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    void drawNode(Rect rect, {Color fill = Brand.softGreen, Color? stroke}) {
      final rr = RRect.fromRectAndRadius(rect, const Radius.circular(3));
      canvas.drawRRect(rr, Paint()..color = fill);
      canvas.drawRRect(
        rr,
        Paint()
          ..color = stroke ?? Brand.emeraldDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      );
    }

    switch (mode) {
      case TreeLayoutMode.classic:
        final w = size.width;
        // Row 1 center node.
        final top = Rect.fromCenter(center: Offset(w / 2, 12), width: 20, height: 9);
        // Row 2 two gold nodes.
        final m1 = Rect.fromCenter(center: Offset(w * 0.34, 29), width: 17, height: 9);
        final m2 = Rect.fromCenter(center: Offset(w * 0.66, 29), width: 17, height: 9);
        // Row 3 four green nodes.
        final bXs = [w * 0.16, w * 0.39, w * 0.61, w * 0.84];
        canvas.drawLine(Offset(w / 2, 16.5), Offset(w / 2, 21), linePaint);
        canvas.drawLine(Offset(w * 0.34, 21), Offset(w * 0.66, 21), linePaint);
        canvas.drawLine(Offset(w * 0.34, 21), Offset(w * 0.34, 24.5), linePaint);
        canvas.drawLine(Offset(w * 0.66, 21), Offset(w * 0.66, 24.5), linePaint);
        canvas.drawLine(Offset(w * 0.34, 33.5), Offset(w * 0.34, 38), linePaint);
        canvas.drawLine(Offset(w * 0.66, 33.5), Offset(w * 0.66, 38), linePaint);
        canvas.drawLine(Offset(bXs[0], 38), Offset(bXs[1], 38), linePaint);
        canvas.drawLine(Offset(bXs[2], 38), Offset(bXs[3], 38), linePaint);
        for (final bx in bXs) {
          canvas.drawLine(Offset(bx, 38), Offset(bx, 42.5), linePaint);
          drawNode(
            Rect.fromCenter(center: Offset(bx, 47), width: 14, height: 8.5),
          );
        }
        drawNode(top);
        drawNode(m1, fill: Brand.goldSoft, stroke: Brand.gold);
        drawNode(m2, fill: Brand.goldSoft, stroke: Brand.gold);

      case TreeLayoutMode.horizontal:
        final h = size.height;
        final rootCenter = Offset(14, h / 2);
        final col2Ys = [h * 0.30, h * 0.70];
        final col3Ys = [h * 0.18, h * 0.42, h * 0.60, h * 0.82];
        canvas.drawLine(Offset(20, h / 2), Offset(26, h / 2), linePaint);
        canvas.drawLine(Offset(26, col2Ys[0]), Offset(26, col2Ys[1]), linePaint);
        for (final cy in col2Ys) {
          canvas.drawLine(Offset(26, cy), Offset(32, cy), linePaint);
        }
        canvas.drawLine(Offset(46, col2Ys[0]), Offset(54, col2Ys[0]), linePaint);
        canvas.drawLine(Offset(54, col3Ys[0]), Offset(54, col3Ys[1]), linePaint);
        canvas.drawLine(Offset(54, col3Ys[0]), Offset(60, col3Ys[0]), linePaint);
        canvas.drawLine(Offset(54, col3Ys[1]), Offset(60, col3Ys[1]), linePaint);
        canvas.drawLine(Offset(46, col2Ys[1]), Offset(54, col2Ys[1]), linePaint);
        canvas.drawLine(Offset(54, col3Ys[2]), Offset(54, col3Ys[3]), linePaint);
        canvas.drawLine(Offset(54, col3Ys[2]), Offset(60, col3Ys[2]), linePaint);
        canvas.drawLine(Offset(54, col3Ys[3]), Offset(60, col3Ys[3]), linePaint);

        canvas.drawCircle(rootCenter, 5.5, Paint()..color = Brand.softGreen);
        canvas.drawCircle(
          rootCenter,
          5.5,
          Paint()
            ..color = Brand.emerald
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.4,
        );
        for (final cy in col2Ys) {
          drawNode(
            Rect.fromCenter(center: Offset(39, cy), width: 14, height: 8.5),
            fill: Brand.goldSoft,
            stroke: Brand.gold,
          );
        }
        for (final cy in col3Ys) {
          drawNode(
            Rect.fromCenter(center: Offset(67, cy), width: 13, height: 7.5),
          );
        }

      case TreeLayoutMode.radial:
        final c = Offset(size.width / 2, size.height / 2);
        const ringR = 20.5;
        canvas.drawCircle(
          c,
          ringR,
          Paint()
            ..color = Brand.mintBorder
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.9,
        );
        for (var i = 0; i < 8; i++) {
          final a = -math.pi / 2 + i * (math.pi / 4);
          final p = c + Offset(math.cos(a), math.sin(a)) * ringR;
          canvas.drawLine(c, p, linePaint);
          canvas.drawCircle(p, 3.7, Paint()..color = Brand.goldSoft);
          canvas.drawCircle(
            p,
            3.7,
            Paint()
              ..color = Brand.gold
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.1,
          );
        }
        canvas.drawCircle(c, 8.5, Paint()..color = Brand.emerald);
        canvas.drawCircle(
          c,
          8.5,
          Paint()
            ..color = Brand.tealDeep
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.3,
        );
        canvas.drawCircle(
          c - const Offset(0, 1.5),
          2.2,
          Paint()..color = Colors.white,
        );
        canvas.drawArc(
          Rect.fromCenter(center: c + const Offset(0, 4.5), width: 7, height: 4.5),
          math.pi,
          math.pi,
          false,
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );

      case TreeLayoutMode.compact:
        final w = size.width;
        final top = Rect.fromCenter(center: Offset(w / 2, 11), width: 14, height: 7);
        final m1 = Rect.fromCenter(center: Offset(w * 0.34, 27), width: 13, height: 7);
        final m2 = Rect.fromCenter(center: Offset(w * 0.66, 27), width: 13, height: 7);
        final bXs = [w * 0.16, w * 0.38, w * 0.62, w * 0.84];
        canvas.drawLine(Offset(w / 2, 14.5), Offset(w / 2, 19), linePaint);
        canvas.drawLine(Offset(w * 0.34, 19), Offset(w * 0.66, 19), linePaint);
        canvas.drawLine(Offset(w * 0.34, 19), Offset(w * 0.34, 23.5), linePaint);
        canvas.drawLine(Offset(w * 0.66, 19), Offset(w * 0.66, 23.5), linePaint);
        canvas.drawLine(Offset(w * 0.34, 30.5), Offset(w * 0.34, 36), linePaint);
        canvas.drawLine(Offset(w * 0.66, 30.5), Offset(w * 0.66, 36), linePaint);
        canvas.drawLine(Offset(bXs[0], 36), Offset(bXs[1], 36), linePaint);
        canvas.drawLine(Offset(bXs[2], 36), Offset(bXs[3], 36), linePaint);
        for (final bx in bXs) {
          canvas.drawLine(Offset(bx, 36), Offset(bx, 41.5), linePaint);
          drawNode(
            Rect.fromCenter(center: Offset(bx, 45.5), width: 11.5, height: 7),
          );
        }
        drawNode(top);
        drawNode(m1, fill: Brand.goldSoft, stroke: Brand.gold);
        drawNode(m2, fill: Brand.goldSoft, stroke: Brand.gold);

      case TreeLayoutMode.generationCard:
        final w = size.width;
        // Generation 1 pill + 2 framed portrait cards joined by gold heart.
        final pill1 = Rect.fromCenter(center: Offset(w / 2, 7.5), width: 34, height: 5);
        drawNode(pill1, fill: Brand.goldSoft, stroke: Brand.gold);
        final g1Left = Rect.fromCenter(center: Offset(w * 0.34, 19), width: 17, height: 12);
        final g1Right = Rect.fromCenter(center: Offset(w * 0.66, 19), width: 17, height: 12);
        final spousePaint = Paint()
          ..color = Brand.gold
          ..strokeWidth = 1.3;
        canvas.drawLine(Offset(w * 0.34 + 8.5, 19), Offset(w * 0.66 - 8.5, 19), spousePaint);
        canvas.drawLine(Offset(w / 2, 19), Offset(w / 2, 28), linePaint);
        canvas.drawCircle(Offset(w / 2, 19), 2.3, Paint()..color = Brand.gold);
        drawNode(g1Left, fill: Colors.white, stroke: Brand.emerald);
        drawNode(g1Right, fill: Colors.white, stroke: Brand.emerald);
        canvas.drawCircle(Offset(w * 0.34, 16.5), 2.4, Paint()..color = Brand.gold);
        canvas.drawCircle(Offset(w * 0.66, 16.5), 2.4, Paint()..color = Brand.gold);

        // Generation 2 pill + 4 smaller portrait cards.
        final pill2 = Rect.fromCenter(center: Offset(w / 2, 31.5), width: 34, height: 5);
        drawNode(pill2, fill: Brand.goldSoft, stroke: Brand.gold);
        final g2Xs = [w * 0.16, w * 0.38, w * 0.62, w * 0.84];
        canvas.drawLine(Offset(g2Xs[0], 36), Offset(g2Xs[3], 36), linePaint);
        for (final gx in g2Xs) {
          canvas.drawLine(Offset(gx, 36), Offset(gx, 39), linePaint);
          drawNode(
            Rect.fromCenter(center: Offset(gx, 46), width: 13.5, height: 13.5),
            fill: Colors.white,
            stroke: Brand.emerald,
          );
          canvas.drawCircle(Offset(gx, 43.2), 2.2, Paint()..color = Brand.gold);
        }
    }
  }

  @override
  bool shouldRepaint(covariant _LayoutPreviewPainter old) => old.mode != mode;
}
