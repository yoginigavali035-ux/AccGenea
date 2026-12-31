// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Santali (`sat`).
class AppLocalizationsSat extends AppLocalizations {
  AppLocalizationsSat([String locale = 'sat']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ᱨᱩᱴᱥ ᱟᱨ ᱵᱨᱟᱱᱪᱮᱥ';

  @override
  String get familyTree => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱫᱟᱨᱮ';

  @override
  String get vanshavali => 'ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ';

  @override
  String get treeTab => 'ᱫᱟᱨᱮ';

  @override
  String get listTab => 'ᱛᱟᱞᱤᱠᱟ';

  @override
  String get cancel => 'ᱵᱟᱹᱛᱤᱞ';

  @override
  String get close => 'ᱵᱚᱱᱫᱚᱭ ᱢᱮ';

  @override
  String get save => 'ᱥᱟᱧᱪᱟᱣ';

  @override
  String get saveChanges => 'ᱵᱚᱫᱚᱞ ᱥᱟᱧᱪᱟᱣ';

  @override
  String get saveDetails => 'ᱵᱤᱵᱽᱨᱚᱱ ᱥᱟᱧᱪᱟᱣ';

  @override
  String get saving => 'ᱥᱟᱧᱪᱟᱣ ᱠᱟᱱᱟ...';

  @override
  String get delete => 'ᱢᱮᱴᱟᱣ';

  @override
  String get edit => 'ᱥᱟᱯᱲᱟᱣ';

  @override
  String get retry => 'ᱟᱨᱦᱚᱸ ᱠᱩᱨᱩᱢᱩᱴᱩ';

  @override
  String get tryAgain => 'ᱟᱨᱦᱚᱸ ᱠᱩᱨᱩᱢᱩᱴᱩᱭ ᱢᱮ';

  @override
  String get refresh => 'ᱱᱟᱣᱟ ᱠᱟᱹᱢᱤ';

  @override
  String get back => 'ᱛᱟᱭᱚᱢ';

  @override
  String get search => 'ᱥᱮᱸᱫᱽᱨᱟ';

  @override
  String get continueLabel => 'ᱞᱟᱦᱟ ᱪᱟᱞᱟᱜ ᱢᱮ';

  @override
  String get unknown => 'ᱵᱟᱝ ᱵᱟᱰᱟᱭ';

  @override
  String get none => 'ᱚᱠᱟ ᱦᱚᱸ ᱵᱟᱝ';

  @override
  String get noneRecorded => 'ᱪᱮᱫ ᱦᱚᱸ ᱵᱟᱝ ᱚᱞ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get notSelected => 'ᱵᱟᱝ ᱵᱟᱪᱷᱟᱣ';

  @override
  String get youBadge => 'ᱟᱢ';

  @override
  String get unlinked => 'ᱵᱟᱝ ᱡᱚᱲᱟᱣ';

  @override
  String get unlinkedMembers => 'ᱵᱟᱝ ᱡᱚᱲᱟᱣ ᱥᱚᱦᱮᱫ ᱠᱚ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱥᱚᱦᱮᱫ ᱠᱚ',
      one: '1 ᱥᱚᱦᱮᱫ',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ᱠᱷᱚᱱ $shown ᱥᱚᱦᱮᱫ';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱥᱚᱦᱮᱫ ᱩᱫᱩᱜ',
      one: '1 ᱥᱚᱦᱮᱫ ᱩᱫᱩᱜ',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'ᱯᱤᱲᱦᱤ $n';
  }

  @override
  String genShort(int n) {
    return 'ᱯᱤᱲᱦᱤ $n';
  }

  @override
  String allCount(int count) {
    return 'ᱡᱚᱛᱚ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'ᱯᱤᱲᱦᱤ $n ($count)';
  }

  @override
  String get generationOldest => 'ᱯᱤᱲᱦᱤ 1 — ᱡᱚᱛᱚ ᱠᱷᱚᱱ ᱢᱟᱨᱮ ᱦᱟᱯᱲᱟᱢ ᱠᱚ';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ᱜᱤᱫᱽᱨᱟᱹ ᱠᱚ',
      one: '1 ᱜᱤᱫᱽᱨᱟᱹ',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names ᱨᱤᱱ ᱜᱤᱫᱽᱨᱟᱹ ᱠᱚ';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents ᱨᱤᱱ $count ᱜᱤᱫᱽᱨᱟᱹ ᱠᱚ',
      one: '$parents ᱨᱤᱱᱤᱡ 1 ᱜᱤᱫᱽᱨᱟᱹ',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'ᱟᱭᱳ-ᱵᱟᱵᱟ ᱵᱟᱝ ᱚᱞ ᱟᱠᱟᱱᱟ';

  @override
  String parentsLabel(String names) {
    return 'ᱟᱭᱳ-ᱵᱟᱵᱟ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'ᱡᱩᱨᱤ: $names';
  }

  @override
  String get marriedTo => 'ᱵᱟᱯᱞᱟ ᱟᱠᱟᱱ';

  @override
  String get accountAndOptions => 'ᱮᱠᱟᱩᱱᱴ ᱟᱨ ᱵᱟᱪᱷᱟᱣ';

  @override
  String get myProfile => 'ᱤᱧᱟᱜ ᱯᱨᱚᱯᱷᱟᱭᱤᱞ';

  @override
  String get editFamilyDetails => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱵᱤᱵᱽᱨᱚᱱ ᱥᱟᱯᱲᱟᱣ';

