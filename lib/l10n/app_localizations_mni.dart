// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Manipuri (`mni`).
class AppLocalizationsMni extends AppLocalizations {
  AppLocalizationsMni([String locale = 'mni']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ꯔꯨꯠꯁ ꯑꯃꯁꯨꯡ ꯕ꯭ꯔꯥꯟꯆꯦꯁ';

  @override
  String get familyTree => 'ꯏꯃꯨꯡꯒꯤ ꯎ';

  @override
  String get vanshavali => 'ꯕꯡꯁꯥꯕꯂꯤ';

  @override
  String get treeTab => 'ꯎ';

  @override
  String get listTab => 'ꯃꯃꯤꯡ ꯄꯔꯤꯡ';

  @override
  String get cancel => 'ꯇꯣꯛꯄꯥ';

  @override
  String get close => 'ꯂꯣꯟꯁꯤꯟꯕꯥ';

  @override
  String get save => 'ꯁꯦꯚ ꯇꯧꯕꯥ';

  @override
  String get saveChanges => 'ꯑꯍꯣꯡꯕꯥ ꯁꯦꯚ ꯇꯧꯕꯥ';

  @override
  String get saveDetails => 'ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ ꯁꯦꯚ ꯇꯧꯕꯥ';

  @override
  String get saving => 'ꯁꯦꯚ ꯇꯧꯔꯤ...';

  @override
  String get delete => 'ꯃꯨꯠꯊꯠꯄꯥ';

  @override
  String get edit => 'ꯁꯦꯝꯗꯣꯛꯄꯥ';

  @override
  String get retry => 'ꯑꯃꯨꯛ ꯍꯣꯠꯅꯕꯥ';

  @override
  String get tryAgain => 'ꯑꯃꯨꯛ ꯍꯟꯅꯥ ꯍꯣꯠꯅꯕꯤꯌꯨ';

  @override
  String get refresh => 'ꯔꯤꯐ꯭ꯔꯦꯁ';

  @override
  String get back => 'ꯃꯇꯨꯡꯗꯥ';

  @override
  String get search => 'ꯊꯤꯕꯥ';

  @override
  String get continueLabel => 'ꯃꯈꯥ ꯆꯠꯊꯕꯥ';

  @override
  String get unknown => 'ꯈꯪꯗꯕꯥ';

  @override
  String get none => 'ꯀꯔꯤꯁꯨ ꯂꯩꯇꯦ';

  @override
  String get noneRecorded => 'ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ ꯏꯕꯥ ꯂꯩꯇꯦ꯫';

  @override
  String get notSelected => 'ꯈꯟꯗ꯭ꯔꯤ';

  @override
  String get youBadge => 'ꯅꯍꯥꯛ';

  @override
  String get unlinked => 'ꯁꯝꯅꯗꯕꯥ';

  @override
  String get unlinkedMembers => 'ꯁꯝꯅꯗꯕꯥ ꯃꯤꯑꯣꯏꯁꯤꯡ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯃꯤꯑꯣꯏ $count',
      one: 'ꯃꯤꯑꯣꯏ 1',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ꯗꯒꯤ $shown ꯃꯤꯑꯣꯏ';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯃꯤꯑꯣꯏ $count ꯎꯠꯄꯥ',
      one: 'ꯃꯤꯑꯣꯏ 1 ꯎꯠꯄꯥ',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'ꯃꯤꯔꯣꯜ $n';
  }

  @override
  String genShort(int n) {
    return 'ꯃꯤꯔꯣꯜ $n';
  }

  @override
  String allCount(int count) {
    return 'ꯄꯨꯝꯅꯃꯛ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'ꯃꯤꯔꯣꯜ $n ($count)';
  }

  @override
  String get generationOldest => 'ꯃꯤꯔꯣꯜ 1 — ꯈ꯭ꯋꯥꯏꯗꯒꯤ ꯑꯔꯤꯕꯥ ꯃꯄꯨ-ꯃꯄꯥꯁꯤꯡ';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ꯑꯉꯥꯡ $count',
      one: 'ꯑꯉꯥꯡ 1',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names ꯒꯤ ꯃꯆꯥꯁꯤꯡ';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents ꯒꯤ ꯃꯆꯥ $count',
      one: '$parents ꯒꯤ ꯃꯆꯥ 1',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'ꯃꯃꯥ-ꯃꯄꯥ ꯏꯕꯥ ꯂꯩꯇꯦ';

