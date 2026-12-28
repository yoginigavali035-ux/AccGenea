import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Available visual layouts for the AccGenea Family Tree.
enum TreeLayoutMode {
  classic('classic'),
  horizontal('horizontal'),
  radial('radial'),
  compact('compact'),
  generationCard('generation_card');

  const TreeLayoutMode(this.storageKey);

  final String storageKey;

  static TreeLayoutMode parse(String? value) => values.firstWhere(
    (mode) => mode.storageKey == value,
    orElse: () => TreeLayoutMode.classic,
  );
}

/// Keeps Admin graph and normal User tree layout preferences independent.
enum TreeLayoutScope {
  user('preferred_tree_layout_v1'),
  admin('preferred_admin_tree_layout_v1');

  const TreeLayoutScope(this.prefsKey);

  final String prefsKey;
}

/// Persists and restores the user's preferred [TreeLayoutMode] locally.
abstract class TreeLayoutStore {
  Future<String?> read(TreeLayoutScope scope);
  Future<void> write(TreeLayoutScope scope, String value);
}

class SharedPrefsTreeLayoutStore implements TreeLayoutStore {
  const SharedPrefsTreeLayoutStore();

  @override
  Future<String?> read(TreeLayoutScope scope) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(scope.prefsKey);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(TreeLayoutScope scope, String value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(scope.prefsKey, value);
    } catch (_) {
      // Ignore persistence failures on restricted platforms.
    }
  }
}

class TreeLayoutController extends ChangeNotifier {
  TreeLayoutController({TreeLayoutStore? store})
    : _store = store ?? const SharedPrefsTreeLayoutStore();

  final TreeLayoutStore _store;
  final Map<TreeLayoutScope, TreeLayoutMode> _modes = {
    TreeLayoutScope.user: TreeLayoutMode.classic,
    TreeLayoutScope.admin: TreeLayoutMode.classic,
  };

  TreeLayoutMode get mode => modeFor(TreeLayoutScope.user);

  TreeLayoutMode modeFor(TreeLayoutScope scope) =>
      _modes[scope] ?? TreeLayoutMode.classic;

  Future<void> restore() async {
    final results = await Future.wait([
      _store.read(TreeLayoutScope.user),
      _store.read(TreeLayoutScope.admin),
    ]);
    final nextUser = TreeLayoutMode.parse(results[0]);
    final nextAdmin = TreeLayoutMode.parse(results[1]);
    if (_modes[TreeLayoutScope.user] != nextUser ||
        _modes[TreeLayoutScope.admin] != nextAdmin) {
      _modes[TreeLayoutScope.user] = nextUser;
      _modes[TreeLayoutScope.admin] = nextAdmin;
      notifyListeners();
    }
  }

  Future<void> setMode(
    TreeLayoutMode mode, {
    TreeLayoutScope scope = TreeLayoutScope.user,
  }) async {
    if (_modes[scope] != mode) {
      _modes[scope] = mode;
      notifyListeners();
    }
    await _store.write(scope, mode.storageKey);
  }
}