  @override
  String get language => 'ᱯᱟᱹᱨᱥᱤ';

  @override
  String get signOut => 'ᱥᱟᱭᱤᱱ ᱟᱩᱴ';

  @override
  String get signOutConfirmTitle => 'ᱥᱟᱭᱤᱱ ᱟᱩᱴ?';

  @override
  String get signOutConfirmBody =>
      'ᱪᱮᱫ ᱟᱢ ᱥᱟᱹᱨᱤ ᱜᱮ ᱟᱢᱟᱜ ᱮᱠᱟᱩᱱᱴ ᱠᱷᱚᱱ ᱥᱟᱭᱤᱱ ᱟᱩᱴ ᱥᱟᱱᱟᱭᱮᱫ ᱢᱮᱭᱟ?';

  @override
  String get chooseLanguage => 'ᱯᱟᱹᱨᱥᱤ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String get selectPreferredLanguage => 'ᱟᱢᱟᱜ ᱠᱩᱥᱤᱭᱟᱜ ᱯᱟᱹᱨᱥᱤ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get searchLanguageHint => 'ᱯᱟᱹᱨᱥᱤ ᱥᱮᱸᱫᱽᱨᱟ';

  @override
  String get noMatchingLanguages => 'ᱡᱩᱲᱟᱹᱣ ᱯᱟᱹᱨᱥᱤ ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ᱾';

  @override
  String get applyLanguage => 'ᱯᱟᱹᱨᱥᱤ ᱞᱟᱜᱩᱭ ᱢᱮ';

