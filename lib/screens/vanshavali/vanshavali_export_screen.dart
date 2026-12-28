import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../models/person.dart';
import '../../models/vanshavali_export_options.dart';
import '../../services/vanshavali_pdf_service.dart';
import '../../state/tree_controller.dart';
import 'vanshavali_preview_screen.dart';

/// Export configuration screen for choosing one of the four Vanshavali PDF
/// document formats and one of the three print color modes.
class VanshavaliExportScreen extends StatefulWidget {
  const VanshavaliExportScreen({super.key, required this.people});

  final List<Person> people;

  @override
  State<VanshavaliExportScreen> createState() => _VanshavaliExportScreenState();
}

class _VanshavaliExportScreenState extends State<VanshavaliExportScreen> {
  VanshavaliPdfFormat _format = VanshavaliPdfFormat.treeDiagram;
  PdfColorMode _colorMode = PdfColorMode.color;

  @override
  void initState() {
    super.initState();
    _restoreSavedOptions();
  }

  Future<void> _restoreSavedOptions() async {
    final saved = await VanshavaliPdfService.loadSavedOptions();
    if (!mounted) return;
    setState(() {
      _format = saved.format;
      _colorMode = saved.colorMode;
    });
  }

  void _updateOptions({
    VanshavaliPdfFormat? format,
    PdfColorMode? colorMode,
  }) {
    final next = VanshavaliExportOptions(
      format: format ?? _format,
      colorMode: colorMode ?? _colorMode,
    );
    setState(() {
      _format = next.format;
      _colorMode = next.colorMode;
    });
    VanshavaliPdfService.saveOptions(next);
  }

