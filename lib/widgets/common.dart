import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_languages.dart';
import '../core/json.dart';
import '../core/photo_cache.dart';
import '../core/theme.dart';
import '../core/transliteration.dart';
import '../l10n/app_localizations.dart';
import '../models/auth_user.dart';
import '../models/enums.dart';
import '../models/family_tree.dart';
import '../models/person.dart';
import '../state/name_localization_controller.dart';
import '../state/tree_controller.dart';
import 'brand_art.dart';

/// Resolves [person]'s display name for the active UI locale, using saved
/// manual corrections first and falling back to automatic transliteration.
String localizedPersonName(
  BuildContext context,
  Person person, {
  bool listen = true,
}) {
  final code = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
  final names = listen
      ? Provider.of<NameLocalizationController?>(context)
      : Provider.of<NameLocalizationController?>(context, listen: false);
  return names?.displayName(person, code) ??
      transliteratePersonName(person.displayName, code);
}

/// Transliterates plain text (such as a family title or pending match name)
/// for the active UI locale.
String localizedText(
  BuildContext context,
  String text, {
  bool listen = true,
}) {
  final code = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
  final names = listen
      ? Provider.of<NameLocalizationController?>(context)
      : Provider.of<NameLocalizationController?>(context, listen: false);
  return names?.transliterateText(text, code) ??
      transliteratePersonName(text, code);
}

/// Opens a dialog where the user can refine or reset the regional spelling
/// for [person] in the active non-English language.
Future<void> showEditLocalizedSpellingDialog(
  BuildContext context,
  Person person,
) async {
  final locale = Localizations.localeOf(context);
  if (locale.languageCode == 'en') return;
  final lang = appLanguageForLocale(locale);
  final l10n = AppLocalizations.of(context);
  final names = context.read<NameLocalizationController?>();
  if (names == null) return;

  final auto = transliteratePersonName(person.displayName, lang.code);
  final messenger = ScaffoldMessenger.of(context);

  final edited = await showDialog<String>(
    context: context,
    builder: (_) => _EditLocalizedSpellingDialog(
      title: l10n.editLocalizedSpelling(lang.nativeName),
      originalLine: '${l10n.originalNameLabel}: ${person.displayName}',
      fieldLabel: l10n.localizedSpellingLabel(lang.nativeName),
      helperText: l10n.localizedSpellingHelper,
      resetLabel: l10n.resetToAuto,
      cancelLabel: l10n.cancel,
      saveLabel: l10n.save,
      initialText: names.displayName(person, lang.code),
      autoText: auto,
    ),
  );

  if (edited == null) return;
  if (edited.isEmpty || edited == auto) {
    await names.clearCustomName(person.id, lang.code);
  } else {
    await names.setCustomName(person.id, lang.code, edited);
  }
  messenger.showSnackBar(SnackBar(content: Text(l10n.spellingSaved)));
}

class _EditLocalizedSpellingDialog extends StatefulWidget {
  const _EditLocalizedSpellingDialog({
    required this.title,
    required this.originalLine,
    required this.fieldLabel,
    required this.helperText,
    required this.resetLabel,
    required this.cancelLabel,
    required this.saveLabel,
    required this.initialText,
    required this.autoText,
  });

  final String title;
  final String originalLine;
  final String fieldLabel;
  final String helperText;
  final String resetLabel;
  final String cancelLabel;
  final String saveLabel;
  final String initialText;
  final String autoText;

  @override
  State<_EditLocalizedSpellingDialog> createState() =>
      _EditLocalizedSpellingDialogState();
}

class _EditLocalizedSpellingDialogState
    extends State<_EditLocalizedSpellingDialog> {
  late final _controller = TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 320,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.originalLine,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Brand.muted,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: widget.fieldLabel,
                  helperText: widget.helperText,
                  helperMaxLines: 3,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            _controller.text = widget.autoText;
          },
          child: Text(widget.resetLabel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: Text(widget.saveLabel),
        ),
      ],
    );
  }
}

/// Page padding that keeps content at a readable width on wide screens.
EdgeInsets pagePadding(
  BuildContext context, {
  double top = 16,
  double bottom = 16,
}) {
  final side = math.max(16.0, (MediaQuery.sizeOf(context).width - 720) / 2);
  return EdgeInsets.fromLTRB(side, top, side, bottom);
}