  @override
  String languageApplied(String language) {
    return 'ᱯᱟᱹᱨᱥᱤ $language ᱛᱮ ᱵᱚᱫᱚᱞ ᱮᱱᱟ᱾';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ᱥᱟᱹᱜᱩᱱ ᱫᱟᱨᱟᱢ';

  @override
  String get createAccountTitle => 'ᱮᱠᱟᱩᱱᱴ ᱛᱮᱭᱟᱨ';

  @override
  String get signInSubtitle =>
      'ᱟᱢᱟᱜ ᱱᱤᱡᱮᱨᱟᱜ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱫᱟᱨᱮ ᱧᱮᱞ ᱞᱟᱹᱜᱤᱫ ᱥᱟᱭᱤᱱ ᱤᱱ ᱢᱮ᱾';

  @override
  String get registerSubtitle => 'ᱛᱤᱱᱟᱹᱜ ᱴᱤᱯᱤᱡ ᱨᱮ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱫᱟᱨᱮ ᱮᱦᱚᱵ ᱢᱮ᱾';

  @override
  String get emailLabel => 'ᱤᱢᱮᱞ';

  @override
  String get passwordLabel => 'ᱯᱟᱥᱣᱟᱨᱰ';

  @override
  String get confirmPasswordLabel => 'ᱯᱟᱥᱣᱟᱨᱰ ᱱᱤᱥᱪᱤᱛ ᱢᱮ';

  @override
  String get showPassword => 'ᱯᱟᱥᱣᱟᱨᱰ ᱩᱫᱩᱜ';

  @override
  String get hidePassword => 'ᱯᱟᱥᱣᱟᱨᱰ ᱩᱠᱩ';

  @override
  String get showConfirmPassword => 'ᱱᱤᱥᱪᱤᱛ ᱯᱟᱥᱣᱟᱨᱰ ᱩᱫᱩᱜ';

  @override
  String get hideConfirmPassword => 'ᱱᱤᱥᱪᱤᱛ ᱯᱟᱥᱣᱟᱨᱰ ᱩᱠᱩ';

  @override
  String get signInButton => 'ᱥᱟᱭᱤᱱ ᱤᱱ';

  @override
  String get createAccountButton => 'ᱮᱠᱟᱩᱱᱴ ᱛᱮᱭᱟᱨ';

  @override
  String get dontHaveAccount => 'ᱮᱠᱟᱩᱱᱴ ᱵᱟᱹᱱᱩᱜᱼᱟ? ';

  @override
  String get createOneAction => 'ᱱᱟᱣᱟ ᱛᱮᱭᱟᱨ';

  @override
  String get alreadyHaveAccount => 'ᱢᱟᱲᱟᱝ ᱠᱷᱚᱱ ᱮᱠᱟᱩᱱᱴ ᱢᱮᱱᱟᱜᱼᱟ? ';

  @override
  String get invalidEmailError => 'ᱴᱷᱤᱠ ᱤᱢᱮᱞ ᱴᱷᱟᱶ ᱚᱞ ᱢᱮ᱾';

  @override
  String get passwordRequiredError => 'ᱯᱟᱥᱣᱟᱨᱰ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String get passwordLengthError =>
      'ᱯᱟᱥᱣᱟᱨᱰ ᱠᱚᱢ ᱠᱷᱚᱱ ᱠᱚᱢ 6 ᱪᱤᱠᱤ ᱛᱟᱦᱮᱸᱱ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String get passwordsMismatchError => 'ᱯᱟᱥᱣᱟᱨᱰ ᱵᱟᱝ ᱢᱤᱞᱟᱹᱣ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get sessionExpired => 'ᱟᱢᱟᱜ ᱥᱮᱥᱚᱱ ᱪᱟᱵᱟ ᱮᱱᱟ᱾ ᱟᱨᱦᱚᱸ ᱥᱟᱭᱤᱱ ᱤᱱ ᱢᱮ᱾';

  @override
  String get serverNotReady => 'ᱥᱟᱨᱵᱷᱟᱨ ᱱᱤᱛ ᱦᱚᱸ ᱵᱟᱝ ᱛᱮᱭᱟᱨ ᱟᱠᱟᱱᱟ᱾';

  @override
  String get familyTreeLogoLabel => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱫᱟᱨᱮ ᱪᱤᱱᱦᱟᱹ';

  @override
  String get familyIllustrationLabel => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱫᱟᱨᱮ ᱪᱤᱛᱟᱹᱨ';

  @override
  String get joinRequestsTooltip => 'ᱥᱮᱞᱮᱫ ᱱᱮᱦᱚᱨ ᱠᱚ';

  @override
  String get addRelative => 'ᱯᱮᱲᱟ ᱥᱮᱞᱮᱫ ᱢᱮ';

  @override
  String get noFamilyMembersYet => 'ᱱᱤᱛ ᱦᱟᱹᱵᱤᱡ ᱥᱚᱦᱮᱫ ᱵᱟᱹᱱᱩᱜ ᱠᱚᱣᱟ';

  @override
  String get vanshavaliSubtitle => 'ᱯᱤᱲᱦᱤ ᱞᱮᱠᱟᱛᱮ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱱᱟᱜᱟᱢ';

  @override
  String get familyDetailsTitle => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱵᱤᱵᱽᱨᱚᱱ';

  @override
  String get familyField => 'ᱜᱷᱟᱨᱚᱸᱡᱽ';

  @override
  String get familyVanshavali => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ';

  @override
  String get kulSurname => 'ᱯᱟᱹᱨᱤᱥ / ᱜᱚᱥᱴᱷᱤ';

  @override
  String get gotra => 'ᱜᱳᱛᱨᱚ';

  @override
  String get nativeVillage => 'ᱢᱩᱲ ᱟᱹᱛᱩ';

  @override
  String get printSavePdf => 'ᱯᱨᱤᱱᱴ / PDF ᱥᱟᱧᱪᱟᱣ';

  @override
  String get preparingPdf => 'ᱛᱮᱭᱟᱨᱚᱜ ᱠᱟᱱᱟ…';

  @override
  String get editDetails => 'ᱵᱤᱵᱽᱨᱚᱱ ᱥᱟᱯᱲᱟᱣ';

  @override
  String get printFailed => 'ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱯᱨᱤᱱᱴ ᱵᱟᱝ ᱦᱩᱭ ᱞᱮᱱᱟ᱾';

  @override
  String get familyMembersTitle => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱥᱚᱦᱮᱫ ᱠᱚ';

  @override
  String get familyMembersSubtitle => 'ᱟᱢᱟᱜ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱨᱤᱱ ᱡᱚᱛᱚ ᱥᱚᱦᱮᱫ';

  @override
  String get searchMembersHint => 'ᱧᱩᱛᱩᱢ, ᱥᱟᱹᱜᱟᱹᱭ ᱟᱨᱵᱟᱝ ᱴᱷᱟᱶ ᱛᱮ ᱥᱮᱸᱫᱽᱨᱟ';

  @override
  String get clearSearch => 'ᱥᱮᱸᱫᱽᱨᱟ ᱥᱟᱯᱷᱟ';

  @override
  String get filterMembers => 'ᱥᱚᱦᱮᱫ ᱪᱷᱟᱹᱱᱤ';

  @override
  String get showAll => 'ᱡᱚᱛᱚ ᱩᱫᱩᱜ';

  @override
  String get noMatchingMembers => 'ᱡᱩᱲᱟᱹᱣ ᱥᱚᱦᱮᱫ ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ᱾';

  @override
  String get allMembers => 'ᱡᱚᱛᱚ ᱥᱚᱦᱮᱫ';

  @override
  String get generationHeading => 'ᱯᱤᱲᱦᱤ';

  @override
  String get genderHeading => 'ᱡᱟᱱᱟᱝ';

  @override
  String get relationshipHeading => 'ᱥᱟᱹᱜᱟᱹᱭ';

  @override
  String get personNoLongerInTree => 'ᱱᱩᱭ ᱦᱚᱲ ᱱᱤᱛ ᱟᱢᱟᱜ ᱫᱟᱨᱮ ᱨᱮ ᱵᱟᱹᱱᱩᱜ ᱮᱭᱟ᱾';

  @override
  String get deletePersonTitle => 'ᱦᱚᱲ ᱢᱮᱴᱟᱣ?';

  @override
  String deletePersonBody(String name) {
    return '$name ᱢᱮᱴᱟᱣ ᱟᱨ ᱡᱚᱛᱚ ᱡᱚᱲᱟᱣ ᱚᱪᱚᱜ ᱢᱮ?';
  }

  @override
  String personDeleted(String name) {
    return '$name ᱢᱮᱴᱟᱣ ᱮᱱᱟ᱾';
  }

  @override
  String get editProfileDetails => 'ᱯᱨᱚᱯᱷᱟᱭᱤᱞ ᱥᱟᱯᱲᱟᱣ';

  @override
  String get quickAddRelative => 'ᱞᱚᱜᱚᱱ ᱯᱮᱲᱟ ᱥᱮᱞᱮᱫ';

  @override
  String quickAddRelation(String relation) {
    return '$relation ᱥᱮᱞᱮᱫ';
  }

  @override
  String get profileInformation => 'ᱯᱨᱚᱯᱷᱟᱭᱤᱞ ᱠᱷᱚᱵᱚᱨ';

  @override
  String get parents => 'ᱟᱭᱳ-ᱵᱟᱵᱟ';

  @override
  String get spouses => 'ᱡᱩᱨᱤ';

  @override
  String get children => 'ᱜᱤᱫᱽᱨᱟᱹ ᱠᱚ';

  @override
  String get siblings => 'ᱵᱚᱭᱦᱟ-ᱢᱤᱥᱤ';

  @override
  String get readOnlyRecordNote =>
      'ᱱᱚᱣᱟ ᱚᱞ ᱥᱮᱞᱮᱫ ᱟᱠᱟᱫ ᱥᱚᱦᱮᱫ ᱜᱮ ᱥᱟᱯᱲᱟᱣ ᱫᱟᱲᱮᱭᱟᱜᱼᱟ᱾';

  @override
  String get born => 'ᱡᱟᱱᱟᱢ';

  @override
  String get dateOfBirth => 'ᱡᱟᱱᱟᱢ ᱢᱟᱹᱦᱤᱛ';

  @override
  String get birthplace => 'ᱡᱟᱱᱟᱢ ᱴᱷᱟᱶ';

  @override
  String get marriageDate => 'ᱵᱟᱯᱞᱟ ᱢᱟᱹᱦᱤᱛ';

  @override
  String get married => 'ᱵᱟᱯᱞᱟ';

  @override
  String get deathDate => 'ᱜᱩᱨ ᱢᱟᱹᱦᱤᱛ';

  @override
  String get died => 'ᱜᱩᱨ';

  @override
  String get currentPlace => 'ᱱᱤᱛᱚᱜ ᱴᱷᱟᱶ';

  @override
  String get livesIn => 'ᱛᱟᱦᱮᱸᱱ ᱴᱷᱟᱶ';

  @override
  String get maidenName => 'ᱟᱯᱟᱛ ᱚᱲᱟᱜ ᱧᱩᱛᱩᱢ';

  @override
  String get parentsVillage => 'ᱟᱭᱳ-ᱵᱟᱵᱟ ᱟᱹᱛᱩ';

  @override
  String get spouseCountLabel => 'ᱡᱩᱨᱤ';

  @override
  String get notes => 'ᱴᱤᱯᱯᱟᱹᱱᱤ';

  @override
  String get son => 'ᱠᱚᱲᱟ ᱜᱤᱫᱽᱨᱟᱹ';

  @override
  String get daughter => 'ᱠᱩᱲᱤ ᱜᱤᱫᱽᱨᱟᱹ';

  @override
  String get child => 'ᱜᱤᱫᱽᱨᱟᱹ';

  @override
  String get brother => 'ᱵᱚᱭᱦᱟ';

  @override
  String get sister => 'ᱢᱤᱥᱤ';

  @override
  String get sibling => 'ᱵᱚᱭᱦᱟ/ᱢᱤᱥᱤ';

  @override
  String get spouse => 'ᱡᱩᱨᱤ';

  @override
  String get father => 'ᱵᱟᱵᱟ';

  @override
  String get mother => 'ᱟᱭᱳ';

  @override
  String get relativeDefault => 'ᱯᱮᱲᱟ';

  @override
  String get genderUnspecified => 'ᱵᱟᱝ ᱴᱷᱟᱹᱣᱠᱟᱹ';

  @override
  String get genderFemale => 'ᱠᱩᱲᱤ';

  @override
  String get genderMale => 'ᱠᱚᱲᱟ';

  @override
  String get genderOther => 'ᱮᱴᱟᱜ';

  @override
  String get parentBiological => 'ᱡᱟᱱᱟᱢ';

  @override
  String get parentAdoptive => 'ᱟᱹᱥᱩᱞ';

  @override
  String get parentStep => 'ᱥᱚᱛᱮᱞᱟ';

  @override
  String get addRelativeSubtitle => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱫᱟᱨᱮ ᱨᱮ ᱥᱚᱦᱮᱫ ᱥᱮᱞᱮᱫ';

  @override
  String get relativeOf => 'ᱚᱠᱚᱭᱤᱡ ᱯᱮᱲᱟ';

  @override
  String get choosePersonError => 'ᱢᱤᱫ ᱦᱚᱲ ᱵᱟᱪᱷᱟᱣ ᱢᱮ᱾';

  @override
  String get selectRelationship => 'ᱥᱟᱹᱜᱟᱹᱭ ᱵᱟᱪᱷᱟᱣ ᱢᱮ';

  @override
  String missingParentWarning(String name) {
    return '$name ᱨᱤᱱ ᱟᱭᱳ-ᱵᱟᱵᱟ ᱵᱟᱝ ᱚᱞ ᱟᱠᱟᱱᱟ᱾ ᱢᱟᱲᱟᱝ ᱵᱟᱵᱟ ᱥᱮ ᱟᱭᱳ ᱥᱮᱞᱮᱫ ᱢᱮ᱾';
  }

  @override
  String get thisPerson => 'ᱱᱩᱭ ᱦᱚᱲ';

  @override
  String get parentLinkType => 'ᱟᱭᱳ-ᱵᱟᱵᱟ ᱥᱟᱹᱜᱟᱹᱭ ᱞᱮᱠᱟᱱ';

  @override
  String get profileDetails => 'ᱯᱨᱚᱯᱷᱟᱭᱤᱞ ᱵᱤᱵᱽᱨᱚᱱ';

  @override
  String get linkExistingMember => 'ᱫᱟᱨᱮ ᱨᱮ ᱢᱮᱱᱟᱜ ᱥᱚᱦᱮᱫ ᱡᱚᱲᱟᱣ';

  @override
  String get personLabel => 'ᱦᱚᱲ';

  @override
  String get additionalVanshavaliDetails => 'ᱵᱟᱹᱲᱛᱤ ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱵᱤᱵᱽᱨᱚᱱ';

  @override
  String get relativeSaved => 'ᱯᱮᱲᱟ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ᱾';

  @override
  String get possibleDuplicate => 'ᱵᱟᱨ ᱫᱷᱟᱣ ᱧᱩᱛᱩᱢ';

  @override
  String get duplicateExistsMsg => 'ᱱᱚᱣᱟ ᱧᱩᱛᱩᱢ ᱨᱤᱱ ᱦᱚᱲ ᱢᱟᱲᱟᱝ ᱠᱷᱚᱱ ᱢᱮᱱᱟᱜ ᱮᱭᱟ᱾';

  @override
  String get useAction => 'ᱵᱮᱵᱷᱟᱨ';

  @override
  String get createNewAnyway => 'ᱮᱱᱛᱮ ᱨᱮᱦᱚᱸ ᱱᱟᱣᱟ ᱛᱮᱭᱟᱨ';

  @override
  String get fullNameRequired => 'ᱯᱩᱨᱟᱹ ᱧᱩᱛᱩᱢ *';

  @override
  String get nameRequiredError => 'ᱧᱩᱛᱩᱢ ᱞᱟᱹᱠᱛᱤᱭᱟ᱾';

  @override
  String clearField(String label) {
    return '$label ᱥᱟᱯᱷᱟ';
  }

  @override
  String editPersonTitle(String name) {
    return '$name ᱥᱟᱯᱲᱟᱣ';
  }

  @override
  String get changesSaved => 'ᱵᱚᱫᱚᱞ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ᱾';

  @override
  String get familyDetailsSaved => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱵᱤᱵᱽᱨᱚᱱ ᱥᱟᱧᱪᱟᱣ ᱮᱱᱟ᱾';

  @override
  String get vanshavaliTitleField => 'ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱧᱩᱛᱩᱢ';

  @override
  String get district => 'ᱡᱤᱞᱟᱹ';

  @override
  String get taluka => 'ᱛᱟᱞᱩᱠᱟ';

  @override
  String get nativeVillageHelper => 'ᱛᱟᱞᱤᱠᱟ ᱠᱷᱚᱱ ᱵᱟᱪᱷᱟᱣ ᱥᱮ ᱟᱹᱛᱩ ᱚᱞ ᱢᱮ';

  @override
  String get joinRequestsTitle => 'ᱥᱮᱞᱮᱫ ᱱᱮᱦᱚᱨ ᱠᱚ';

  @override
  String get noPendingRequests => 'ᱚᱠᱟ ᱱᱮᱦᱚᱨ ᱦᱚᱸ ᱵᱟᱹᱱᱩᱜᱼᱟ᱾';

  @override
  String wantsToJoinTree(String name) {
    return '$name ᱞᱮᱠᱟᱛᱮ ᱫᱟᱨᱮ ᱨᱮ ᱥᱮᱞᱮᱫ ᱥᱟᱱᱟᱭᱮᱫᱟ';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ᱚᱞ ᱫᱟᱵᱤ ᱥᱟᱱᱟᱭᱮᱫᱟ';
  }

  @override
  String sentOnDate(String date) {
    return '$date ᱨᱮ ᱵᱷᱮᱡᱟ';
  }

  @override
  String get reject => 'ᱵᱟᱹᱛᱤᱞ';

  @override
  String get approve => 'ᱢᱟᱱᱟᱣ';

  @override
  String get requestRejected => 'ᱱᱮᱦᱚᱨ ᱵᱟᱹᱛᱤᱞ ᱮᱱᱟ᱾';

  @override
  String get requestApproved => 'ᱱᱮᱦᱚᱨ ᱢᱟᱱᱟᱣ ᱮᱱᱟ᱾';

  @override
  String get waitingForApproval => 'ᱢᱟᱱᱟᱣ ᱛᱟᱺᱜᱤ ᱨᱮ';

  @override
  String get vanshavaliSetup => 'ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱥᱟᱡᱟᱣ';

  @override
  String get pendingApprovalMessage =>
      'ᱟᱢᱟᱜ ᱱᱮᱦᱚᱨ ᱵᱷᱮᱡᱟ ᱟᱠᱟᱱᱟ᱾ ᱢᱟᱱᱟᱣ ᱵᱟᱝ ᱧᱟᱢ ᱫᱷᱟᱹᱵᱤᱡ ᱧᱩᱛᱩᱢ ᱵᱟᱝ ᱧᱮᱞᱚᱜᱼᱟ᱾';

  @override
  String get checkApprovalStatus => 'ᱢᱟᱱᱟᱣ ᱦᱟᱞᱚᱛ ᱧᱮᱞ ᱢᱮ';

  @override
  String get aboutYou => 'ᱟᱢ ᱵᱟᱵᱚᱛ';

  @override
  String get identifyFamilyChain => 'ᱟᱢᱟᱜ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱥᱤᱠᱲᱤ ᱪᱤᱱᱦᱟᱹᱣ';

  @override
  String get identifyFamilyChainHint =>
      'ᱵᱟᱵᱟ ᱧᱩᱛᱩᱢ ᱥᱮ ᱡᱟᱱᱟᱢ ᱢᱟᱹᱦᱤᱛ ᱛᱮ ᱥᱮᱸᱫᱽᱨᱟ ᱜᱟᱱᱚᱜᱼᱟ᱾';

  @override
  String get fathersName => 'ᱵᱟᱵᱟ ᱧᱩᱛᱩᱢ';

  @override
  String get familyOrigin => 'ᱜᱷᱟᱨᱚᱸᱡᱽ ᱢᱩᱲ';

  @override
  String get isThisYou => 'ᱱᱩᱭ ᱫᱚ ᱟᱢ ᱠᱟᱱᱟᱢ?';

  @override
  String get matchingRecordsFound => 'ᱢᱤᱞᱟᱹᱣ ᱚᱞ ᱧᱟᱢ ᱮᱱᱟ᱾ ᱱᱤᱥᱪᱤᱛ ᱢᱮ᱾';

  @override
  String fatherValue(String name) {
    return 'ᱵᱟᱵᱟ: $name';
  }

  @override
  String kulValue(String kul) {
    return 'ᱯᱟᱹᱨᱤᱥ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ᱜᱳᱛᱨᱚ: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ᱟᱹᱛᱩ: $village';
  }

  @override
  String get yesThisIsMe => 'ᱦᱮᱸ, ᱱᱩᱭ ᱫᱚ ᱤᱧ ᱜᱮ';

  @override
  String get searchByVillage => 'ᱟᱹᱛᱩ ᱛᱮ ᱥᱮᱸᱫᱽᱨᱟ';

  @override
  String get searchVanshavaliByVillage => 'ᱟᱹᱛᱩ ᱞᱮᱠᱟᱛᱮ ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱥᱮᱸᱫᱽᱨᱟ';

  @override
  String get matchingFamilies => 'ᱢᱤᱞᱟᱹᱣ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱠᱚ';

  @override
  String get noMatchingVanshavali => 'ᱱᱚᱣᱟ ᱟᱹᱛᱩ ᱨᱮ ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱵᱟᱝ ᱧᱟᱢ ᱞᱮᱱᱟ᱾';

  @override
  String get nearbyFamilies => 'ᱥᱩᱨ ᱟᱹᱛᱩ ᱨᱤᱱ ᱜᱷᱟᱨᱚᱸᱡᱽ ᱠᱚ:';

  @override
  String familyNamedKul(String kul) {
    return '$kul ᱜᱷᱟᱨᱚᱸᱡᱽ';
  }

  @override
  String generationsCount(int count) {
    return 'ᱯᱤᱲᱦᱤ: $count';
  }

  @override
  String get requestToJoin => 'ᱥᱮᱞᱮᱫ ᱞᱟᱹᱜᱤᱫ ᱱᱮᱦᱚᱨ';

  @override
  String get startNewVanshavali => 'ᱱᱟᱣᱟ ᱵᱚᱝᱥᱚ ᱛᱟᱞᱤᱠᱟ ᱮᱦᱚᱵ';

  @override
  String get originalNameLabel => 'मूल नाम';

  @override
  String localizedSpellingLabel(String language) {
    return '$language में वर्तनी';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language में वर्तनी संपादित करें';
  }

  @override
  String get localizedSpellingHelper =>
      'स्वतः लिप्यंतरित। यदि आपका परिवार अलग वर्तनी पसंद करता है तो बदलें।';

  @override
  String get resetToAuto => 'स्वतः पर रीसेट करें';

  @override
  String get spellingSaved => 'क्षेत्रीय वर्तनी सहेजी गई।';

  @override
  String get choosePdfFormat => 'वंशावली PDF प्रारूप चुनें';

  @override
  String get pdfCardLayout => 'कार्ड लेआउट';

  @override
  String get pdfCardLayoutDesc => 'पारिवारिक विवरण के साथ पीढ़ी कार्ड';

  @override
  String get pdfLineByLine => 'पंक्ति-दर-पंक्ति';

  @override
  String get pdfLineByLineDesc => 'पारंपरिक कालानुक्रमिक पीढ़ी सूची';

  @override
  String get pdfLetterhead => 'लेटरहेड';

  @override
  String get pdfLetterheadDesc => 'औपचारिक पारिवारिक विरासत शीर्षलेख';

  @override
  String get pdfTreeDiagram => 'वृक्ष आरेख';

  @override
  String get pdfTreeDiagramDesc => 'दृश्य पूर्वज पदानुक्रम आरेख';

  @override
  String get previewPrintSavePdf => 'पूर्वावलोकन / प्रिंट / सहेजें';

  @override
  String get sharePdf => 'PDF साझा करें';

  @override
  String get printSaveVanshavaliTitle => 'प्रिंट / सहेजें वंशावली';

  @override
  String get choosePrintFormat => 'प्रिंट प्रारूप चुनें';

  @override
  String get choosePrintFormatSubtitle =>
      'चुनें कि आप अपनी वंशावली कैसे बनाना चाहते हैं।';

  @override
  String get printOptionsTitle => 'प्रिंट विकल्प';

  @override
  String get colorModeColor => 'रंगीन';

  @override
  String get colorModeBlackAndWhite => 'ब्लैक एंड व्हाइट';

  @override
  String get colorModeGrayscale => 'ग्रेस्केल';

  @override
  String get pdfCardPortraitTitle => 'कार्ड लेआउट (पोर्ट्रेट)';

  @override
  String get previewButton => 'पूर्वावलोकन';

  @override
  String get generatePdfButton => 'PDF बनाएं';

  @override
  String get savePdfAction => 'PDF सहेजें';

  @override
  String get printAction => 'प्रिंट';

  @override
  String get shareAction => 'साझा करें';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path पर सहेजी गई';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'पृष्ठ $page / $total';
  }