  void _openPreview() {
    final tree = context.read<TreeController>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => VanshavaliPreviewScreen(
          tree: tree,
          people: widget.people,
          options: VanshavaliExportOptions(
            format: _format,
            colorMode: _colorMode,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final formats = [
      (
        VanshavaliPdfFormat.treeDiagram,
        l10n.pdfFormatTreeGraph,
        l10n.pdfFormatTreeGraphDesc,
        Icons.account_tree_outlined,
      ),
      (
        VanshavaliPdfFormat.letterhead,
        l10n.pdfFormatMemberList,
        l10n.pdfFormatMemberListDesc,
        Icons.article_outlined,
      ),
      (
        VanshavaliPdfFormat.cardLayout,
        l10n.pdfFormatGenerationReport,
        l10n.pdfFormatGenerationReportDesc,
        Icons.groups_outlined,
      ),
      (
        VanshavaliPdfFormat.familySummary,
        l10n.pdfFormatFamilySummary,
        l10n.pdfFormatFamilySummaryDesc,
        Icons.contact_page_outlined,
      ),
      (
        VanshavaliPdfFormat.lineByLine,
        l10n.pdfFormatCompleteVanshavali,
        l10n.pdfFormatCompleteVanshavaliDesc,
        Icons.picture_as_pdf_outlined,
      ),
    ];

    final colorModes = [
      (PdfColorMode.color, l10n.colorModeColor),
      (PdfColorMode.blackAndWhite, l10n.colorModeBlackAndWhite),
      (PdfColorMode.grayscale, l10n.colorModeGrayscale),
    ];

    return Scaffold(
      backgroundColor: Brand.ivory,
      body: Column(
        children: [
          _ExportHeader(
            title: l10n.printSaveVanshavaliTitle,
            isRtl: isRtl,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.flip(
                        flipX: isRtl,
                        child: Image.asset(
                          'assets/images/leaf_left.png',
                          width: 34,
                          height: 34,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.eco_outlined,
                            color: Brand.emeraldDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.choosePrintFormat,
                              style: const TextStyle(
                                fontFamily: Brand.headingFont,
                                fontFamilyFallback: Brand.fontFallbacks,
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                color: Brand.navy,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.choosePrintFormatSubtitle,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Brand.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  for (final (format, title, desc, icon) in formats) ...[
                    _FormatOptionCard(
                      format: format,
                      title: title,
                      description: desc,
                      icon: icon,
                      selected: _format == format,
                      onTap: () => _updateOptions(format: format),
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.print_outlined,
                        size: 20,
                        color: Brand.tealDeep,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.printOptionsTitle,
                          style: const TextStyle(
                            fontFamily: Brand.headingFont,
                            fontFamilyFallback: Brand.fontFallbacks,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Brand.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final (i, (mode, label)) in colorModes.indexed) ...[
                        if (i > 0) const SizedBox(width: 8),
                        Expanded(
                          child: _ColorModeCard(
                            mode: mode,
                            label: label,
                            selected: _colorMode == mode,
                            onTap: () => _updateOptions(colorMode: mode),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Brand.mintBorder)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x14064E46),
                    blurRadius: 12,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: OutlinedButton.icon(
                      onPressed: _openPreview,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 50),
                        side: const BorderSide(color: Brand.emerald),
                        foregroundColor: Brand.tealDeep,
                      ),
                      icon: const Icon(Icons.visibility_outlined, size: 19),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.previewButton, maxLines: 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 6,
                    child: FilledButton.icon(
                      onPressed: _openPreview,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 50),
                        backgroundColor: Brand.emerald,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.description_outlined, size: 19),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.generatePdfButton, maxLines: 1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExportHeader extends StatelessWidget {
  const _ExportHeader({
    required this.title,
    required this.isRtl,
    required this.onBack,
  });

  final String title;
  final bool isRtl;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return CustomPaint(
      painter: const _ExportCurvePainter(),
      child: ClipPath(
        clipper: const _ExportCurveClipper(),
        child: Container(
          padding: EdgeInsets.fromLTRB(6, top + 6, 12, 22),
          decoration: const BoxDecoration(gradient: Brand.headerGradient),
          child: Stack(
            children: [
              PositionedDirectional(
                top: -6,
                end: -8,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0.35,
                    child: Transform.flip(
                      flipX: isRtl,
                      child: Image.asset(
                        'assets/images/leaf_right.png',
                        width: 68,
                        height: 48,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                    onPressed: onBack,
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: Brand.headingFont,
                        fontFamilyFallback: Brand.fontFallbacks,
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExportCurveClipper extends CustomClipper<Path> {
  const _ExportCurveClipper();

  @override
  Path getClip(Size size) => Path()
    ..lineTo(0, size.height - 12)
    ..quadraticBezierTo(
      size.width * 0.5,
      size.height + 6,
      size.width,
      size.height - 12,
    )
    ..lineTo(size.width, 0)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _ExportCurvePainter extends CustomPainter {
  const _ExportCurvePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height - 12)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + 6,
        size.width,
        size.height - 12,
      );
    canvas.drawPath(
      path,
      Paint()
        ..color = Brand.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FormatOptionCard extends StatelessWidget {
  const _FormatOptionCard({
    required this.format,
    required this.title,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final VanshavaliPdfFormat format;
  final String title;
  final String description;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Brand.softGreen : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? Brand.emerald : Brand.mintBorder,
              width: selected ? 1.8 : 1,
            ),
            boxShadow: selected ? Brand.cardShadow : null,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected ? Colors.white : Brand.ivory,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selected ? Brand.emerald : Brand.mintBorder,
                  ),
                ),
                child: _FormatThumbnail(format: format, active: selected),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          icon,
                          size: 16,
                          color: selected ? Brand.tealDeep : Brand.muted,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Brand.navy,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Brand.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? Brand.emerald : Brand.slate300,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact schematic thumbnail depicting each format's layout structure.
class _FormatThumbnail extends StatelessWidget {
  const _FormatThumbnail({required this.format, required this.active});

  final VanshavaliPdfFormat format;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final primary = active ? Brand.tealDeep : Brand.muted;
    final secondary = active ? Brand.gold : Brand.slate300;
    return Padding(
      padding: const EdgeInsets.all(6),
      child: switch (format) {
        VanshavaliPdfFormat.cardLayout => Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(height: 5, decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(2))),
            Row(
              children: [
                Expanded(child: Container(height: 11, decoration: BoxDecoration(border: Border.all(color: primary), borderRadius: BorderRadius.circular(2)))),
                const SizedBox(width: 3),
                Expanded(child: Container(height: 11, decoration: BoxDecoration(border: Border.all(color: primary), borderRadius: BorderRadius.circular(2)))),
              ],
            ),
            Row(
              children: [
                Expanded(child: Container(height: 9, decoration: BoxDecoration(border: Border.all(color: secondary), borderRadius: BorderRadius.circular(2)))),
                const SizedBox(width: 3),
                Expanded(child: Container(height: 9, decoration: BoxDecoration(border: Border.all(color: secondary), borderRadius: BorderRadius.circular(2)))),
              ],
            ),
          ],
        ),
        VanshavaliPdfFormat.lineByLine => Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final w in const [1.0, 0.85, 1.0, 0.72])
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: w,
                  child: Container(
                    height: 3.5,
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: w == 1.0 ? 0.9 : 0.45),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
          ],
        ),
        VanshavaliPdfFormat.letterhead => Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(height: 6, decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(2))),
            Container(height: 2, color: secondary),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(
                  border: Border.all(color: primary.withValues(alpha: 0.7)),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Divider(height: 1, color: primary.withValues(alpha: 0.5)),
                    Divider(height: 1, color: primary.withValues(alpha: 0.5)),
                  ],
                ),
              ),
            ),
          ],
        ),
        VanshavaliPdfFormat.treeDiagram => Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(width: 14, height: 6, decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(2))),
            Container(width: 18, height: 1.5, color: secondary),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 12, height: 8, decoration: BoxDecoration(border: Border.all(color: primary), borderRadius: BorderRadius.circular(2))),
                Container(width: 12, height: 8, decoration: BoxDecoration(border: Border.all(color: primary), borderRadius: BorderRadius.circular(2))),
              ],
            ),
          ],
        ),
        VanshavaliPdfFormat.familySummary => Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: 11,
              decoration: BoxDecoration(
                color: secondary.withValues(alpha: 0.35),
                border: Border.all(color: secondary),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Container(height: 3.5, color: primary.withValues(alpha: 0.85)),
            Container(height: 3.5, color: primary.withValues(alpha: 0.45)),
          ],
        ),
      },
    );
  }
}

class _ColorModeCard extends StatelessWidget {
  const _ColorModeCard({
    required this.mode,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final PdfColorMode mode;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final badge = switch (mode) {
      PdfColorMode.color => Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: SweepGradient(
            colors: [
              Brand.emerald,
              Brand.gold,
              Brand.rose,
              Brand.sky,
              Brand.emerald,
            ],
          ),
        ),
      ),
      PdfColorMode.blackAndWhite => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: Colors.black, width: 1.6),
        ),
        child: const Icon(Icons.print_outlined, size: 15, color: Colors.black),
      ),
      PdfColorMode.grayscale => Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFF374151), Color(0xFFD1D5DB)],
          ),
        ),
      ),
    };

    return Material(
      color: selected ? Brand.softGreen : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? Brand.emerald : Brand.mintBorder,
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              badge,
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    color: Brand.navy,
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