/// Opens [screen]. A message left from the previous action is removed first,
/// so that it does not cover the new screen's buttons.
void openScreen(BuildContext context, Widget screen) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
}

class ErrorBanner extends StatelessWidget {
  const ErrorBanner(this.message, {super.key, this.onRetry});

  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final text = message;
    if (text == null) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(text, style: TextStyle(color: colors.onErrorContainer)),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              child: Text(AppLocalizations.of(context).retry),
            ),
        ],
      ),
    );
  }
}

/// Primary button that shows progress and blocks repeated taps while busy.
class BusyButton extends StatelessWidget {
  const BusyButton({
    super.key,
    required this.label,
    required this.busy,
    required this.onPressed,
  });

  final String label;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: busy ? null : onPressed,
    style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
    child: busy
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Text(label),
  );
}

class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    this.title,
    this.leading,
    this.trailing,
    this.borderColor = Brand.slate200,
    required this.children,
  });

  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final Color borderColor;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    color: Colors.white,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: borderColor),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      title!,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Brand.emeraldDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ?trailing,
                ],
              ),
            ),
          ...children,
        ],
      ),
    ),
  );
}

/// A person's circular avatar: shows their uploaded profile photo when
/// available and falls back cleanly to stylized initials.
class PersonAvatar extends StatelessWidget {
  const PersonAvatar(
    this.person, {
    super.key,
    this.radius = 20,
    this.overrideBytes,
    this.borderColor,
    this.borderWidth = 1.6,
    this.isSelfOverride,
  });

  final Person person;
  final double radius;
  final Uint8List? overrideBytes;
  final Color? borderColor;
  final double borderWidth;
  final bool? isSelfOverride;

  @override
  Widget build(BuildContext context) {
    final effectiveSelf = isSelfOverride ?? person.isSelf;
    final colors = effectiveSelf
        ? const [Color(0xFF12B886), Brand.emeraldDark]
        : switch (person.gender) {
            Gender.female => const [Color(0xFFD98A6C), Color(0xFFA94F5C)],
            Gender.male => const [Color(0xFF3E8E84), Color(0xFF0B5A52)],
            _ => const [Color(0xFF9AA8A0), Color(0xFF66756D)],
          };
    final fallback = DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Center(
        child: Text(
          localizedInitials(localizedPersonName(context, person)),
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            color: Colors.white,
            fontSize: radius * 0.68,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
    final innerSize = math.max(1.0, radius * 2 - 4 - borderWidth * 2);
    final effectiveBorder =
        borderColor ?? (effectiveSelf ? Brand.emerald : Brand.gold);

    final dpr = MediaQuery.devicePixelRatioOf(context);
    final decodePx = math.max(1, (innerSize * dpr).ceil());
    Widget content;
    if (overrideBytes != null && overrideBytes!.isNotEmpty) {
      content = ClipOval(
        child: Image.memory(
          overrideBytes!,
          width: innerSize,
          height: innerSize,
          cacheWidth: decodePx,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (_, _, _) => fallback,
        ),
      );
    } else if (person.photoUrl.isNotEmpty) {
      content = _RemotePersonPhoto(
        photoUrl: person.photoUrl,
        size: innerSize,
        fallback: fallback,
      );
    } else {
      content = fallback;
    }

    return Container(
      width: radius * 2,
      height: radius * 2,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: effectiveBorder, width: borderWidth),
      ),
      child: content,
    );
  }
}

class _RemotePersonPhoto extends StatefulWidget {
  const _RemotePersonPhoto({
    required this.photoUrl,
    required this.size,
    required this.fallback,
  });

  final String photoUrl;
  final double size;
  final Widget fallback;

  @override
  State<_RemotePersonPhoto> createState() => _RemotePersonPhotoState();
}