  @override
  String get serialNoShort => 'क्र.';

  @override
  String get tableRelationCol => 'संबंध';

  @override
  String get occupationLabel => 'व्यवसाय';

  @override
  String get uploadPhoto => 'Upload Photo';

  @override
  String get chooseFromGalleryOrCamera => 'Choose from Gallery or Camera';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get removePhoto => 'Remove Photo';

  @override
  String get removePhotoTitle => 'Remove photo?';

  @override
  String get removePhotoBody =>
      'This will remove the uploaded photograph and show initials instead.';

  @override
  String get photoUpdated => 'Photo updated.';

  @override
  String get photoRemoved => 'Photo removed.';

  @override
  String get photoUploadFailed =>
      'Photo upload failed. Member details were saved—you can retry uploading the photo.';

  @override
  String get retryPhotoUpload => 'Retry Photo Upload';

  @override
  String get cropPhoto => 'Crop Photo';

  @override
  String get saveMember => 'Save Member';

  @override
  String get personalDetails => 'Personal Details';

  @override
  String get relationshipDetails => 'Relationship Details';

  @override
  String get photoPickFailed => 'Could not load the selected image.';

  @override
  String get registerOtpSubtitle =>
      'Verify your email with a 6-digit OTP and set your password.';

  @override
  String get fullNameExampleHint => 'e.g. Rohan Rathod';

