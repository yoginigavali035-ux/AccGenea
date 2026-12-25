import 'dart:async';

import 'package:flutter/material.dart';

import 'app.dart';
import 'core/api_client.dart';
import 'core/session_store.dart';
import 'repositories/system_repository.dart';
import 'state/locale_controller.dart';
import 'state/name_localization_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final api = ApiClient(sessionStore: const SecureSessionStore());
  final localeController = LocaleController();
  final nameController = NameLocalizationController();
  await Future.wait([
    localeController.restore(),
    nameController.restore(),
  ]);
  unawaited(SystemRepository(api).checkConnection());
  runApp(
    GenealogyApp(
      api: api,
      localeController: localeController,
      nameController: nameController,
    ),
  );
}
