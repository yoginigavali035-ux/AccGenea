import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/api_client.dart';
import 'core/app_brand.dart';
import 'core/app_languages.dart';
import 'core/photo_cache.dart';
import 'core/theme.dart';
import 'l10n/app_localizations.dart';
import 'repositories/admin_repository.dart';
import 'repositories/auth_repository.dart';
import 'repositories/join_request_repository.dart';
import 'repositories/people_repository.dart';
import 'repositories/system_repository.dart';
import 'repositories/tree_repository.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/connection_error_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/splash_screen.dart';
import 'state/auth_controller.dart';
import 'state/locale_controller.dart';
import 'state/name_localization_controller.dart';
import 'state/tree_controller.dart';
import 'state/tree_layout_controller.dart';

class GenealogyApp extends StatefulWidget {
  const GenealogyApp({
    super.key,
    required this.api,
    this.localeController,
    this.nameController,
    this.treeLayoutController,
  });

  final ApiClient api;
  final LocaleController? localeController;
  final NameLocalizationController? nameController;
  final TreeLayoutController? treeLayoutController;

  @override
  State<GenealogyApp> createState() => _GenealogyAppState();
}

class _GenealogyAppState extends State<GenealogyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  late final _system = SystemRepository(widget.api);
  late final _admin = AdminRepository(widget.api);
  late final _people = PeopleRepository(widget.api);
  late final _tree = TreeRepository(widget.api);
  late final _joinRequests = JoinRequestRepository(widget.api);
  late final _auth = AuthController(widget.api, AuthRepository(widget.api));
  late final _photoCache = PhotoCache(widget.api);
  late final _treeController = TreeController(_tree, _people, _joinRequests);
  late final bool _ownsLocaleController = widget.localeController == null;
  late final LocaleController _localeController =
      widget.localeController ?? LocaleController();
  late final bool _ownsNameController = widget.nameController == null;
  late final NameLocalizationController _nameController =
      widget.nameController ?? NameLocalizationController();
  late final bool _ownsTreeLayoutController = widget.treeLayoutController == null;
  late final TreeLayoutController _treeLayoutController =
      widget.treeLayoutController ?? TreeLayoutController();

  String? _sessionKey;

  @override
  void initState() {
    super.initState();
    _auth.addListener(_onAuthChanged);
    _auth.restore();
    if (_ownsNameController) {
      unawaited(_nameController.restore());
    }
    if (_ownsTreeLayoutController) {
      unawaited(_treeLayoutController.restore());
    }
  }

  /// Another user, tree, or role: drop loaded data and any open detail screens.
  void _onAuthChanged() {
    final user = _auth.user;
    final key = user == null ? null : '${user.id}/${user.treeId}/${user.role}';
    if (key == _sessionKey) return;
    _sessionKey = key;
    _photoCache.clear();
    _treeController.clear();
    _navigatorKey.currentState?.popUntil((route) => route.isFirst);
  }

  @override
  void dispose() {
    _auth.dispose();
    _photoCache.dispose();
    _treeController.dispose();
    if (_ownsLocaleController) {
      _localeController.dispose();
    }
    if (_ownsNameController) {
      _nameController.dispose();
    }
    if (_ownsTreeLayoutController) {
      _treeLayoutController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider.value(value: _system),
        Provider.value(value: _admin),
        Provider.value(value: _people),
        Provider.value(value: _tree),
        Provider.value(value: _joinRequests),
        ChangeNotifierProvider.value(value: _auth),
        ChangeNotifierProvider.value(value: _photoCache),
        ChangeNotifierProvider.value(value: _treeController),
        ChangeNotifierProvider.value(value: _localeController),
        ChangeNotifierProvider.value(value: _nameController),
        ChangeNotifierProvider.value(value: _treeLayoutController),
      ],
      child: AnimatedBuilder(
        animation: _localeController,
        builder: (context, _) => MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appName,
          title: AppBrand.name,
          debugShowCheckedModeBanner: false,
          navigatorKey: _navigatorKey,
          locale: _localeController.locale,
          supportedLocales: [
            for (final language in supportedAppLanguages) language.locale,
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            FallbackMaterialLocalizationsDelegate(),
            FallbackCupertinoLocalizationsDelegate(),
            FallbackWidgetsLocalizationsDelegate(),
          ],
          theme: buildTheme(),
          home: const _Gate(),
        ),
      ),
    );
  }
}

/// Chooses the first screen from the session and membership state without
/// introducing extra artificial splash delays once initialization completes.
class _Gate extends StatelessWidget {
  const _Gate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final Widget screen = switch (auth.status) {
      AuthStatus.loading => const SplashScreen(key: ValueKey('splash')),
      AuthStatus.unreachable => const ConnectionErrorScreen(
        key: ValueKey('unreachable'),
      ),
      AuthStatus.signedOut => const AuthScreen(key: ValueKey('auth')),
      AuthStatus.signedIn when auth.user!.isAdmin => const AdminDashboardScreen(
        key: ValueKey('admin'),
      ),
      AuthStatus.signedIn when auth.user!.hasTree => const HomeScreen(
        key: ValueKey('home'),
      ),
      AuthStatus.signedIn => const OnboardingScreen(
        key: ValueKey('onboarding'),
      ),
    };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: screen,
    );
  }
}