  @override
  String get emailExampleHint => 'you@example.com';

  @override
  String get passwordMinCharsLabel => 'Password (min 6 chars) *';

  @override
  String get confirmPasswordRequiredLabel => 'Confirm password *';

  @override
  String get originLocationLabel => 'Origin Location';

  @override
  String get outsideIndiaCheckbox => 'Outside India (enter manually)';

  @override
  String get stateLabel => 'State';

  @override
  String get regionDivisionLabel => 'Region (Division)';

  @override
  String get villageLabel => 'Village';

  @override
  String get selectParentFirst => 'Select parent first';

  @override
  String get searchStateHint => 'Search state...';

  @override
  String get searchRegionHint => 'Search region...';

  @override
  String get searchDistrictHint => 'Search district...';

  @override
  String get searchTalukaHint => 'Search taluka...';

  @override
  String get searchVillageHint => 'Search village...';

  @override
  String get countryStateLabel => 'Country / State';

  @override
  String get countryStateHint => 'e.g. UK / California';

  @override
  String get regionCountyLabel => 'Region / County';

  @override
  String get regionCountyHint => 'Region';

  @override
  String get districtCityLabel => 'District / City';

  @override
  String get districtCityHint => 'City or District';

  @override
  String get talukaBoroughLabel => 'Taluka / Borough';

