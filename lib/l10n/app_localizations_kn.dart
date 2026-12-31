// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ರೂಟ್ಸ್ & ಬ್ರಾಂಚೆಸ್';

  @override
  String get familyTree => 'ಕುಟುಂಬ ವೃಕ್ಷ';

  @override
  String get vanshavali => 'ವಂಶಾವಳಿ';

  @override
  String get treeTab => 'ವೃಕ್ಷ';

  @override
  String get listTab => 'ಪಟ್ಟಿ';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get saveChanges => 'ಬದಲಾವಣೆಗಳನ್ನು ಉಳಿಸಿ';

  @override
  String get saveDetails => 'ವಿವರಗಳನ್ನು ಉಳಿಸಿ';

  @override
  String get saving => 'ಉಳಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String get edit => 'ಸಂಪಾದಿಸಿ';

  @override
  String get retry => 'ಮರುಪ್ರಯತ್ನಿಸಿ';

  @override
  String get tryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get refresh => 'ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get back => 'ಹಿಂದೆ';

  @override
  String get search => 'ಹುಡುಕಿ';

  @override
  String get continueLabel => 'ಮುಂದುವರಿಸಿ';

  @override
  String get unknown => 'ತಿಳಿದಿಲ್ಲ';

  @override
  String get none => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get noneRecorded => 'ಯಾವುದೇ ದಾಖಲೆ ಇಲ್ಲ.';

  @override
  String get notSelected => 'ಆಯ್ಕೆ ಮಾಡಿಲ್ಲ';

  @override
  String get youBadge => 'ನೀವು';

  @override
  String get unlinked => 'ಸಂಪರ್ಕವಿಲ್ಲದ';

  @override
  String get unlinkedMembers => 'ಸಂಪರ್ಕವಿಲ್ಲದ ಸದಸ್ಯರು';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸದಸ್ಯರು',
      one: '1 ಸದಸ್ಯ',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ರಲ್ಲಿ $shown ಸದಸ್ಯರು';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸದಸ್ಯರನ್ನು ತೋರಿಸಿ',
      one: '1 ಸದಸ್ಯರನ್ನು ತೋರಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'ತಲೆಮಾರು $n';
  }

  @override
  String genShort(int n) {
    return 'ತಲೆಮಾರು $n';
  }

  @override
  String allCount(int count) {
    return 'ಎಲ್ಲಾ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'ತಲೆಮಾರು $n ($count)';
  }

  @override
  String get generationOldest => 'ತಲೆಮಾರು 1 — ತಿಳಿದಿರುವ ಅತ್ಯಂತ ಹಳೆಯ ಪೂರ್ವಜರು';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಮಕ್ಕಳು',
      one: '1 ಮಗು',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names ರ ಮಕ್ಕಳು';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents ರ $count ಮಕ್ಕಳು',
      one: '$parents ರ 1 ಮಗು',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'ಪೋಷಕರು ದಾಖಲಾಗಿಲ್ಲ';

  @override
  String parentsLabel(String names) {
    return 'ಪೋಷಕರು: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'ಸಂಗಾತಿ: $names';
  }

  @override
  String get marriedTo => 'ವಿವಾಹಿತರು';

  @override
  String get accountAndOptions => 'ಖಾತೆ ಮತ್ತು ಆಯ್ಕೆಗಳು';

  @override
  String get myProfile => 'ನನ್ನ ಪ್ರೊಫೈಲ್';

  @override
  String get editFamilyDetails => 'ಕುಟುಂಬ ವಿವರಗಳನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get language => 'ಭಾಷೆ';

  @override
  String get signOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get signOutConfirmTitle => 'ಸೈನ್ ಔಟ್ ಮಾಡುವುದೇ?';

  @override
  String get signOutConfirmBody =>
      'ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಸೈನ್ ಔಟ್ ಮಾಡಲು ನೀವು ಖಚಿತವಾಗಿದ್ದೀರಾ?';

  @override
  String get chooseLanguage => 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get selectPreferredLanguage => 'ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get searchLanguageHint => 'ಭಾಷೆ ಹುಡುಕಿ';

  @override
  String get noMatchingLanguages => 'ಹೊಂದಾಣಿಕೆಯ ಭಾಷೆ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get applyLanguage => 'ಭಾಷೆ ಅನ್ವಯಿಸಿ';

  @override
  String languageApplied(String language) {
    return 'ಭಾಷೆಯನ್ನು $language ಗೆ ಬದಲಾಯಿಸಲಾಗಿದೆ.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ಮತ್ತೆ ಸ್ವಾಗತ';

  @override
  String get createAccountTitle => 'ಖಾತೆ ರಚಿಸಿ';

  @override
  String get signInSubtitle =>
      'ನಿಮ್ಮ ಖಾಸಗಿ ಕುಟುಂಬ ವೃಕ್ಷವನ್ನು ನೋಡಲು ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get registerSubtitle =>
      'ಕ್ಷಣಗಳಲ್ಲಿ ನಿಮ್ಮ ಕುಟುಂಬ ವೃಕ್ಷವನ್ನು ಪ್ರಾರಂಭಿಸಿ ಅಥವಾ ಸೇರಿಕೊಳ್ಳಿ.';

  @override
  String get emailLabel => 'ಇಮೇಲ್';

  @override
  String get passwordLabel => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get confirmPasswordLabel => 'ಪಾಸ್‌ವರ್ಡ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get showPassword => 'ಪಾಸ್‌ವರ್ಡ್ ತೋರಿಸಿ';

  @override
  String get hidePassword => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆಮಾಡಿ';

  @override
  String get showConfirmPassword => 'ದೃಢೀಕರಣ ಪಾಸ್‌ವರ್ಡ್ ತೋರಿಸಿ';

  @override
  String get hideConfirmPassword => 'ದೃಢೀಕರಣ ಪಾಸ್‌ವರ್ಡ್ ಮರೆಮಾಡಿ';

  @override
  String get signInButton => 'ಸೈನ್ ಇನ್';

  @override
  String get createAccountButton => 'ಖಾತೆ ರಚಿಸಿ';

  @override
  String get dontHaveAccount => 'ಖಾತೆ ಇಲ್ಲವೇ? ';

  @override
  String get createOneAction => 'ಹೊಸದಾಗಿ ರಚಿಸಿ';

  @override
  String get alreadyHaveAccount => 'ಈಗಾಗಲೇ ಖಾತೆ ಇದೆಯೇ? ';

  @override
  String get invalidEmailError => 'ಮಾನ್ಯವಾದ ಇಮೇಲ್ ವಿಳಾಸವನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get passwordRequiredError => 'ಪಾಸ್‌ವರ್ಡ್ ಅಗತ್ಯವಿದೆ.';

  @override
  String get passwordLengthError => 'ಪಾಸ್‌ವರ್ಡ್ ಕನಿಷ್ಠ 6 ಅಕ್ಷರಗಳಿರಬೇಕು.';

  @override
  String get passwordsMismatchError => 'ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಹೊಂದಾಣಿಕೆಯಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get sessionExpired =>
      'ನಿಮ್ಮ ಸೆಷನ್ ಅವಧಿ ಮುಗಿದಿದೆ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get serverNotReady => 'ಸರ್ವರ್ ಇನ್ನೂ ಸಿದ್ಧವಾಗಿಲ್ಲ.';

  @override
  String get familyTreeLogoLabel => 'ಕುಟುಂಬ ವೃಕ್ಷ ಲೋಗೋ';

  @override
  String get familyIllustrationLabel => 'ಕುಟುಂಬ ವೃಕ್ಷ ಚಿತ್ರ';

  @override
  String get joinRequestsTooltip => 'ಸೇರ್ಪಡೆ ವಿನಂತಿಗಳು';

  @override
  String get addRelative => 'ಸಂಬಂಧಿಕರನ್ನು ಸೇರಿಸಿ';

  @override
  String get noFamilyMembersYet => 'ಇನ್ನೂ ಕುಟುಂಬ ಸದಸ್ಯರಿಲ್ಲ';

  @override
  String get vanshavaliSubtitle => 'ತಲೆಮಾರುಗಳ ಕುಟುಂಬ ಇತಿಹಾಸ';

  @override
  String get familyDetailsTitle => 'ಕುಟುಂಬ ವಿವರಗಳು';

  @override
  String get familyField => 'ಕುಟುಂಬ';

  @override
  String get familyVanshavali => 'ಕುಟುಂಬ ವಂಶಾವಳಿ';

  @override
  String get kulSurname => 'ಕುಲ / ಉಪನಾಮ';

  @override
  String get gotra => 'ಗೋತ್ರ';

  @override
  String get nativeVillage => 'ಮೂಲ ಗ್ರಾಮ';

  @override
  String get printSavePdf => 'ಮುದ್ರಣ / PDF ಉಳಿಸಿ';

  @override
  String get preparingPdf => 'ಸಿದ್ಧವಾಗುತ್ತಿದೆ…';

  @override
  String get editDetails => 'ವಿವರಗಳನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get printFailed => 'ವಂಶಾವಳಿಯನ್ನು ಮುದ್ರಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get familyMembersTitle => 'ಕುಟುಂಬ ಸದಸ್ಯರು';

  @override
  String get familyMembersSubtitle => 'ನಿಮ್ಮ ಕುಟುಂಬದ ಎಲ್ಲಾ ಸದಸ್ಯರು';

  @override
  String get searchMembersHint => 'ಹೆಸರು, ಸಂಬಂಧ ಅಥವಾ ಸ್ಥಳದಿಂದ ಹುಡುಕಿ';

  @override
  String get clearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get filterMembers => 'ಸದಸ್ಯರನ್ನು ಫಿಲ್ಟರ್ ಮಾಡಿ';

  @override
  String get showAll => 'ಎಲ್ಲಾ ತೋರಿಸಿ';

  @override
  String get noMatchingMembers => 'ಹೊಂದಾಣಿಕೆಯ ಸದಸ್ಯರು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get allMembers => 'ಎಲ್ಲಾ ಸದಸ್ಯರು';

  @override
  String get generationHeading => 'ತಲೆಮಾರು';

  @override
  String get genderHeading => 'ಲಿಂಗ';

  @override
  String get relationshipHeading => 'ಸಂಬಂಧ';

  @override
  String get personNoLongerInTree => 'ಈ ವ್ಯಕ್ತಿ ಇನ್ನು ನಿಮ್ಮ ವೃಕ್ಷದಲ್ಲಿ ಇಲ್ಲ.';

  @override
  String get deletePersonTitle => 'ವ್ಯಕ್ತಿಯನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String deletePersonBody(String name) {
    return '$name ಅವರನ್ನು ಅಳಿಸಿ ಎಲ್ಲಾ ಸಂಪರ್ಕಗಳನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String personDeleted(String name) {
    return '$name ಅಳಿಸಲಾಗಿದೆ.';
  }

  @override
  String get editProfileDetails => 'ಪ್ರೊಫೈಲ್ ವಿವರಗಳನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get quickAddRelative => 'ತ್ವರಿತ ಸಂಬಂಧಿಕರ ಸೇರ್ಪಡೆ';

  @override
  String quickAddRelation(String relation) {
    return '$relation ಸೇರಿಸಿ';
  }

  @override
  String get profileInformation => 'ಪ್ರೊಫೈಲ್ ಮಾಹಿತಿ';

  @override
  String get parents => 'ಪೋಷಕರು';

  @override
  String get spouses => 'ಸಂಗಾತಿಗಳು';

  @override
  String get children => 'ಮಕ್ಕಳು';

  @override
  String get siblings => 'ಒಡಹುಟ್ಟಿದವರು';

  @override
  String get readOnlyRecordNote =>
      'ಈ ದಾಖಲೆಯನ್ನು ಸೇರಿಸಿದ ಅಥವಾ ಕ್ಲೈಮ್ ಮಾಡಿದ ಸದಸ್ಯರು ಮಾತ್ರ ಸಂಪಾದಿಸಬಹುದು.';

  @override
  String get born => 'ಜನನ';

  @override
  String get dateOfBirth => 'ಜನ್ಮ ದಿನಾಂಕ';

  @override
  String get birthplace => 'ಜನ್ಮಸ್ಥಳ';

  @override
  String get marriageDate => 'ವಿವಾಹ ದಿನಾಂಕ';

  @override
  String get married => 'ವಿವಾಹ';

  @override
  String get deathDate => 'ಮರಣ ದಿನಾಂಕ';

  @override
  String get died => 'ನಿಧನ';

  @override
  String get currentPlace => 'ಪ್ರಸ್ತುತ ಸ್ಥಳ';

  @override
  String get livesIn => 'ವಾಸಸ್ಥಳ';

  @override
  String get maidenName => 'ತವರು ಮನೆಯ ಹೆಸರು';

  @override
  String get parentsVillage => 'ಪೋಷಕರ ಗ್ರಾಮ';

  @override
  String get spouseCountLabel => 'ಸಂಗಾತಿ';

  @override
  String get notes => 'ಟಿಪ್ಪಣಿಗಳು';

  @override
  String get son => 'ಮಗ';

  @override
  String get daughter => 'ಮಗಳು';

  @override
  String get child => 'ಮಗು';

  @override
  String get brother => 'ಸಹೋದರ';

  @override
  String get sister => 'ಸಹೋದರಿ';

  @override
  String get sibling => 'ಒಡಹುಟ್ಟಿದವರು';

  @override
  String get spouse => 'ಸಂಗಾತಿ';

  @override
  String get father => 'ತಂದೆ';

  @override
  String get mother => 'ತಾಯಿ';

  @override
  String get relativeDefault => 'ಸಂಬಂಧಿಕರು';

  @override
  String get genderUnspecified => 'ಸೂಚಿಸಿಲ್ಲ';

  @override
  String get genderFemale => 'ಮಹಿಳೆ';

  @override
  String get genderMale => 'ಪುರುಷ';

  @override
  String get genderOther => 'ಇತರೆ';

  @override
  String get parentBiological => 'ಜೈವಿಕ';

  @override
  String get parentAdoptive => 'ದತ್ತು';

  @override
  String get parentStep => 'ಮಲ';

  @override
  String get addRelativeSubtitle => 'ನಿಮ್ಮ ಕುಟುಂಬ ವೃಕ್ಷಕ್ಕೆ ಸದಸ್ಯರನ್ನು ಸೇರಿಸಿ';

  @override
  String get relativeOf => 'ಯಾರ ಸಂಬಂಧಿಕರು';

  @override
  String get choosePersonError => 'ಒಬ್ಬ ವ್ಯಕ್ತಿಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get selectRelationship => 'ಸಂಬಂಧ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String missingParentWarning(String name) {
    return '$name ಅವರ ಪೋಷಕರು ದಾಖಲಾಗಿಲ್ಲ. ಒಡಹುಟ್ಟಿದವರನ್ನು ಸೇರಿಸುವ ಮೊದಲು ತಂದೆ ಅಥವಾ ತಾಯಿಯನ್ನು ಸೇರಿಸಿ.';
  }

  @override
  String get thisPerson => 'ಈ ವ್ಯಕ್ತಿ';

  @override
  String get parentLinkType => 'ಪೋಷಕರ ಸಂಬಂಧ ಪ್ರಕಾರ';

  @override
  String get profileDetails => 'ಪ್ರೊಫೈಲ್ ವಿವರಗಳು';

  @override
  String get linkExistingMember => 'ವೃಕ್ಷದಲ್ಲಿ ಈಗಾಗಲೇ ಇರುವವರನ್ನು ಜೋಡಿಸಿ';

  @override
  String get personLabel => 'ವ್ಯಕ್ತಿ';

  @override
  String get additionalVanshavaliDetails => 'ಹೆಚ್ಚುವರಿ ವಂಶಾವಳಿ ವಿವರಗಳು';

  @override
  String get relativeSaved => 'ಸಂಬಂಧಿಕರನ್ನು ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get possibleDuplicate => 'ಸಂಭಾವ್ಯ ನಕಲು';

  @override
  String get duplicateExistsMsg =>
      'ನಿಮ್ಮ ವೃಕ್ಷದಲ್ಲಿ ಈ ಹೆಸರಿನ ವ್ಯಕ್ತಿ ಈಗಾಗಲೇ ಇದ್ದಾರೆ.';

  @override
  String get useAction => 'ಬಳಸಿ';

  @override
  String get createNewAnyway => 'ಆದರೂ ಹೊಸದಾಗಿ ರಚಿಸಿ';

  @override
  String get fullNameRequired => 'ಪೂರ್ಣ ಹೆಸರು *';

  @override
  String get nameRequiredError => 'ಹೆಸರು ಅಗತ್ಯವಿದೆ.';

  @override
  String clearField(String label) {
    return '$label ತೆರವುಗೊಳಿಸಿ';
  }

  @override
  String editPersonTitle(String name) {
    return '$name ಸಂಪಾದಿಸಿ';
  }

  @override
  String get changesSaved => 'ಬದಲಾವಣೆಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get familyDetailsSaved => 'ಕುಟುಂಬ ವಿವರಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get vanshavaliTitleField => 'ವಂಶಾವಳಿ ಶೀರ್ಷಿಕೆ';

  @override
  String get district => 'ಜಿಲ್ಲೆ';

  @override
  String get taluka => 'ತಾಲ್ಲೂಕು';

  @override
  String get nativeVillageHelper =>
      'ಪಟ್ಟಿಯಿಂದ ಆರಿಸಿ ಅಥವಾ ಬೇರೆ ಗ್ರಾಮವನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get joinRequestsTitle => 'ಸೇರ್ಪಡೆ ವಿನಂತಿಗಳು';

  @override
  String get noPendingRequests => 'ಯಾವುದೇ ಬಾಕಿ ವಿನಂತಿಗಳಿಲ್ಲ.';

  @override
  String wantsToJoinTree(String name) {
    return '$name ಆಗಿ ನಿಮ್ಮ ವೃಕ್ಷಕ್ಕೆ ಸೇರಲು ಬಯಸುತ್ತಾರೆ';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ದಾಖಲೆಯನ್ನು ಕ್ಲೈಮ್ ಮಾಡಲು ಬಯಸುತ್ತಾರೆ';
  }

  @override
  String sentOnDate(String date) {
    return '$date ರಂದು ಕಳುಹಿಸಲಾಗಿದೆ';
  }

  @override
  String get reject => 'ತಿರಸ್ಕರಿಸಿ';

  @override
  String get approve => 'ಅನುಮೋದಿಸಿ';

  @override
  String get requestRejected => 'ವಿನಂತಿಯನ್ನು ತಿರಸ್ಕರಿಸಲಾಗಿದೆ.';

  @override
  String get requestApproved => 'ವಿನಂತಿಯನ್ನು ಅನುಮೋದಿಸಲಾಗಿದೆ.';

  @override
  String get waitingForApproval => 'ಅನುಮೋದನೆಗಾಗಿ ಕಾಯಲಾಗುತ್ತಿದೆ';

  @override
  String get vanshavaliSetup => 'ವಂಶಾವಳಿ ಸೆಟಪ್';

  @override
  String get pendingApprovalMessage =>
      'ನಿಮ್ಮ ಸೇರ್ಪಡೆ ವಿನಂತಿಯನ್ನು ಕಳುಹಿಸಲಾಗಿದೆ. ಅನುಮೋದನೆ ಸಿಗುವವರೆಗೆ ಸದಸ್ಯರ ಹೆಸರುಗಳು ಅಥವಾ ವೃಕ್ಷದ ಮಾಹಿತಿ ಕಾಣಿಸುವುದಿಲ್ಲ.';

  @override
  String get checkApprovalStatus => 'ಅನುಮೋದನೆ ಸ್ಥಿತಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get aboutYou => 'ನಿಮ್ಮ ಬಗ್ಗೆ';

  @override
  String get identifyFamilyChain => 'ನಿಮ್ಮ ಕುಟುಂಬ ಸರಪಳಿಯನ್ನು ಗುರುತಿಸಿ';

  @override
  String get identifyFamilyChainHint =>
      'ತಂದೆಯ ಹೆಸರು ಅಥವಾ ಜನ್ಮ ದಿನಾಂಕವು ನಿಮ್ಮನ್ನು ಕುಟುಂಬದವರು ಈಗಾಗಲೇ ಸೇರಿಸಿದ್ದರೆ ಹುಡುಕಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get fathersName => 'ತಂದೆಯ ಹೆಸರು';

  @override
  String get familyOrigin => 'ಕುಟುಂಬ ಮೂಲ';

  @override
  String get isThisYou => 'ಇದು ನೀವೇನಾ?';

  @override
  String get matchingRecordsFound =>
      'ಹೊಂದಾಣಿಕೆಯ ದಾಖಲೆಗಳು ಕಂಡುಬಂದಿವೆ. ವಿನಂತಿ ಕಳುಹಿಸಲು ದೃಢೀಕರಿಸಿ.';

  @override
  String fatherValue(String name) {
    return 'ತಂದೆ: $name';
  }

  @override
  String kulValue(String kul) {
    return 'ಕುಲ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ಗೋತ್ರ: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ಗ್ರಾಮ: $village';
  }

  @override
  String get yesThisIsMe => 'ಹೌದು, ಇದು ನಾನೇ';

  @override
  String get searchByVillage => 'ಗ್ರಾಮದ ಮೂಲಕ ಹುಡುಕಿ';

  @override
  String get searchVanshavaliByVillage => 'ಗ್ರಾಮದ ಪ್ರಕಾರ ವಂಶಾವಳಿ ಹುಡುಕಿ';

  @override
  String get matchingFamilies => 'ಹೊಂದಾಣಿಕೆಯ ಕುಟುಂಬಗಳು';

  @override
  String get noMatchingVanshavali =>
      'ಈ ಗ್ರಾಮದಲ್ಲಿ ಅಥವಾ ಹತ್ತಿರದಲ್ಲಿ ವಂಶಾವಳಿ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get nearbyFamilies =>
      'ನಿಖರ ಹೊಂದಾಣಿಕೆ ಇಲ್ಲ. ಹತ್ತಿರದ ಗ್ರಾಮಗಳ ಕುಟುಂಬಗಳು:';

  @override
  String familyNamedKul(String kul) {
    return '$kul ಕುಟುಂಬ';
  }

  @override
  String generationsCount(int count) {
    return 'ತಲೆಮಾರುಗಳು: $count';
  }

  @override
  String get requestToJoin => 'ಸೇರಲು ವಿನಂತಿಸಿ';

  @override
  String get startNewVanshavali => 'ಹೊಸ ವಂಶಾವಳಿ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get originalNameLabel => 'ಮೂಲ ಹೆಸರು';

  @override
  String localizedSpellingLabel(String language) {
    return '$language ನಲ್ಲಿ ಕಾಗುಣಿತ';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language ಕಾಗುಣಿತ ಸಂಪಾದಿಸಿ';
  }

  @override
  String get localizedSpellingHelper =>
      'ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಲಿಪ್ಯಂತರಿಸಲಾಗಿದೆ. ಬೇರೆ ಕಾಗುಣಿತ ಬೇಕಾದಲ್ಲಿ ಬದಲಾಯಿಸಿ.';

  @override
  String get resetToAuto => 'ಸ್ವಯಂಗೆ ಮರುಹೊಂದಿಸಿ';

  @override
  String get spellingSaved => 'ಪ್ರಾದೇಶಿಕ ಕಾಗುಣಿತ ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get choosePdfFormat => 'ವಂಶಾವಳಿ PDF ಸ್ವರೂಪ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get pdfCardLayout => 'ಕಾರ್ಡ್ ವಿನ್ಯಾಸ';

  @override
  String get pdfCardLayoutDesc => 'ಕುಟುಂಬದ ವಿವರಗಳೊಂದಿಗೆ ಪೀಳಿಗೆ ಕಾರ್ಡ್‌ಗಳು';

  @override
  String get pdfLineByLine => 'ಸಾಲು-ಸಾಲು';

  @override
  String get pdfLineByLineDesc => 'ಸಾಂಪ್ರದಾಯಿಕ ಕಾಲಾನುಕ್ರಮ ಪೀಳಿಗೆ ಪಟ್ಟಿ';

  @override
  String get pdfLetterhead => 'ಲೆಟರ್‌ಹೆಡ್';

  @override
  String get pdfLetterheadDesc => 'ಔಪಚಾರಿಕ ಕುಟುಂಬ ಪರಂಪರೆ ಶೀರ್ಷಿಕೆ';

  @override
  String get pdfTreeDiagram => 'ವೃಕ್ಷ ರೇಖಾಚಿತ್ರ';

  @override
  String get pdfTreeDiagramDesc => 'ದೃಶ್ಯ ಪೂರ್ವಜರ ಶ್ರೇಣಿ ಚಿತ್ರ';

  @override
  String get previewPrintSavePdf => 'ಮುನ್ನೋಟ / ಮುದ್ರಣ / ಉಳಿಸಿ';

  @override
  String get sharePdf => 'PDF ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get printSaveVanshavaliTitle => 'ಮುದ್ರಣ / ಉಳಿಸಿ ವಂಶಾವಳಿ';

  @override
  String get choosePrintFormat => 'ಮುದ್ರಣ ಸ್ವರೂಪ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get choosePrintFormatSubtitle =>
      'ನಿಮ್ಮ ವಂಶಾವಳಿಯನ್ನು ಹೇಗೆ ರಚಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get printOptionsTitle => 'ಮುದ್ರಣ ಆಯ್ಕೆಗಳು';

  @override
  String get colorModeColor => 'ಬಣ್ಣ';

  @override
  String get colorModeBlackAndWhite => 'ಕಪ್ಪು & ಬಿಳಿ';

  @override
  String get colorModeGrayscale => 'ಗ್ರೇಸ್ಕೇಲ್';

  @override
  String get pdfCardPortraitTitle => 'ಕಾರ್ಡ್ ವಿನ್ಯಾಸ (ಪೋರ್ಟ್ರೇಟ್)';

  @override
  String get previewButton => 'ಮುನ್ನೋಟ';

  @override
  String get generatePdfButton => 'PDF ರಚಿಸಿ';

  @override
  String get savePdfAction => 'PDF ಉಳಿಸಿ';

  @override
  String get printAction => 'ಮುದ್ರಿಸಿ';

  @override
  String get shareAction => 'ಹಂಚಿ';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'ಪುಟ $page / $total';
  }

  @override
  String get serialNoShort => 'ಕ್ರ.ಸಂ.';

  @override
  String get tableRelationCol => 'ಸಂಬಂಧ';

  @override
  String get occupationLabel => 'ವೃತ್ತಿ';

  @override
  String get uploadPhoto => 'ಫೋಟೋ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get chooseFromGalleryOrCamera => 'ಗ್ಯಾಲರಿ ಅಥವಾ ಕ್ಯಾಮೆರಾದಿಂದ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get camera => 'ಕ್ಯಾಮೆರಾ';

  @override
  String get gallery => 'ಗ್ಯಾಲರಿ';

  @override
  String get changePhoto => 'ಫೋಟೋ ಬದಲಿಸಿ';

  @override
  String get removePhoto => 'ಫೋಟೋ ತೆಗೆದುಹಾಕಿ';

  @override
  String get removePhotoTitle => 'ಫೋಟೋ ತೆಗೆಯಬೇಕೇ?';

  @override
  String get removePhotoBody =>
      'ಅಪ್‌ಲೋಡ್ ಮಾಡಿದ ಫೋಟೋ ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ ಮತ್ತು ಅಕ್ಷರಗಳು ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get photoUpdated => 'ಫೋಟೋ ನವೀಕರಿಸಲಾಗಿದೆ.';

  @override
  String get photoRemoved => 'ಫೋಟೋ ತೆಗೆದುಹಾಕಲಾಗಿದೆ.';

  @override
  String get photoUploadFailed =>
      'ಫೋಟೋ ಅಪ್‌ಲೋಡ್ ವಿಫಲವಾಗಿದೆ. ಸದಸ್ಯರ ವಿವರಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ—ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get retryPhotoUpload => 'ಮತ್ತೆ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get cropPhoto => 'ಫೋಟೋ ಕ್ರಾಪ್ ಮಾಡಿ';

  @override
  String get saveMember => 'ಸದಸ್ಯರನ್ನು ಉಳಿಸಿ';

  @override
  String get personalDetails => 'ವೈಯಕ್ತಿಕ ವಿವರಗಳು';

  @override
  String get relationshipDetails => 'ಸಂಬಂಧದ ವಿವರಗಳು';

  @override
  String get photoPickFailed =>
      'ಆಯ್ಕೆಮಾಡಿದ ಚಿತ್ರವನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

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
