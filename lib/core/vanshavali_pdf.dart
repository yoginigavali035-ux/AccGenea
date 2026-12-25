import 'dart:typed_data';
import 'dart:ui' show TextDirection;

import '../l10n/app_localizations.dart';
import '../models/person.dart';
import '../models/vanshavali_export_options.dart';
import '../services/vanshavali_pdf_service.dart';
import '../state/name_localization_controller.dart';
import '../state/tree_controller.dart';

export '../models/vanshavali_export_options.dart'
    show PdfColorMode, VanshavaliExportOptions, VanshavaliPdfFormat;

/// Generates a Vanshavali PDF document using [VanshavaliPdfService].
Future<Uint8List> buildVanshavaliPdf(
  TreeController tree,
  List<Person> people, {
  VanshavaliPdfFormat format = VanshavaliPdfFormat.lineByLine,
  PdfColorMode colorMode = PdfColorMode.color,
  AppLocalizations? l10n,
  TextDirection textDirection = TextDirection.ltr,
  NameLocalizationController? names,
  String languageCode = 'en',
}) => VanshavaliPdfService.generatePdf(
  tree,
  people,
  options: VanshavaliExportOptions(format: format, colorMode: colorMode),
  l10n: l10n,
  textDirection: textDirection,
  names: names,
  languageCode: languageCode,
);