  @override
  String get talukaBoroughHint => 'Taluka / Area';

  @override
  String get townVillageLabel => 'Town / Village';

  @override
  String get townVillageHint => 'Town or Village';

  @override
  String get similarNamesLabel => 'Similar names';

  @override
  String get noResultsFound => 'No results found.';

  @override
  String get searchingLocations => 'Searching...';

  @override
  String get sendVerificationOtp => 'Send Verification OTP';

  @override
  String get sendingOtp => 'Sending OTP...';

  @override
  String otpSentNotice(String email) {
    return 'Enter the 6-digit OTP sent to $email. Expires in 5 minutes.';
  }

  @override
  String get sixDigitOtpLabel => '6-Digit OTP';

  @override
  String get verifyOtpAndCreateAccount => 'Verify OTP & Create Account';

  @override
  String get verifyingOtp => 'Verifying...';

  @override
  String get editDetailsOrEmail => 'Edit details / email';

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String resendOtpInSeconds(int seconds) {
    return 'Resend OTP in ${seconds}s';
  }

  @override
  String get fullNameRequiredError => 'Full name is required.';

  @override
  String get invalidOtpError => 'Enter the 6-digit OTP.';

  @override
  String useLocationValue(String value) {
    return 'Use \"$value\"';
  }

  @override
  String get contactNumber => 'Contact Number';