class _RemotePersonPhotoState extends State<_RemotePersonPhoto> {
  PhotoCache? _cache;
  Uint8List? _bytes;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nextCache = _maybePhotoCache(context);
    if (!identical(nextCache, _cache)) {
      _cache?.removeListener(_onCacheUpdate);
      _cache = nextCache;
      _cache?.addListener(_onCacheUpdate);
    }
    _sync();
  }

  @override
  void didUpdateWidget(covariant _RemotePersonPhoto oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.photoUrl != widget.photoUrl) {
      _sync();
    }
  }

  PhotoCache? _maybePhotoCache(BuildContext context) {
    try {
      return Provider.of<PhotoCache?>(context, listen: false);
    } on ProviderNotFoundException {
      return null;
    }
  }

  void _sync() {
    final cache = _cache;
    if (cache == null) {
      _bytes = null;
      return;
    }
    final mem = cache.cached(widget.photoUrl);
    if (mem != null) {
      _bytes = mem;
    } else {
      _bytes = null;
      cache.fetch(widget.photoUrl);
    }
  }

  void _onCacheUpdate() {
    final mem = _cache?.cached(widget.photoUrl);
    if (!identical(mem, _bytes) && mounted) {
      setState(() => _bytes = mem);
    }
  }

  @override
  void dispose() {
    _cache?.removeListener(_onCacheUpdate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes;
    if (bytes == null || bytes.isEmpty) {
      return widget.fallback;
    }
    final decodePx = math.max(
      1,
      (widget.size * MediaQuery.devicePixelRatioOf(context)).ceil(),
    );
    return ClipOval(
      child: Image.memory(
        bytes,
        width: widget.size,
        height: widget.size,
        cacheWidth: decodePx,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => widget.fallback,
      ),
    );
  }
}

/// Name with the website's gender symbol.
class PersonName extends StatelessWidget {
  const PersonName(
    this.person, {
    super.key,
    this.style,
    this.maxLines,
    this.textAlign,
    this.inline = false,
  });

  final Person person;
  final TextStyle? style;
  final int? maxLines;
  final TextAlign? textAlign;

  /// Puts the symbol right after the last word, for narrow cards.
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final displayName = localizedPersonName(context, person);
    final icon = switch (person.gender) {
      Gender.male => 'male_icon',
      Gender.female => 'female_icon',
      _ => null,
    };
    if (inline && icon != null) {
      return Text.rich(
        TextSpan(
          // A no-break space keeps the symbol on the last line.
          text: '$displayName\u00A0',
          children: [
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: AssetIcon(
                icon,
                width: style?.fontSize ?? 14,
                label: person.gender.label,
              ),
            ),
          ],
        ),
        textAlign: textAlign,
        style: style,
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            displayName,
            maxLines: maxLines,
            overflow: maxLines == null ? null : TextOverflow.ellipsis,
            textAlign: textAlign,
            // Keeps the symbol next to a name that wraps.
            textWidthBasis: TextWidthBasis.longestLine,
            style: style,
          ),
        ),
        if (icon != null)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: AssetIcon(
              icon,
              width: (style?.fontSize ?? 14) + 1,
              label: person.gender.label,
            ),
          ),
      ],
    );
  }
}

class RelationPill extends StatelessWidget {
  const RelationPill(this.person, {super.key, this.fontSize = 11.5});

  final Person person;
  final double fontSize;

  @override
  Widget build(BuildContext context) => TextPill(
    relationLabel(person, AppLocalizations.of(context)),
    background: Brand.goldSoft,
    foreground: Brand.amberDark,
    fontSize: fontSize,
  );
}

class TextPill extends StatelessWidget {
  const TextPill(
    this.label, {
    super.key,
    this.background = Brand.mintSoft,
    this.foreground = Brand.emeraldDeep,
    this.fontSize = 11.5,
  });

  final String label;
  final Color background;
  final Color foreground;
  final double fontSize;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: fontSize * 0.75, vertical: 2.5),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      label,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: foreground,
      ),
    ),
  );
}

/// Marks the signed-in member.
class YouBadge extends StatelessWidget {
  const YouBadge({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
    decoration: BoxDecoration(
      color: Brand.tealDeep,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Brand.gold.withValues(alpha: 0.75), width: 0.8),
      boxShadow: const [
        BoxShadow(
          color: Color(0x26064E46),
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
          size: 12,
          color: Brand.goldBright,
        ),
        const SizedBox(width: 4),
        Text(
          AppLocalizations.of(context).youBadge.toUpperCase(),
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: 0.4,
          ),
        ),
      ],
    ),
  );
}

/// Birth year and birthplace, whichever are recorded. The details sheet has the
/// full date.
class BirthFacts extends StatelessWidget {
  const BirthFacts(
    this.person, {
    super.key,
    this.vertical = false,
    this.compact = false,
  });

  final Person person;

  /// One fact per line instead of side by side.
  final bool vertical;

  /// Smaller, centered, and only the village of a "village, taluka, district".
  final bool compact;