  @override
  String parentsLabel(String names) {
    return 'ꯃꯃꯥ-ꯃꯄꯥ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'ꯂꯣꯏꯅꯕꯤ/ꯂꯣꯏꯅꯕꯥ: $names';
  }

  @override
  String get marriedTo => 'ꯂꯨꯍꯣꯡꯕꯥ';

  @override
  String get accountAndOptions => 'ꯑꯦꯀꯥꯎꯟꯠ ꯑꯃꯁꯨꯡ ꯑꯄꯥꯝꯕꯁꯤꯡ';

  @override
  String get myProfile => 'ঐꯒꯤ ꯄ꯭ꯔꯣꯐꯥꯏꯜ';

  @override
  String get editFamilyDetails => 'ꯏꯃꯨꯡꯒꯤ ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ ꯁꯦꯝꯗꯣꯛꯄꯥ';

  @override
  String get language => 'ꯂꯣꯟ';

  @override
  String get signOut => 'ꯁꯥꯏꯟ ꯑꯥꯎꯠ';

  @override
  String get signOutConfirmTitle => 'ꯁꯥꯏꯟ ꯑꯥꯎꯠ ꯇꯧꯒꯗ꯭ꯔꯥ?';

  @override
  String get signOutConfirmBody =>
      'ꯅꯍꯥꯛ ꯅꯪꯒꯤ ꯑꯦꯀꯥꯎꯟꯠꯇꯒꯤ ꯁꯥꯏꯟ ꯑꯥꯎꯠ ꯇꯧꯕꯥ ꯄꯥꯝꯃꯤꯗ꯭ꯔꯥ?';

  @override
  String get chooseLanguage => 'ꯂꯣꯟ ꯈꯟꯕꯤꯌꯨ';

  @override
  String get selectPreferredLanguage => 'ꯅꯍꯥꯛꯅꯥ ꯄꯥꯝꯕꯥ ꯂꯣꯟ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get searchLanguageHint => 'ꯂꯣꯟ ꯊꯤꯕꯥ';

  @override
  String get noMatchingLanguages => 'ꯆꯥꯟꯅꯕꯥ ꯂꯣꯟ ꯐꯪꯗꯦ꯫';

  @override
  String get applyLanguage => 'ꯂꯣꯟ ꯁꯤꯖꯤꯟꯅꯕꯥ';

