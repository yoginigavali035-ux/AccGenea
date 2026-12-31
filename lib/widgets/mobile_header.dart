import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_brand.dart';
import '../core/app_languages.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/family_tree.dart';
import '../models/person.dart';
import '../screens/about_screen.dart';
import '../screens/language_screen.dart';
import '../state/locale_controller.dart';
import 'account_policy_links.dart';
import 'brand_art.dart';

/// Deep teal curved mobile header with the VanshVaat logo, title, member
/// count pill, search toggle/expandable bar, notification bell, and profile menu.
class MobileTreeHeader extends StatelessWidget {
  const MobileTreeHeader({
    super.key,
    required this.title,
    required this.memberCount,
    required this.pendingRequests,
    required this.userEmail,
    required this.me,
    required this.details,
    required this.onOpenNotifications,
    required this.onOpenMe,
    required this.onRefresh,
    required this.onEditDetails,
    required this.onLogout,
    this.searchOpen = false,
    this.searchController,
    this.searchFocusNode,
    this.onToggleSearch,
    this.onSearchChanged,
    this.onClearSearch,
  });

  final String title;
  final int memberCount;
  final int pendingRequests;
  final String userEmail;
  final Person? me;
  final TreeDetails? details;
  final VoidCallback onOpenNotifications;
  final ValueChanged<Person> onOpenMe;
  final VoidCallback onRefresh;
  final ValueChanged<TreeDetails> onEditDetails;
  final VoidCallback onLogout;
  final bool searchOpen;
  final TextEditingController? searchController;
  final FocusNode? searchFocusNode;
  final VoidCallback? onToggleSearch;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onClearSearch;