  static bool any(Person person) =>
      person.dateOfBirth != null || blankToNull(person.birthplace) != null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final place = blankToNull(
      compact ? person.birthplace.split(',').first : person.birthplace,
    );
    final facts = [
      if (person.dateOfBirth case final born?)
        _fact('calendar_icon', '${born.year}', l10n.born),
      if (place != null)
        _fact('location_icon', capitalizeWords(place), l10n.birthplace),
    ];
    return vertical
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: facts,
          )
        : Wrap(
            alignment: compact ? WrapAlignment.center : WrapAlignment.start,
            spacing: compact ? 5 : 16,
            runSpacing: 3,
            children: facts,
          );
  }

  Widget _fact(String icon, String text, String meaning) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AssetIcon(icon, width: compact ? 12 : 16, label: meaning),
      SizedBox(width: compact ? 3 : 6),
      Flexible(
        child: Text(
          text,
          style: TextStyle(fontSize: compact ? 11 : 13, color: Brand.navy),
        ),
      ),
    ],
  );
}

/// The recorded facts of one person, as listed in the Vanshavali. Relatives
/// are looked up in the whole tree, not just the visible generation.
Map<String, String> vanshavaliFacts(
  Person person,
  TreeController tree, [
  AppLocalizations? l10n,
  NameLocalizationController? names,
  String languageCode = 'en',
]) {
  String resolve(Person p) =>
      names?.displayName(p, languageCode) ??
      transliteratePersonName(p.displayName, languageCode);
  final spouses = [
    for (final id in person.spouses)
      if (tree.person(id) case final spouse?) resolve(spouse),
  ];
  final children = [
    for (final c in tree.childrenOf(person.id))
      c.dateOfBirth == null
          ? resolve(c)
          : '${resolve(c)} (${c.dateOfBirth!.year})',
  ];
  final noneText = l10n?.none ?? 'None';
  return {
    l10n?.born ?? 'Born': ?formatDateOnly(person.dateOfBirth),
    l10n?.birthplace ?? 'Birthplace': ?blankToNull(person.birthplace),
    l10n?.married ?? 'Married': ?formatDateOnly(person.marriageDate),
    l10n?.died ?? 'Died': ?formatDateOnly(person.deathDate),
    l10n?.livesIn ?? 'Lives in': ?blankToNull(person.currentPlace),
    l10n?.maidenName ?? 'Maiden name': ?blankToNull(person.maidenName),
    l10n?.parentsVillage ?? "Parents' village": ?blankToNull(
      person.parentsVillage,
    ),
    l10n?.spouseCountLabel ?? 'Spouse(s)': spouses.isEmpty
        ? noneText
        : spouses.join(', '),
    l10n?.children ?? 'Children': children.isEmpty
        ? noneText
        : children.join(', '),
    l10n?.notes ?? 'Notes': ?blankToNull(person.notes),
  };
}

String initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length == 1) {
    return parts.first.characters.take(2).toString().toUpperCase();
  }
  return (parts.first.characters.first + parts.last.characters.first)
      .toUpperCase();
}

String genderLabel(Gender gender, AppLocalizations l10n) => switch (gender) {
  Gender.unspecified => l10n.genderUnspecified,
  Gender.female => l10n.genderFemale,
  Gender.male => l10n.genderMale,
  Gender.other => l10n.genderOther,
};

String parentTypeLabel(ParentType type, AppLocalizations l10n) => switch (type) {
  ParentType.biological => l10n.parentBiological,
  ParentType.adoptive => l10n.parentAdoptive,
  ParentType.step => l10n.parentStep,
};

String relativeRelationLabel(
  RelativeRelation relation,
  AppLocalizations l10n,
) => switch (relation) {
  RelativeRelation.father => l10n.father,
  RelativeRelation.mother => l10n.mother,
  RelativeRelation.spouse => l10n.spouse,
  RelativeRelation.brother => l10n.brother,
  RelativeRelation.sister => l10n.sister,
  RelativeRelation.child => l10n.child,
};

String relationLabel(Person person, [AppLocalizations? l10n]) {
  final rel = person.relationToUser;
  if (rel == null || rel.trim().isEmpty) {
    return l10n?.relativeDefault ?? 'Relative';
  }
  return capitalizeWords(rel);
}

