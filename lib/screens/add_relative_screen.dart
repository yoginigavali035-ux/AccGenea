import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../widgets/add_relative_sheet.dart';

/// Full-screen wrapper around [AddRelativeFormContent] for callers that push a
/// route directly.
class AddRelativeScreen extends StatelessWidget {
  const AddRelativeScreen({
    super.key,
    required this.targetPersonId,
    this.relation = RelativeRelation.father,
  });

  final String targetPersonId;
  final RelativeRelation relation;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(AppLocalizations.of(context).addRelative)),
    body: AddRelativeFormContent(
      targetPersonId: targetPersonId,
      initialRelation: relation,
    ),
  );
}