  @override
  String languageApplied(String language) {
    return 'ꯂꯣꯟ $language ꯗꯥ ꯍꯣꯡꯂꯦ꯫';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ꯑꯃꯨꯛ ꯍꯟꯅꯥ ꯇꯔꯥꯝꯅꯥ ꯑꯣꯛꯆꯔꯤ';

  @override
  String get createAccountTitle => 'ꯑꯦꯀꯥꯎꯟꯠ ꯁꯦꯝꯕꯥ';

  @override
  String get signInSubtitle => 'ꯅꯍꯥꯛꯀꯤ ꯏꯃꯨꯡꯒꯤ ꯎ ꯌꯦꯡꯅꯕꯥ ꯁꯥꯏꯟ ꯏꯟ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get registerSubtitle => 'ꯃꯤꯅꯤꯠ ꯈꯔꯒꯤ ꯃꯅꯨꯡꯗꯥ ꯏꯃꯨꯡꯒꯤ ꯎ ꯍꯧꯕꯤꯌꯨ꯫';

  @override
  String get emailLabel => 'ꯏꯃꯦꯜ';

  @override
  String get passwordLabel => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ';

  @override
  String get confirmPasswordLabel => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯆꯦꯛ ꯇꯧꯕꯥ';

  @override
  String get showPassword => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯎꯠꯄꯥ';

  @override
  String get hidePassword => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯂꯣꯠꯄꯥ';

  @override
  String get showConfirmPassword => 'ꯆꯦꯛ ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯎꯠꯄꯥ';

  @override
  String get hideConfirmPassword => 'ꯆꯦꯛ ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯂꯣꯠꯄꯥ';

  @override
  String get signInButton => 'ꯁꯥꯏꯟ ꯏꯟ';

  @override
  String get createAccountButton => 'ꯑꯦꯀꯥꯎꯟꯠ ꯁꯦꯝꯕꯥ';

  @override
  String get dontHaveAccount => 'ꯑꯦꯀꯥꯎꯟꯠ ꯂꯩꯇꯕ꯭ꯔꯥ? ';

  @override
  String get createOneAction => 'ꯑꯅꯧꯕꯥ ꯁꯦꯝꯃꯨ';

  @override
  String get alreadyHaveAccount => 'ꯃꯃꯥꯡꯗꯒꯤ ꯑꯦꯀꯥꯎꯟꯠ ꯂꯩꯔꯕ꯭ꯔꯥ? ';

  @override
  String get invalidEmailError => 'ꯆꯨꯝꯕꯥ ꯏꯃꯦꯜ ꯑꯦꯗ꯭ꯔꯦꯁ ꯏꯕꯤꯌꯨ꯫';

  @override
  String get passwordRequiredError => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯃꯊꯧ ꯇꯥꯏ꯫';

  @override
  String get passwordLengthError => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯌꯥꯝꯗ꯭ꯔꯕꯗꯥ ꯃꯌꯦꯛ 6 ꯑꯣꯏꯒꯗꯕꯅꯤ꯫';

  @override
  String get passwordsMismatchError => 'ꯄꯥꯁꯋꯥꯔ꯭ꯗ ꯃꯥꯟꯅꯗꯦ꯫';

  @override
  String get sessionExpired => 'ꯅꯍꯥꯛꯀꯤ ꯁꯦꯁꯟ ꯂꯣꯏꯔꯦ꯫ ꯑꯃꯨꯛ ꯍꯟꯅꯥ ꯁꯥꯏꯟ ꯏꯟ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String get serverNotReady => 'ꯁꯔꯚꯔ ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕꯥ ꯁꯦꯝ ꯁꯥꯗ꯭ꯔꯤ꯫';

  @override
  String get familyTreeLogoLabel => 'ꯏꯃꯨꯡꯒꯤ ꯎ ꯂꯣꯒꯣ';

  @override
  String get familyIllustrationLabel => 'ꯏꯃꯨꯡꯒꯤ ꯎ ꯃꯃꯤ';

  @override
  String get joinRequestsTooltip => 'ꯌꯥꯎꯅꯕꯥ ꯍꯥꯏꯖꯕꯁꯤꯡ';

  @override
  String get addRelative => 'ꯃꯔꯤ-ꯃꯇꯥ ꯍꯥꯞꯆꯤꯟꯕꯥ';

  @override
  String get noFamilyMembersYet => 'ꯍꯧꯖꯤꯛ ꯐꯥꯎꯕꯥ ꯏꯃꯨꯡꯒꯤ ꯃꯤꯑꯣꯏ ꯂꯩꯇ꯭ꯔꯤ';

  @override
  String get vanshavaliSubtitle => 'ꯃꯤꯔꯣꯜ ꯃꯇꯨꯡ ꯏꯟꯅꯥ ꯏꯃꯨꯡꯒꯤ ꯋꯥꯔꯤ';

  @override
  String get familyDetailsTitle => 'ꯏꯃꯨꯡꯒꯤ ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ';

  @override
  String get familyField => 'ꯏꯃꯨꯡ';

  @override
  String get familyVanshavali => 'ꯏꯃꯨꯡꯒꯤ ꯕꯡꯁꯥꯕꯂꯤ';

  @override
  String get kulSurname => 'ꯁꯥꯒꯩ / ꯃꯤꯡ';

  @override
  String get gotra => 'ꯒꯣꯇ꯭ꯔ';

  @override
  String get nativeVillage => 'ꯃꯄꯨ-ꯃꯄꯥꯒꯤ ꯈꯨꯜ';

  @override
  String get printSavePdf => 'ꯄ꯭ꯔꯤꯟꯠ / PDF ꯁꯦꯚ';

  @override
  String get preparingPdf => 'ꯁꯦꯝ ꯁꯥꯔꯤ…';

  @override
  String get editDetails => 'ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ ꯁꯦꯝꯗꯣꯛꯄꯥ';

  @override
  String get printFailed => 'ꯕꯡꯁꯥꯕꯂꯤ ꯄ꯭ꯔꯤꯟꯠ ꯇꯧꯕꯥ ꯉꯝꯗꯦ꯫';

  @override
  String get familyMembersTitle => 'ꯏꯃꯨꯡꯒꯤ ꯃꯤꯑꯣꯏꯁꯤꯡ';

  @override
  String get familyMembersSubtitle => 'ꯅꯍꯥꯛꯀꯤ ꯏꯃꯨꯡꯒꯤ ꯃꯤꯑꯣꯏ ꯄꯨꯝꯅꯃꯛ';

  @override
  String get searchMembersHint => 'ꯃꯤꯡ, ꯃꯔꯤ ꯅꯠꯇ꯭ꯔꯒꯥ ꯃꯐꯝꯅꯥ ꯊꯤꯕꯥ';

  @override
  String get clearSearch => 'ꯊꯤꯕꯥ ꯃꯨꯠꯊꯠꯄꯥ';

  @override
  String get filterMembers => 'ꯃꯤꯑꯣꯏ ꯈꯟꯗꯣꯛꯄꯥ';

  @override
  String get showAll => 'ꯄꯨꯝꯅꯃꯛ ꯎꯠꯄꯥ';

  @override
  String get noMatchingMembers => 'ꯆꯥꯟꯅꯕꯥ ꯃꯤꯑꯣꯏ ꯐꯪꯗꯦ꯫';

  @override
  String get allMembers => 'ꯃꯤꯑꯣꯏ ꯄꯨꯝꯅꯃꯛ';

  @override
  String get generationHeading => 'ꯃꯤꯔꯣꯜ';

  @override
  String get genderHeading => 'ꯅꯨꯄꯥ/ꯅꯨꯄꯤ';

  @override
  String get relationshipHeading => 'ꯃꯔꯤ';

  @override
  String get personNoLongerInTree => 'ꯃꯤꯑꯣꯏ ꯑꯁꯤ ꯍꯧꯖꯤꯛ ꯎꯗꯥ ꯂꯩꯇ꯭ꯔꯦ꯫';

  @override
  String get deletePersonTitle => 'ꯃꯤꯑꯣꯏ ꯃꯨꯠꯊꯠꯀꯗ꯭ꯔꯥ?';

  @override
  String deletePersonBody(String name) {
    return '$name ꯃꯨꯠꯊꯠꯇꯨꯅꯥ ꯃꯔꯤ ꯄꯨꯝꯅꯃꯛ ꯂꯧꯊꯣꯛꯀꯗ꯭ꯔꯥ?';
  }

  @override
  String personDeleted(String name) {
    return '$name ꯃꯨꯠꯊꯠꯂꯦ꯫';
  }

  @override
  String get editProfileDetails => 'ꯄ꯭ꯔꯣꯐꯥꯏꯜ ꯁꯦꯝꯗꯣꯛꯄꯥ';

  @override
  String get quickAddRelative => 'ꯊꯨꯅꯥ ꯃꯔꯤ-ꯃꯇꯥ ꯍꯥꯞꯆꯤꯟꯕꯥ';

  @override
  String quickAddRelation(String relation) {
    return '$relation ꯍꯥꯞꯆꯤꯟꯕꯥ';
  }

  @override
  String get profileInformation => 'ꯄ꯭ꯔꯣꯐꯥꯏꯜ ꯏ-ꯄꯥꯎ';

  @override
  String get parents => 'ꯃꯃꯥ-ꯃꯄꯥ';

  @override
  String get spouses => 'ꯂꯣꯏꯅꯕꯤ/ꯂꯣꯏꯅꯕꯥ';

  @override
  String get children => 'ꯃꯆꯥꯁꯤꯡ';

  @override
  String get siblings => 'ꯃꯆꯤꯜ-ꯃꯅꯥꯎ';

  @override
  String get readOnlyRecordNote =>
      'ꯔꯦꯀꯣꯔ꯭ꯗ ꯑꯁꯤ ꯍꯥꯞꯆꯤꯟꯈꯤꯕꯥ ꯃꯤꯑꯣꯏ ꯈꯛꯇꯅꯥ ꯁꯦꯝꯗꯣꯛꯄꯥ ꯌꯥꯏ꯫';

  @override
  String get born => 'ꯄꯣꯛꯄꯥ';

  @override
  String get dateOfBirth => 'ꯄꯣꯛꯄꯒꯤ ꯇꯥꯡ';

  @override
  String get birthplace => 'ꯄꯣꯛꯐꯝ';

  @override
  String get marriageDate => 'ꯂꯨꯍꯣꯡꯕꯒꯤ ꯇꯥꯡ';

  @override
  String get married => 'ꯂꯨꯍꯣꯡꯕꯥ';

  @override
  String get deathDate => 'ꯂꯩꯈꯤꯗꯕꯒꯤ ꯇꯥꯡ';

  @override
  String get died => 'ꯂꯩꯈꯤꯗꯕꯥ';

  @override
  String get currentPlace => 'ꯍꯧꯖꯤꯛ ꯂꯩꯐꯝ';

  @override
  String get livesIn => 'ꯂꯩꯐꯝ';

  @override
  String get maidenName => 'ꯃꯃꯥꯡꯒꯤ ꯃꯤꯡ';

  @override
  String get parentsVillage => 'ꯃꯃꯥ-ꯃꯄꯥꯒꯤ ꯈꯨꯜ';

  @override
  String get spouseCountLabel => 'ꯂꯣꯏꯅꯕꯤ/ꯂꯣꯏꯅꯕꯥ';

  @override
  String get notes => 'ꯅꯣꯠꯁꯤꯡ';

  @override
  String get son => 'ꯃꯆꯥꯅꯨꯄꯥ';

  @override
  String get daughter => 'ꯃꯆꯥꯅꯨꯄꯤ';

  @override
  String get child => 'ꯃꯆꯥ';

  @override
  String get brother => 'ꯃꯌꯥꯝꯕꯥ/ꯃꯅꯥꯎ';

  @override
  String get sister => 'ꯃꯆꯦ/ꯃꯆꯟ';

  @override
  String get sibling => 'ꯃꯆꯤꯜ-ꯃꯅꯥꯎ';

  @override
  String get spouse => 'ꯂꯣꯏꯅꯕꯤ/ꯂꯣꯏꯅꯕꯥ';

  @override
  String get father => 'ꯃꯄꯥ';

  @override
  String get mother => 'ꯃꯃꯥ';

  @override
  String get relativeDefault => 'ꯃꯔꯤ-ꯃꯇꯥ';

  @override
  String get genderUnspecified => 'ꯄꯟꯗꯕꯥ';

  @override
  String get genderFemale => 'ꯅꯨꯄꯤ';

  @override
  String get genderMale => 'ꯅꯨꯄꯥ';

  @override
  String get genderOther => 'ꯑꯇꯣꯞꯄꯥ';

  @override
  String get parentBiological => 'ꯄꯣꯛꯃꯤꯟꯅꯕꯥ';

  @override
  String get parentAdoptive => 'ꯌꯣꯛꯆꯕꯥ';

  @override
  String get parentStep => 'ꯑꯇꯣꯞꯄꯥ ꯃꯃꯥ/ꯃꯄꯥ';

  @override
  String get addRelativeSubtitle => 'ꯏꯃꯨꯡꯒꯤ ꯎꯗꯥ ꯃꯤꯑꯣꯏ ꯍꯥꯞꯆꯤꯟꯕꯥ';

  @override
  String get relativeOf => 'ꯀꯅꯥꯒꯤ ꯃꯔꯤ';

  @override
  String get choosePersonError => 'ꯃꯤꯑꯣꯏ ꯑꯃꯥ ꯈꯟꯕꯤꯌꯨ꯫';

  @override
  String get selectRelationship => 'ꯃꯔꯤ ꯈꯟꯕꯤꯌꯨ';

  @override
  String missingParentWarning(String name) {
    return '$name ꯒꯤ ꯃꯃꯥ-ꯃꯄꯥ ꯏꯕꯥ ꯂꯩꯇꯦ꯫ ꯍꯥꯟꯅꯥ ꯃꯄꯥ ꯅꯠꯇ꯭ꯔꯒꯥ ꯃꯃꯥ ꯍꯥꯞꯆꯤꯜꯂꯨ꯫';
  }

  @override
  String get thisPerson => 'ꯃꯤꯑꯣꯏ ꯑꯁꯤ';

  @override
  String get parentLinkType => 'ꯃꯃꯥ-ꯃꯄꯥ ꯃꯔꯤ ꯃꯈꯜ';

  @override
  String get profileDetails => 'ꯄ꯭ꯔꯣꯐꯥꯏꯜ ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ';

  @override
  String get linkExistingMember => 'ꯎꯗꯥ ꯂꯩꯔꯤꯕꯥ ꯃꯤꯑꯣꯏ ꯁꯝꯅꯕꯥ';

  @override
  String get personLabel => 'ꯃꯤꯑꯣꯏ';

  @override
  String get additionalVanshavaliDetails => 'ꯑꯍꯦꯟꯕꯥ ꯕꯡꯁꯥꯕꯂꯤ ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ';

  @override
  String get relativeSaved => 'ꯃꯔꯤ-ꯃꯇꯥ ꯁꯦꯚ ꯇꯧꯔꯦ꯫';

  @override
  String get possibleDuplicate => 'ꯃꯤꯡ ꯃꯥꯟꯅꯕꯥ ꯌꯥꯏ';

  @override
  String get duplicateExistsMsg => 'ꯃꯤꯡ ꯑꯁꯤꯒꯤ ꯃꯤꯑꯣꯏ ꯃꯃꯥꯡꯗꯒꯤ ꯎꯗꯥ ꯂꯩꯔꯦ꯫';

  @override
  String get useAction => 'ꯁꯤꯖꯤꯟꯅꯕꯥ';

  @override
  String get createNewAnyway => 'ꯑꯗꯨꯕꯨ ꯑꯅꯧꯕꯥ ꯁꯦꯝꯃꯨ';

  @override
  String get fullNameRequired => 'ꯃꯄꯨꯡ ꯐꯥꯕꯥ ꯃꯤꯡ *';

  @override
  String get nameRequiredError => 'ꯃꯤꯡ ꯃꯊꯧ ꯇꯥꯏ꯫';

  @override
  String clearField(String label) {
    return '$label ꯃꯨꯠꯊꯠꯄꯥ';
  }

  @override
  String editPersonTitle(String name) {
    return '$name ꯁꯦꯝꯗꯣꯛꯄꯥ';
  }

  @override
  String get changesSaved => 'ꯑꯍꯣꯡꯕꯥ ꯁꯦꯚ ꯇꯧꯔꯦ꯫';

  @override
  String get familyDetailsSaved => 'ꯏꯃꯨꯡꯒꯤ ꯃꯔꯤꯛ ꯆꯨꯝꯕꯥ ꯁꯦꯚ ꯇꯧꯔꯦ꯫';

  @override
  String get vanshavaliTitleField => 'ꯕꯡꯁꯥꯕꯂꯤ ꯃꯤꯡꯊꯣꯜ';

  @override
  String get district => 'ꯄꯅꯥ';

  @override
  String get taluka => 'ꯇꯥꯂꯨꯀꯥ';

  @override
  String get nativeVillageHelper => 'ꯄꯔꯤꯡꯗꯒꯤ ꯈꯜꯂꯨ ꯅꯠꯇ꯭ꯔꯒꯥ ꯈꯨꯜ ꯏꯌꯨ';

  @override
  String get joinRequestsTitle => 'ꯌꯥꯎꯅꯕꯥ ꯍꯥꯏꯖꯕꯁꯤꯡ';

  @override
  String get noPendingRequests => 'ꯉꯥꯏꯔꯤꯕꯥ ꯍꯥꯏꯖꯕꯥ ꯂꯩꯇꯦ꯫';

  @override
  String wantsToJoinTree(String name) {
    return '$name ꯑꯣꯏꯅꯥ ꯎꯗꯥ ꯌꯥꯎꯅꯤꯡꯏ';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ꯒꯤ ꯔꯦꯀꯣꯔ꯭ꯗ ꯇꯥꯟꯅꯤꯡꯏ';
  }

  @override
  String sentOnDate(String date) {
    return '$date ꯗꯥ ꯊꯥꯔꯛꯄꯥ';
  }

  @override
  String get reject => 'ꯌꯥꯗꯕꯥ';

  @override
  String get approve => 'ꯑꯌꯥꯕꯥ ꯄꯤꯕꯥ';

  @override
  String get requestRejected => 'ꯍꯥꯏꯖꯕꯥ ꯌꯥꯈꯤꯗꯦ꯫';

  @override
  String get requestApproved => 'ꯍꯥꯏꯖꯕꯥ ꯑꯌꯥꯕꯥ ꯄꯤꯔꯦ꯫';

  @override
  String get waitingForApproval => 'ꯑꯌꯥꯕꯥ ꯉꯥꯏꯔꯤ';

  @override
  String get vanshavaliSetup => 'ꯕꯡꯁꯥꯕꯂꯤ ꯁꯦꯝ-ꯁꯥꯕꯥ';

  @override
  String get pendingApprovalMessage =>
      'ꯅꯍꯥꯛꯀꯤ ꯍꯥꯏꯖꯕꯥ ꯊꯥꯔꯦ꯫ ꯑꯌꯥꯕꯥ ꯐꯪꯗ꯭ꯔꯤꯐꯥꯎꯕꯥ ꯃꯤꯡ ꯎꯠꯂꯣꯏ꯫';

  @override
  String get checkApprovalStatus => 'ꯑꯌꯥꯕꯥ ꯐꯤꯚꯝ ꯌꯦꯡꯕꯥ';

  @override
  String get aboutYou => 'ꯅꯍꯥꯛꯀꯤ ꯃꯔꯝꯗꯥ';

  @override
  String get identifyFamilyChain => 'ꯏꯃꯨꯡꯒꯤ ꯄꯔꯤꯡ ꯃꯁꯛ ꯈꯪꯗꯣꯛꯄꯥ';

  @override
  String get identifyFamilyChainHint =>
      'ꯃꯄꯥꯒꯤ ꯃꯤꯡ ꯅꯠꯇ꯭ꯔꯒꯥ ꯄꯣꯛꯄꯒꯤ ꯇꯥꯡꯅꯥ ꯊꯤꯕꯗꯥ ꯃꯇꯦꯡ ꯄꯥꯡꯏ꯫';

  @override
  String get fathersName => 'ꯃꯄꯥꯒꯤ ꯃꯤꯡ';

  @override
  String get familyOrigin => 'ꯏꯃꯨꯡꯒꯤ ꯍꯧꯔꯛꯐꯝ';

  @override
  String get isThisYou => 'ꯃꯁꯤ ꯅꯍꯥꯛ ꯔꯥ?';

  @override
  String get matchingRecordsFound => 'ꯆꯥꯟꯅꯕꯥ ꯔꯦꯀꯣꯔ꯭ꯗ ꯐꯪꯂꯦ꯫ ꯆꯦꯛ ꯇꯧꯕꯤꯌꯨ꯫';

  @override
  String fatherValue(String name) {
    return 'ꯃꯄꯥ: $name';
  }

  @override
  String kulValue(String kul) {
    return 'ꯁꯥꯒꯩ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ꯒꯣꯇ꯭ꯔ: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ꯈꯨꯜ: $village';
  }

  @override
  String get yesThisIsMe => 'ꯍꯣꯏ, ꯃꯁꯤ ঐꯅꯤ';

  @override
  String get searchByVillage => 'ꯈꯨꯜꯅꯥ ꯊꯤꯕꯥ';

  @override
  String get searchVanshavaliByVillage => 'ꯈꯨꯜ ꯃꯇꯨꯡ ꯏꯟꯅꯥ ꯕꯡꯁꯥꯕꯂꯤ ꯊꯤꯕꯥ';

  @override
  String get matchingFamilies => 'ꯆꯥꯟꯅꯕꯥ ꯏꯃꯨꯡꯁꯤꯡ';

  @override
  String get noMatchingVanshavali => 'ꯈꯨꯜ ꯑꯁꯤꯗꯥ ꯕꯡꯁꯥꯕꯂꯤ ꯐꯪꯗꯦ꯫';

  @override
  String get nearbyFamilies => 'ꯃꯅꯥꯛꯀꯤ ꯈꯨꯜꯒꯤ ꯏꯃꯨꯡꯁꯤꯡ:';

  @override
  String familyNamedKul(String kul) {
    return '$kul ꯏꯃꯨꯡ';
  }

  @override
  String generationsCount(int count) {
    return 'ꯃꯤꯔꯣꯜ: $count';
  }

  @override
  String get requestToJoin => 'ꯌꯥꯎꯅꯕꯥ ꯍꯥꯏꯖꯕꯥ';

  @override
  String get startNewVanshavali => 'ꯑꯅꯧꯕꯥ ꯕꯡꯁꯥꯕꯂꯤ ꯍꯧꯕꯥ';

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