String generationLabel(int? generation, [AppLocalizations? l10n]) =>
    switch (generation) {
      null => l10n?.unlinkedMembers ?? 'Unlinked members',
      1 => l10n?.generationOldest ?? 'Generation 1 — Oldest known ancestors',
      final g => l10n?.generationN(g) ?? 'Generation $g',
    };

/// People grouped by generation, oldest first and unlinked members last.
List<(int?, List<Person>)> groupByGeneration(Iterable<Person> people) {
  final groups = <int?, List<Person>>{};
  for (final p in people) {
    groups.putIfAbsent(p.generation, () => []).add(p);
  }
  final keys = groups.keys.toList()
    ..sort((a, b) {
      if (a == null) return 1;
      if (b == null) return -1;
      return a.compareTo(b);
    });
  return [for (final key in keys) (key, groups[key]!)];
}

/// Memorial ribbon icon paired with the Deceased status badge.
class MemorialRibbonIcon extends StatelessWidget {
  const MemorialRibbonIcon({
    super.key,
    this.size = 13,
    this.color = Colors.white,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _MemorialRibbonPainter(color),
    );
  }
}

class _MemorialRibbonPainter extends CustomPainter {
  const _MemorialRibbonPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.5, w * 0.14)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(w * 0.24, h * 0.90)
      ..lineTo(w * 0.68, h * 0.36)
      ..cubicTo(w * 0.78, h * 0.20, w * 0.68, h * 0.08, w * 0.50, h * 0.08)
      ..cubicTo(w * 0.32, h * 0.08, w * 0.22, h * 0.20, w * 0.32, h * 0.36)
      ..lineTo(w * 0.76, h * 0.90);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _MemorialRibbonPainter old) => old.color != color;
}

/// Accessible life-status pill showing both an icon and text label (Alive / Deceased).
class LifeStatusBadge extends StatelessWidget {
  const LifeStatusBadge({
    super.key,
    required this.isAlive,
    this.compact = false,
    this.light = false,
  });

  final bool isAlive;
  final bool compact;
  final bool light;

  static const _deceasedBg = Color(0xFF5C6770);
  static const _deceasedLightBg = Color(0xFFECEFF1);
  static const _deceasedLightFg = Color(0xFF374151);
  static const _deceasedLightBorder = Color(0xFFCBD5E1);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = isAlive ? l10n.aliveLabel : l10n.deceasedLabel;
    final bg = isAlive
        ? (light ? Brand.softGreen : Brand.emerald)
        : (light ? _deceasedLightBg : _deceasedBg);
    final fg = isAlive
        ? (light ? Brand.emeraldDeep : Colors.white)
        : (light ? _deceasedLightFg : Colors.white);
    final borderColor = isAlive
        ? (light ? Brand.mintBorder : Brand.emeraldDark)
        : (light ? _deceasedLightBorder : const Color(0xFF475569));

    return Semantics(
      label: '${l10n.lifeStatusLabel}: $label',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 6.5 : 9,
          vertical: compact ? 2 : 3.5,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 0.9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isAlive)
              Icon(
                Icons.monitor_heart_outlined,
                size: compact ? 10.5 : 13,
                color: light ? Brand.emerald : Colors.white,
              )
            else
              MemorialRibbonIcon(size: compact ? 10.5 : 13, color: fg),
            SizedBox(width: compact ? 3 : 4.5),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: compact ? 9.2 : 11,
                  fontWeight: FontWeight.w800,
                  color: fg,
                  height: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tappable date input with a clear button and optional [FormField] validation.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.validator,
    this.maxDate,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final FormFieldValidator<DateTime>? validator;
  final DateTime? maxDate;

  Future<void> _pick(
    BuildContext context,
    FormFieldState<DateTime>? fieldState,
  ) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final current = value;
    var first = DateTime(1500);
    var last = maxDate ?? DateTime(today.year + 10, 12, 31);
    if (current != null && current.isBefore(first)) first = current;
    if (current != null && current.isAfter(last)) last = current;
    final initial = current ?? (today.isAfter(last) ? last : today);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      initialDatePickerMode: current == null
          ? DatePickerMode.year
          : DatePickerMode.day,
      helpText: label,
    );
    if (picked != null) {
      fieldState?.didChange(picked);
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget buildDecorator([FormFieldState<DateTime>? fieldState]) => InkWell(
      onTap: () => _pick(context, fieldState),
      child: InputDecorator(
        isEmpty: value == null,
        decoration: InputDecoration(
          labelText: label,
          errorText: fieldState?.errorText,
          suffixIcon: value == null
              ? const Icon(Icons.calendar_today, size: 18)
              : IconButton(
                  tooltip: AppLocalizations.of(context).clearField(label),
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () {
                    fieldState?.didChange(null);
                    onChanged(null);
                  },
                ),
        ),
        child: value == null ? null : Text(formatDateOnly(value)!),
      ),
    );

    if (validator == null) return buildDecorator();
    return FormField<DateTime>(
      initialValue: value,
      validator: (_) => validator!(value),
      builder: buildDecorator,
    );
  }
}