  @override
  String get currentAddress => 'Current Address';

  @override
  String get notProvided => 'Not provided';

  @override
  String get invalidContactNumberError =>
      'Enter a valid contact number (7–15 digits).';

  @override
  String get callPersonTooltip => 'Call';

  @override
  String get dialerUnavailable =>
      'Could not open the phone dialer on this device.';

  @override
  String get emailOrWhatsappLabel => 'Email / WhatsApp Number *';

  @override
  String get emailOrWhatsappHint => 'email or whatsapp number';

  @override
  String get invalidContactOrEmailError =>
      'Please enter a valid Email or WhatsApp number.';

  @override
  String get registerContactSubtitle =>
      'Enter your Email or WhatsApp number to receive a 6-digit OTP and set your password.';

  @override
  String loginOtpNotice(String target) {
    return 'Enter the 6-digit OTP sent to $target.';
  }

  @override
  String get verifyOtpAndSignIn => 'Verify OTP & Sign in';

  @override
  String get confirmServerSaveError =>
      'Unable to confirm saved contact details from the server. Please try again.';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get fitAll => 'Fit All';

  @override
  String get centerOnMe => 'Center on Me';

  @override
  String get layoutLabel => 'Layout';

  @override
  String get filtersLabel => 'Filters';

  @override
  String get treeLayoutHierarchy => 'Family Tree Diagram';