  Future<void> _openProfileMenu(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final currentLang =
        context.read<LocaleController?>()?.currentLanguage ??
        appLanguageForLocale(Localizations.localeOf(context));

    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10n.accountAndOptions,
      barrierColor: Colors.black.withValues(alpha: 0.22),
      transitionDuration: const Duration(milliseconds: 210),
      transitionBuilder: (context, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1).animate(curved),
            alignment: isRtl ? Alignment.topLeft : Alignment.topRight,
            child: child,
          ),
        );
      },
      pageBuilder: (dialogContext, _, _) => _ProfileMenuDialog(
        userEmail: userEmail,
        currentLanguageName: currentLang.nativeName,
        me: me,
        details: details,
        onOpenMe: () {
          Navigator.of(dialogContext).pop();
          if (me != null) onOpenMe(me!);
        },
        onRefresh: () {
          Navigator.of(dialogContext).pop();
          onRefresh();
        },
        onEditDetails: () {
          Navigator.of(dialogContext).pop();
          if (details != null) onEditDetails(details!);
        },
        onOpenLanguage: () {
          Navigator.of(dialogContext).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const LanguageScreen()),
          );
        },
        onOpenAbout: () {
          Navigator.of(dialogContext).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
          );
        },
        onSignOut: () async {
          Navigator.of(dialogContext).pop();
          final confirmed = await showDialog<bool>(
            context: context,
            builder: (confirmContext) => AlertDialog(
              title: Text(l10n.signOutConfirmTitle),
              content: Text(l10n.signOutConfirmBody),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(confirmContext).pop(false),
                  child: Text(l10n.cancel),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFC81E1E),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(confirmContext).pop(true),
                  child: Text(l10n.signOut),
                ),
              ],
            ),
          );
          if (confirmed == true) {
            onLogout();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final topPadding = MediaQuery.paddingOf(context).top;
    final compact = MediaQuery.sizeOf(context).width < 380;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: Container(
        padding: EdgeInsets.fromLTRB(12, topPadding + 6, 8, searchOpen ? 12 : 10),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const AppLogo(size: 42, framed: true),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.appName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: Brand.headingFont,
                          fontFamilyFallback: Brand.fontFallbacks,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 1),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (title.isNotEmpty && title != l10n.appName)
                              Text(
                                '$title ',
                                maxLines: 1,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  height: 1.2,
                                ),
                              ),
                            Text(
                              l10n.familyTree,
                              maxLines: 1,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Brand.goldBright,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                _MemberCountPill(count: memberCount, compact: compact),
                if (onToggleSearch != null) ...[
                  const SizedBox(width: 2),
                  IconButton(
                    tooltip: l10n.searchMembersTooltip,
                    onPressed: onToggleSearch,
                    padding: EdgeInsets.zero,
                    style: IconButton.styleFrom(
                      minimumSize: const Size.square(38),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: searchOpen
                            ? Brand.gold.withValues(alpha: 0.28)
                            : Colors.white.withValues(alpha: 0.14),
                        border: Border.all(
                          color: searchOpen
                              ? Brand.goldBright
                              : Colors.white.withValues(alpha: 0.78),
                          width: 1.3,
                        ),
                      ),
                      child: const Icon(
                        Icons.search_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
                IconButton(
                  tooltip: l10n.joinRequestsTooltip,
                  style: IconButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size.square(38),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: onOpenNotifications,
                  icon: Badge(
                    isLabelVisible: pendingRequests > 0,
                    backgroundColor: Brand.rose,
                    textColor: Colors.white,
                    label: Text('$pendingRequests'),
                    child: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.accountAndOptions,
                  onPressed: () => _openProfileMenu(context),
                  padding: EdgeInsets.zero,
                  style: IconButton.styleFrom(
                    minimumSize: const Size.square(38),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.85),
                        width: 1.4,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 210),
              curve: Curves.easeOutCubic,
              child: searchOpen
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: TextField(
                        controller: searchController,
                        focusNode: searchFocusNode,
                        onChanged: onSearchChanged,
                        textInputAction: TextInputAction.search,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Brand.navy,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.searchFamilyMemberHint,
                          hintStyle: const TextStyle(
                            fontSize: 13.5,
                            color: Brand.slate500,
                            fontWeight: FontWeight.w500,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: Brand.tealDeep,
                            size: 20,
                          ),
                          suffixIcon: IconButton(
                            tooltip: l10n.clearSearch,
                            onPressed: onClearSearch,
                            icon: const Icon(
                              Icons.close_rounded,
                              color: Brand.slate600,
                              size: 19,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: Brand.mintBorder,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: Brand.mintBorder,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: Brand.gold,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuDialog extends StatelessWidget {
  const _ProfileMenuDialog({
    required this.userEmail,
    required this.currentLanguageName,
    required this.me,
    required this.details,
    required this.onOpenMe,
    required this.onRefresh,
    required this.onEditDetails,
    required this.onOpenLanguage,
    required this.onOpenAbout,
    required this.onSignOut,
  });

  final String userEmail;
  final String currentLanguageName;
  final Person? me;
  final TreeDetails? details;
  final VoidCallback onOpenMe;
  final VoidCallback onRefresh;
  final VoidCallback onEditDetails;
  final VoidCallback onOpenLanguage;
  final VoidCallback onOpenAbout;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.topEnd,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 62, 12, 16),
          child: Material(
            color: Colors.transparent,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 308,
                maxHeight: media.size.height * 0.82,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFCFBF7),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Brand.mintBorder),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x2E064E46),
                      blurRadius: 24,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ProfileMenuHeader(email: userEmail, isRtl: isRtl),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 14),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (me != null)
                              _ProfileMenuItem(
                                icon: Icons.badge_outlined,
                                title: l10n.myProfile,
                                isRtl: isRtl,
                                onTap: onOpenMe,
                              ),
                            _ProfileMenuItem(
                              icon: Icons.refresh_rounded,
                              title: l10n.refresh,
                              isRtl: isRtl,
                              onTap: onRefresh,
                            ),
                            if (details != null)
                              _ProfileMenuItem(
                                icon: Icons.edit_outlined,
                                title: l10n.editFamilyDetails,
                                isRtl: isRtl,
                                onTap: onEditDetails,
                              ),
                            const SizedBox(height: 2),
                            _ProfileMenuItem(
                              icon: Icons.translate_rounded,
                              title: l10n.language,
                              subtitle: currentLanguageName,
                              highlighted: true,
                              isRtl: isRtl,
                              onTap: onOpenLanguage,
                            ),
                            const SizedBox(height: 2),
                            _ProfileMenuItem(
                              icon: Icons.info_outline_rounded,
                              title: MaterialLocalizations.of(
                                context,
                              ).aboutListTileTitle(l10n.appName),
                              isRtl: isRtl,
                              onTap: onOpenAbout,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 8,
                              ),
                              child: Divider(
                                height: 1,
                                color: Brand.mintBorder,
                              ),
                            ),
                            _SignOutTile(
                              label: l10n.signOut,
                              onTap: onSignOut,
                            ),
                            AccountPolicyLinks(email: userEmail),
                          ],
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
}

class _ProfileMenuHeader extends StatelessWidget {
  const _ProfileMenuHeader({required this.email, required this.isRtl});

  final String email;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _HeaderWavePainter(),
      child: ClipPath(
        clipper: const _HeaderWaveClipper(),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(gradient: Brand.headerGradient),
          child: Stack(
            children: [
              PositionedDirectional(
                top: -6,
                end: -4,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0.28,
                    child: Transform.flip(
                      flipX: isRtl,
                      child: Image.asset(
                        'assets/images/leaf_right.png',
                        width: 72,
                        height: 54,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 26),
                child: Row(
                  children: [
                    const AppLogo(size: 62, framed: true),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            AppBrand.displayName,
                            style: TextStyle(
                              fontFamily: Brand.headingFont,
                              fontFamilyFallback: Brand.fontFallbacks,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Brand.goldBright,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            email,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              height: 1.25,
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
      ),
    );
  }
}

class _HeaderWaveClipper extends CustomClipper<Path> {
  const _HeaderWaveClipper();

  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 14)
      ..quadraticBezierTo(
        size.width * 0.26,
        size.height + 2,
        size.width * 0.56,
        size.height - 9,
      )
      ..quadraticBezierTo(
        size.width * 0.84,
        size.height - 19,
        size.width,
        size.height - 6,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _HeaderWavePainter extends CustomPainter {
  const _HeaderWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final curve = Path()
      ..moveTo(0, size.height - 14)
      ..quadraticBezierTo(
        size.width * 0.26,
        size.height + 2,
        size.width * 0.56,
        size.height - 9,
      )
      ..quadraticBezierTo(
        size.width * 0.84,
        size.height - 19,
        size.width,
        size.height - 6,
      );
    final paint = Paint()
      ..color = Brand.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6;
    canvas.drawPath(curve, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.isRtl,
    required this.onTap,
    this.subtitle,
    this.highlighted = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool highlighted;
  final bool isRtl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: highlighted ? Brand.softGreen : Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: highlighted
                      ? Colors.white.withValues(alpha: 0.78)
                      : Brand.softGreen,
                ),
                child: Icon(icon, size: 20, color: Brand.tealDeep),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: Brand.navy,
                        height: 1.2,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: Brand.muted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                size: 20,
                color: Brand.navy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignOutTile extends StatelessWidget {
  const _SignOutTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFC81E1E);
    return Material(
      color: const Color(0xFFFDECEC),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              const Icon(Icons.logout_rounded, size: 20, color: red),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: red,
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

class _MemberCountPill extends StatelessWidget {
  const _MemberCountPill({required this.count, required this.compact});

  final int count;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF043D37),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Brand.gold.withValues(alpha: 0.85), width: 1.1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.group_rounded, size: 13, color: Brand.goldBright),
          const SizedBox(width: 4),
          Text(
            compact ? '$count' : l10n.memberCount(count),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Color(0xFFFFF8E1),
            ),
          ),
        ],
      ),
    );
  }
}