/// Test seam for verifying `tel:` URI launches in widget tests.
@visibleForTesting
Future<bool> Function(Uri uri)? debugDialLauncherOverride;

/// Opens the device dialer with [phoneNumber]. Never logs the phone number.
Future<void> launchPhoneDialer(BuildContext context, String phoneNumber) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final cleaned = phoneNumber.trim().replaceAll(RegExp(r'[^\d+]'), '');
  if (cleaned.isEmpty) return;
  final uri = Uri(scheme: 'tel', path: cleaned);
  var launched = false;
  try {
    final override = debugDialLauncherOverride;
    if (override != null) {
      launched = await override(uri);
    } else {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  } on Exception {
    launched = false;
  }
  if (!launched && context.mounted) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.dialerUnavailable)));
  }
}

/// A single row in the Profile Information section.
class ProfileInfoEntry {
  const ProfileInfoEntry({
    required this.icon,
    required this.label,
    required this.value,
    this.isMuted = false,
    this.valueWidget,
    this.trailingAction,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isMuted;
  final Widget? valueWidget;
  final Widget? trailingAction;
}

/// Builds the Profile Information rows shared by [MemberDetailsSheet] and
/// [PersonScreen] with leading icons, `:` separators, wrapping multi-line
/// values, and an optional tap-to-call button for contact numbers.
List<ProfileInfoEntry> buildProfileInfoEntries(
  BuildContext context, {
  required Person person,
  required AppLocalizations l10n,
  required AppLanguage lang,
  required String? dobText,
  TreeDetails? treeDetails,
  AuthUser? authUser,
}) {
  final nativeVillage = blankToNull(person.nativeVillage) ??
      (person.isSelf && !person.hasNativeVillage
          ? (blankToNull(treeDetails?.nativeVillage) ??
                blankToNull(authUser?.nativeVillage))
          : null);
  final gotra = blankToNull(person.gotra) ??
      (person.isSelf && !person.hasGotra
          ? blankToNull(treeDetails?.gotra)
          : null);
  final kul = blankToNull(person.kul) ??
      (person.isSelf && !person.hasKul
          ? blankToNull(treeDetails?.kul)
          : null);
  final phone = blankToNull(person.contactNumber) ??
      (person.isSelf && !person.hasContactNumber
          ? blankToNull(authUser?.contactNumber)
          : null);
  final address = blankToNull(person.currentAddress) ??
      (person.isSelf && !person.hasCurrentAddress
          ? blankToNull(authUser?.currentAddress)
          : null);
  final optionalExtras = <(IconData, String, String?)>[
    if (lang.code != 'en')
      (Icons.translate_rounded, l10n.originalNameLabel, person.displayName),
    (Icons.email_outlined, l10n.emailLabel, blankToNull(person.email)),
    (Icons.favorite_border_rounded, l10n.marriageDate, displayDate(person.marriageDate)),
    (Icons.location_city_outlined, l10n.currentPlace, blankToNull(person.currentPlace)),
    (Icons.badge_outlined, l10n.maidenName, blankToNull(person.maidenName)),
    (Icons.holiday_village_outlined, l10n.parentsVillage, blankToNull(person.parentsVillage)),
    (Icons.notes_rounded, l10n.notes, blankToNull(person.notes)),
  ];

  final ageYears = person.ageYears();
  final deathText = displayDate(person.deathDate);

  return [
    for (final (icon, label, val) in optionalExtras)
      if (label == l10n.originalNameLabel && val != null)
        ProfileInfoEntry(icon: icon, label: label, value: val),
    ProfileInfoEntry(
      icon: person.isAlive
          ? Icons.favorite_outline_rounded
          : Icons.event_note_outlined,
      label: l10n.lifeStatusLabel,
      value: person.isAlive ? l10n.aliveLabel : l10n.deceasedLabel,
      valueWidget: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: LifeStatusBadge(isAlive: person.isAlive, light: true),
        ),
      ),
    ),
    ProfileInfoEntry(
      icon: switch (person.gender) {
        Gender.male => Icons.male_rounded,
        Gender.female => Icons.female_rounded,
        _ => Icons.wc_rounded,
      },
      label: l10n.genderHeading,
      value: genderLabel(person.gender, l10n),
    ),
    ProfileInfoEntry(
      icon: Icons.calendar_today_outlined,
      label: l10n.dateOfBirth,
      value: dobText ?? l10n.unknown,
    ),
    if (ageYears != null)
      ProfileInfoEntry(
        icon: Icons.cake_outlined,
        label: person.isAlive ? l10n.ageLabel : l10n.ageAtDeathLabel,
        value: l10n.yearsCount(ageYears),
      ),
    if (person.isDeceased || deathText != null)
      ProfileInfoEntry(
        icon: Icons.event_note_outlined,
        label: l10n.deathDate,
        value: deathText ?? l10n.unknown,
        isMuted: deathText == null,
      ),
    ProfileInfoEntry(
      icon: Icons.location_on_outlined,
      label: l10n.birthplace,
      value: blankToNull(person.birthplace) ?? l10n.unknown,
    ),
    ProfileInfoEntry(
      icon: Icons.holiday_village_outlined,
      label: l10n.nativeVillage,
      value: nativeVillage ?? l10n.notProvided,
      isMuted: nativeVillage == null,
    ),
    ProfileInfoEntry(
      icon: Icons.auto_awesome_outlined,
      label: l10n.gotra,
      value: gotra ?? l10n.notProvided,
      isMuted: gotra == null,
    ),
    ProfileInfoEntry(
      icon: Icons.family_restroom_outlined,
      label: l10n.kulSurname,
      value: kul ?? l10n.notProvided,
      isMuted: kul == null,
    ),
    if (person.isAlive || phone != null)
      ProfileInfoEntry(
        icon: Icons.phone_outlined,
        label: l10n.contactNumber,
        value: phone ?? l10n.notProvided,
        isMuted: phone == null,
        trailingAction: phone == null
            ? null
            : Tooltip(
                message: l10n.callPersonTooltip,
                child: Material(
                  color: Brand.emeraldLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Brand.mintBorder),
                  ),
                  child: InkWell(
                    onTap: () => launchPhoneDialer(context, phone),
                    borderRadius: BorderRadius.circular(10),
                    child: const Padding(
                      padding: EdgeInsets.all(7),
                      child: Icon(
                        Icons.phone_in_talk_rounded,
                        size: 17,
                        color: Brand.emeraldDark,
                      ),
                    ),
                  ),
                ),
              ),
      ),
    if (person.isAlive)
      ProfileInfoEntry(
        icon: Icons.home_outlined,
        label: l10n.currentAddress,
        value: address ?? l10n.notProvided,
        isMuted: address == null,
      )
    else if (address != null)
      ProfileInfoEntry(
        icon: Icons.home_outlined,
        label: l10n.lastKnownAddressLabel,
        value: address,
      ),
    for (final (icon, label, val) in optionalExtras)
      if (label != l10n.originalNameLabel && val != null)
        ProfileInfoEntry(icon: icon, label: label, value: val),
  ];
}

class ProfileInfoList extends StatelessWidget {
  const ProfileInfoList({super.key, required this.entries});

  final List<ProfileInfoEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, entry) in entries.indexed)
          Padding(
            padding: EdgeInsets.only(
              bottom: index == entries.length - 1 ? 0 : 10,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    entry.icon,
                    size: 18,
                    color: Brand.emeraldDark,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 108,
                  child: Text(
                    entry.label,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Brand.slate500,
                    ),
                  ),
                ),
                const Text(
                  ':  ',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Brand.slate500,
                  ),
                ),
                Expanded(
                  child: entry.valueWidget ??
                      Text(
                        entry.value,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight:
                              entry.isMuted ? FontWeight.w500 : FontWeight.w600,
                          color: entry.isMuted ? Brand.slate500 : Brand.navy,
                          height: 1.35,
                        ),
                      ),
                ),
                if (entry.trailingAction != null) ...[
                  const SizedBox(width: 8),
                  entry.trailingAction!,
                ],
              ],
            ),
          ),
      ],
    );
  }
}