  @override
  String get treeLayoutHierarchyDesc =>
      'Interactive generation tree with zoom & branches';

  @override
  String get treeLayoutBranches => 'Vertical Generation View';

  @override
  String get treeLayoutBranchesDesc =>
      'Stacked generation cards with branch lines';

  @override
  String get chooseTreeLayoutTitle => 'Choose Family Tree Layout';

  @override
  String get chooseTreeLayoutSubtitle =>
      'View your family tree in different visual styles.';

  @override
  String get layoutClassicTitle => 'Classic Family Tree';

  @override
  String get layoutClassicDesc =>
      'Traditional top-to-bottom view by generations.';

  @override
  String get layoutHorizontalTitle => 'Horizontal Family Tree';

  @override
  String get layoutHorizontalDesc => 'Generations flow from left to right.';

  @override
  String get layoutRadialTitle => 'Radial Family Tree';

  @override
  String get layoutRadialDesc =>
      'Selected person at the center with relations around.';

  @override
  String get layoutCompactTitle => 'Compact Hierarchy';

  @override
  String get layoutCompactDesc =>
      'Space-saving view with smaller cards for large families.';

  @override
  String get layoutGenerationCardTitle => 'Generation Card Tree';

  @override
  String get layoutGenerationCardDesc =>
      'Clear, card-based tree with generation-wise members.';

  @override
  String get applyLayout => 'Apply';

  @override
  String get resetFilters => 'Reset filters';

  @override
  String get applyFilters => 'Apply';

  @override
  String get relationshipsHeading => 'Relationships';

  @override
  String get selfRelationLabel => 'Self';

  @override
  String get searchFamilyMemberHint => 'Search family member...';

  @override
  String get searchMembersTooltip => 'Search';

  @override
  String get noFamilyMembersFound => 'No family members found';

  @override
  String get allGenerations => 'All Generations';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountBody =>
      'Your VanshVaat account will be deleted permanently and you will be signed out. If you are the only member of your family tree, the tree and all its records are deleted too. If the tree has other members, its records stay in the tree. This cannot be undone.';

  @override
  String get accountDeleted => 'Your account has been deleted.';

  @override
  String couldNotOpen(String address) {
    return 'Could not open $address';
  }

  @override
  String get printPdfButton => 'Print PDF';

  @override
  String get editDetailsButton => 'Edit Details';

  @override
  String get downloadPdfButton => 'Download PDF';

  @override
  String get pdfShareFailed => 'Could not share the Vanshavali PDF.';

  @override
  String get pdfDownloadFailed => 'Could not download the Vanshavali PDF.';

  @override
  String get pdfOptionsTooltip => 'PDF format & preview';

  @override
  String get printOptionsButton => 'Print Options';

  @override
  String get selectPrintOptionTitle => 'Select Print Option';

  @override
  String get pdfFormatTreeGraph => 'Family Tree (Graph)';

  @override
  String get pdfFormatTreeGraphDesc =>
      'Visual tree diagram with parent, spouse and generation links.';

  @override
  String get pdfFormatMemberList => 'Member List (Detailed)';

  @override
  String get pdfFormatMemberListDesc =>
      'Structured table with serial no., name, gender, birth and relations.';

  @override
  String get pdfFormatGenerationReport => 'Generation Wise Report';

  @override
  String get pdfFormatGenerationReportDesc =>
      'Separated generation sections with member counts and cards.';

  @override
  String get pdfFormatFamilySummary => 'Family Summary (Compact)';

  @override
  String get pdfFormatFamilySummaryDesc =>
      'Compact overview of family details, generations and members.';

  @override
  String get pdfFormatCompleteVanshavali => 'Complete Vanshavali (PDF)';

  @override
  String get pdfFormatCompleteVanshavaliDesc =>
      'Full family lineage across all generations and relationships.';

  @override
  String get selectPrintFormatPrompt =>
      'Choose a print format and color mode below, then tap Download PDF or Preview & Print.';

  @override
  String get previewAndPrintButton => 'Preview & Print';

  @override
  String get continueAndSendOtp => 'Continue & Send OTP';

  @override
  String get lifeStatusLabel => 'Life Status';

  @override
  String get aliveLabel => 'Alive';

  @override
  String get deceasedLabel => 'Deceased';

  @override
  String aliveCount(int count) {
    return 'Alive ($count)';
  }

  @override
  String deceasedCount(int count) {
    return 'Deceased ($count)';
  }

  @override
  String get ageLabel => 'Age';

  @override
  String get ageAtDeathLabel => 'Age at death';

  @override
  String yearsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Years',
      one: '1 Year',
    );
    return '$_temp0';
  }

  @override
  String get lastKnownAddressLabel => 'Last Known Address';

  @override
  String bornYearLabel(int year) {
    return 'Born: $year';
  }

  @override
  String get deathDateBeforeBirthError =>
      'Death date cannot be earlier than birth date.';

  @override
  String get futureDeathDateError => 'Death date cannot be in the future.';

  @override
  String get deathDateRequiredError => 'Enter a date of death or select Alive.';

  @override
  String get viewAndTools => 'View & Tools';
}
