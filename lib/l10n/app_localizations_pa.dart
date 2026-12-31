// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ਰੂਟਸ ਐਂਡ ਬ੍ਰਾਂਚਿਜ਼';

  @override
  String get familyTree => 'ਪਰਿਵਾਰਕ ਰੁੱਖ';

  @override
  String get vanshavali => 'ਵੰਸ਼ਾਵਲੀ';

  @override
  String get treeTab => 'ਰੁੱਖ';

  @override
  String get listTab => 'ਸੂਚੀ';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String get save => 'ਸੰਭਾਲੋ';

  @override
  String get saveChanges => 'ਤਬਦੀਲੀਆਂ ਸੰਭਾਲੋ';

  @override
  String get saveDetails => 'ਵੇਰਵੇ ਸੰਭਾਲੋ';

  @override
  String get saving => 'ਸੰਭਾਲਿਆ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get delete => 'ਹਟਾਓ';

  @override
  String get edit => 'ਸੋਧੋ';

  @override
  String get retry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get tryAgain => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get refresh => 'ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get back => 'ਪਿੱਛੇ';

  @override
  String get search => 'ਖੋਜੋ';

  @override
  String get continueLabel => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get unknown => 'ਅਣਜਾਣ';

  @override
  String get none => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get noneRecorded => 'ਕੋਈ ਵੇਰਵਾ ਦਰਜ ਨਹੀਂ।';

  @override
  String get notSelected => 'ਚੁਣਿਆ ਨਹੀਂ ਗਿਆ';

  @override
  String get youBadge => 'ਤੁਸੀਂ';

  @override
  String get unlinked => 'ਅਣਜੁੜਿਆ';

  @override
  String get unlinkedMembers => 'ਅਣਜੁੜੇ ਮੈਂਬਰ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮੈਂਬਰ',
      one: '1 ਮੈਂਬਰ',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ਵਿੱਚੋਂ $shown ਮੈਂਬਰ';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮੈਂਬਰ ਦਿਖਾਓ',
      one: '1 ਮੈਂਬਰ ਦਿਖਾਓ',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'ਪੀੜ੍ਹੀ $n';
  }

  @override
  String genShort(int n) {
    return 'ਪੀੜ੍ਹੀ $n';
  }

  @override
  String allCount(int count) {
    return 'ਸਾਰੇ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'ਪੀੜ੍ਹੀ $n ($count)';
  }

  @override
  String get generationOldest => 'ਪੀੜ੍ਹੀ 1 — ਸਭ ਤੋਂ ਪੁਰਾਣੇ ਜਾਣੇ ਪੁਰਖੇ';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਬੱਚੇ',
      one: '1 ਬੱਚਾ',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names ਦੇ ਬੱਚੇ';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents ਦੇ $count ਬੱਚੇ',
      one: '$parents ਦਾ 1 ਬੱਚਾ',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'ਮਾਪੇ ਦਰਜ ਨਹੀਂ ਹਨ';

  @override
  String parentsLabel(String names) {
    return 'ਮਾਪੇ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'ਜੀਵਨਸਾਥੀ: $names';
  }

  @override
  String get marriedTo => 'ਵਿਆਹਿਆ';

  @override
  String get accountAndOptions => 'ਖਾਤਾ ਅਤੇ ਵਿਕਲਪ';

  @override
  String get myProfile => 'ਮੇਰੀ ਪ੍ਰੋਫਾਈਲ';

  @override
  String get editFamilyDetails => 'ਪਰਿਵਾਰਕ ਵੇਰਵੇ ਸੋਧੋ';

  @override
  String get language => 'ਭਾਸ਼ਾ';

  @override
  String get signOut => 'ਸਾਈਨ ਆਊਟ';

  @override
  String get signOutConfirmTitle => 'ਸਾਈਨ ਆਊਟ ਕਰਨਾ ਹੈ?';

  @override
  String get signOutConfirmBody =>
      'ਕੀ ਤੁਸੀਂ ਯਕੀਨਨ ਆਪਣੇ ਖਾਤੇ ਤੋਂ ਸਾਈਨ ਆਊਟ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get chooseLanguage => 'ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get selectPreferredLanguage => 'ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ।';

  @override
  String get searchLanguageHint => 'ਭਾਸ਼ਾ ਖੋਜੋ';

  @override
  String get noMatchingLanguages => 'ਕੋਈ ਮਿਲਦੀ ਭਾਸ਼ਾ ਨਹੀਂ ਮਿਲੀ।';

  @override
  String get applyLanguage => 'ਭਾਸ਼ਾ ਲਾਗੂ ਕਰੋ';

  @override
  String languageApplied(String language) {
    return 'ਭਾਸ਼ਾ $language ਵਿੱਚ ਬਦਲ ਦਿੱਤੀ ਗਈ।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ';

  @override
  String get createAccountTitle => 'ਖਾਤਾ ਬਣਾਓ';

  @override
  String get signInSubtitle => 'ਆਪਣਾ ਨਿੱਜੀ ਪਰਿਵਾਰਕ ਰੁੱਖ ਵੇਖਣ ਲਈ ਸਾਈਨ ਇਨ ਕਰੋ।';

  @override
  String get registerSubtitle =>
      'ਕੁਝ ਸਕਿੰਟਾਂ ਵਿੱਚ ਆਪਣਾ ਪਰਿਵਾਰਕ ਰੁੱਖ ਸ਼ੁਰੂ ਕਰੋ ਜਾਂ ਸ਼ਾਮਲ ਹੋਵੋ।';

  @override
  String get emailLabel => 'ਈਮੇਲ';

  @override
  String get passwordLabel => 'ਪਾਸਵਰਡ';

  @override
  String get confirmPasswordLabel => 'ਪਾਸਵਰਡ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get showPassword => 'ਪਾਸਵਰਡ ਦਿਖਾਓ';

  @override
  String get hidePassword => 'ਪਾਸਵਰਡ ਲੁਕਾਓ';

  @override
  String get showConfirmPassword => 'ਪੁਸ਼ਟੀ ਪਾਸਵਰਡ ਦਿਖਾਓ';

  @override
  String get hideConfirmPassword => 'ਪੁਸ਼ਟੀ ਪਾਸਵਰਡ ਲੁਕਾਓ';

  @override
  String get signInButton => 'ਸਾਈਨ ਇਨ';

  @override
  String get createAccountButton => 'ਖਾਤਾ ਬਣਾਓ';

  @override
  String get dontHaveAccount => 'ਖਾਤਾ ਨਹੀਂ ਹੈ? ';

  @override
  String get createOneAction => 'ਨਵਾਂ ਬਣਾਓ';

  @override
  String get alreadyHaveAccount => 'ਪਹਿਲਾਂ ਹੀ ਖਾਤਾ ਹੈ? ';

  @override
  String get invalidEmailError => 'ਇੱਕ ਵੈਧ ਈਮੇਲ ਪਤਾ ਦਰਜ ਕਰੋ।';

  @override
  String get passwordRequiredError => 'ਪਾਸਵਰਡ ਲੋੜੀਂਦਾ ਹੈ।';

  @override
  String get passwordLengthError =>
      'ਪਾਸਵਰਡ ਘੱਟੋ-ਘੱਟ 6 ਅੱਖਰਾਂ ਦਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get passwordsMismatchError => 'ਪਾਸਵਰਡ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ।';

  @override
  String get sessionExpired =>
      'ਤੁਹਾਡਾ ਸੈਸ਼ਨ ਖਤਮ ਹੋ ਗਿਆ ਹੈ। ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਸਾਈਨ ਇਨ ਕਰੋ।';

  @override
  String get serverNotReady => 'ਸਰਵਰ ਅਜੇ ਤਿਆਰ ਨਹੀਂ ਹੈ।';

  @override
  String get familyTreeLogoLabel => 'ਪਰਿਵਾਰਕ ਰੁੱਖ ਲੋਗੋ';

  @override
  String get familyIllustrationLabel => 'ਪਰਿਵਾਰਕ ਰੁੱਖ ਚਿੱਤਰ';

  @override
  String get joinRequestsTooltip => 'ਸ਼ਾਮਲ ਹੋਣ ਦੀਆਂ ਬੇਨਤੀਆਂ';

  @override
  String get addRelative => 'ਰਿਸ਼ਤੇਦਾਰ ਜੋੜੋ';

  @override
  String get noFamilyMembersYet => 'ਅਜੇ ਕੋਈ ਪਰਿਵਾਰਕ ਮੈਂਬਰ ਨਹੀਂ';

  @override
  String get vanshavaliSubtitle => 'ਪੀੜ੍ਹੀ-ਦਰ-ਪੀੜ੍ਹੀ ਪਰਿਵਾਰਕ ਇਤਿਹਾਸ';

  @override
  String get familyDetailsTitle => 'ਪਰਿਵਾਰ ਦੇ ਵੇਰਵੇ';

  @override
  String get familyField => 'ਪਰਿਵਾਰ';

  @override
  String get familyVanshavali => 'ਪਰਿਵਾਰਕ ਵੰਸ਼ਾਵਲੀ';

  @override
  String get kulSurname => 'ਕੁਲ / ਗੋਤ';

  @override
  String get gotra => 'ਗੋਤਰ';

  @override
  String get nativeVillage => 'ਮੂਲ ਪਿੰਡ';

  @override
  String get printSavePdf => 'ਪ੍ਰਿੰਟ / PDF ਸੰਭਾਲੋ';

  @override
  String get preparingPdf => 'ਤਿਆਰ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String get editDetails => 'ਵੇਰਵੇ ਸੋਧੋ';

  @override
  String get printFailed => 'ਵੰਸ਼ਾਵਲੀ ਪ੍ਰਿੰਟ ਨਹੀਂ ਹੋ ਸਕੀ।';

  @override
  String get familyMembersTitle => 'ਪਰਿਵਾਰ ਦੇ ਮੈਂਬਰ';

  @override
  String get familyMembersSubtitle => 'ਤੁਹਾਡੇ ਪਰਿਵਾਰ ਦੇ ਸਾਰੇ ਮੈਂਬਰ';

  @override
  String get searchMembersHint => 'ਨਾਮ, ਰਿਸ਼ਤੇ ਜਾਂ ਥਾਂ ਰਾਹੀਂ ਖੋਜੋ';

  @override
  String get clearSearch => 'ਖੋਜ ਸਾਫ਼ ਕਰੋ';

  @override
  String get filterMembers => 'ਮੈਂਬਰ ਫਿਲਟਰ ਕਰੋ';

  @override
  String get showAll => 'ਸਾਰੇ ਦਿਖਾਓ';

  @override
  String get noMatchingMembers => 'ਕੋਈ ਮਿਲਦਾ ਪਰਿਵਾਰਕ ਮੈਂਬਰ ਨਹੀਂ।';

  @override
  String get allMembers => 'ਸਾਰੇ ਮੈਂਬਰ';

  @override
  String get generationHeading => 'ਪੀੜ੍ਹੀ';

  @override
  String get genderHeading => 'ਲਿੰਗ';

  @override
  String get relationshipHeading => 'ਰਿਸ਼ਤਾ';

  @override
  String get personNoLongerInTree => 'ਇਹ ਵਿਅਕਤੀ ਹੁਣ ਤੁਹਾਡੇ ਰੁੱਖ ਵਿੱਚ ਨਹੀਂ ਹੈ।';

  @override
  String get deletePersonTitle => 'ਵਿਅਕਤੀ ਨੂੰ ਹਟਾਉਣਾ ਹੈ?';

  @override
  String deletePersonBody(String name) {
    return '$name ਨੂੰ ਹਟਾਉਣਾ ਅਤੇ ਉਹਨਾਂ ਦੇ ਸਾਰੇ ਲਿੰਕ ਮਿਟਾਉਣੇ ਹਨ?';
  }

  @override
  String personDeleted(String name) {
    return '$name ਨੂੰ ਹਟਾ ਦਿੱਤਾ ਗਿਆ।';
  }

  @override
  String get editProfileDetails => 'ਪ੍ਰੋਫਾਈਲ ਵੇਰਵੇ ਸੋਧੋ';

  @override
  String get quickAddRelative => 'ਤੁਰੰਤ ਰਿਸ਼ਤੇਦਾਰ ਜੋੜੋ';

  @override
  String quickAddRelation(String relation) {
    return '$relation ਜੋੜੋ';
  }

  @override
  String get profileInformation => 'ਪ੍ਰੋਫਾਈਲ ਜਾਣਕਾਰੀ';

  @override
  String get parents => 'ਮਾਪੇ';

  @override
  String get spouses => 'ਜੀਵਨਸਾਥੀ';

  @override
  String get children => 'ਬੱਚੇ';

  @override
  String get siblings => 'ਭੈਣ-ਭਰਾ';

  @override
  String get readOnlyRecordNote =>
      'ਸਿਰਫ਼ ਉਹੀ ਮੈਂਬਰ ਇਸ ਰਿਕਾਰਡ ਨੂੰ ਸੋਧ ਸਕਦਾ ਹੈ ਜਿਸਨੇ ਇਸਨੂੰ ਜੋੜਿਆ ਜਾਂ ਦਾਅਵਾ ਕੀਤਾ ਹੈ।';

  @override
  String get born => 'ਜਨਮ';

  @override
  String get dateOfBirth => 'ਜਨਮ ਮਿਤੀ';

  @override
  String get birthplace => 'ਜਨਮ ਸਥਾਨ';

  @override
  String get marriageDate => 'ਵਿਆਹ ਦੀ ਮਿਤੀ';

  @override
  String get married => 'ਵਿਆਹ';

  @override
  String get deathDate => 'ਮੌਤ ਦੀ ਮਿਤੀ';

  @override
  String get died => 'ਦੇਹਾਂਤ';

  @override
  String get currentPlace => 'ਮੌਜੂਦਾ ਥਾਂ';

  @override
  String get livesIn => 'ਰਹਿੰਦਾ ਹੈ';

  @override
  String get maidenName => 'ਪੇਕੇ ਦਾ ਨਾਮ';

  @override
  String get parentsVillage => 'ਮਾਪਿਆਂ ਦਾ ਪਿੰਡ';

  @override
  String get spouseCountLabel => 'ਜੀਵਨਸਾਥੀ';

  @override
  String get notes => 'ਨੋਟਸ';

  @override
  String get son => 'ਪੁੱਤਰ';

  @override
  String get daughter => 'ਧੀ';

  @override
  String get child => 'ਬੱਚਾ';

  @override
  String get brother => 'ਭਰਾ';

  @override
  String get sister => 'ਭੈਣ';

  @override
  String get sibling => 'ਭੈਣ/ਭਰਾ';

  @override
  String get spouse => 'ਜੀਵਨਸਾਥੀ';

  @override
  String get father => 'ਪਿਤਾ';

  @override
  String get mother => 'ਮਾਤਾ';

  @override
  String get relativeDefault => 'ਰਿਸ਼ਤੇਦਾਰ';

  @override
  String get genderUnspecified => 'ਨਿਰਧਾਰਤ ਨਹੀਂ';

  @override
  String get genderFemale => 'ਔਰਤ';

  @override
  String get genderMale => 'ਮਰਦ';

  @override
  String get genderOther => 'ਹੋਰ';

  @override
  String get parentBiological => 'ਜੈਵਿਕ';

  @override
  String get parentAdoptive => 'ਗੋਦ ਲਿਆ';

  @override
  String get parentStep => 'ਮਤਰੇਆ';

  @override
  String get addRelativeSubtitle => 'ਆਪਣੇ ਪਰਿਵਾਰਕ ਰੁੱਖ ਵਿੱਚ ਮੈਂਬਰ ਜੋੜੋ';

  @override
  String get relativeOf => 'ਕਿਸਦਾ ਰਿਸ਼ਤੇਦਾਰ';

  @override
  String get choosePersonError => 'ਇੱਕ ਵਿਅਕਤੀ ਚੁਣੋ।';

  @override
  String get selectRelationship => 'ਰਿਸ਼ਤਾ ਚੁਣੋ';

  @override
  String missingParentWarning(String name) {
    return '$name ਦੇ ਮਾਪੇ ਅਜੇ ਦਰਜ ਨਹੀਂ ਹਨ। ਭੈਣ-ਭਰਾ ਜੋੜਨ ਲਈ ਪਹਿਲਾਂ ਪਿਤਾ ਜਾਂ ਮਾਤਾ ਜੋੜੋ।';
  }

  @override
  String get thisPerson => 'ਇਹ ਵਿਅਕਤੀ';

  @override
  String get parentLinkType => 'ਮਾਪੇ ਲਿੰਕ ਕਿਸਮ';

  @override
  String get profileDetails => 'ਪ੍ਰੋਫਾਈਲ ਵੇਰਵੇ';

  @override
  String get linkExistingMember =>
      'ਰੁੱਖ ਵਿੱਚ ਪਹਿਲਾਂ ਤੋਂ ਮੌਜੂਦ ਕਿਸੇ ਵਿਅਕਤੀ ਨੂੰ ਜੋੜੋ';

  @override
  String get personLabel => 'ਵਿਅਕਤੀ';

  @override
  String get additionalVanshavaliDetails => 'ਵਾਧੂ ਵੰਸ਼ਾਵਲੀ ਵੇਰਵੇ';

  @override
  String get relativeSaved => 'ਰਿਸ਼ਤੇਦਾਰ ਸੰਭਾਲਿਆ ਗਿਆ।';

  @override
  String get possibleDuplicate => 'ਸੰਭਾਵੀ ਡੁਪਲੀਕੇਟ';

  @override
  String get duplicateExistsMsg =>
      'ਤੁਹਾਡੇ ਰੁੱਖ ਵਿੱਚ ਇਸ ਨਾਮ ਦਾ ਵਿਅਕਤੀ ਪਹਿਲਾਂ ਹੀ ਹੈ।';

  @override
  String get useAction => 'ਵਰਤੋ';

  @override
  String get createNewAnyway => 'ਫਿਰ ਵੀ ਨਵਾਂ ਬਣਾਓ';

  @override
  String get fullNameRequired => 'ਪੂਰਾ ਨਾਮ *';

  @override
  String get nameRequiredError => 'ਨਾਮ ਲੋੜੀਂਦਾ ਹੈ।';

  @override
  String clearField(String label) {
    return '$label ਸਾਫ਼ ਕਰੋ';
  }

  @override
  String editPersonTitle(String name) {
    return '$name ਸੋਧੋ';
  }

  @override
  String get changesSaved => 'ਤਬਦੀਲੀਆਂ ਸੰਭਾਲੀਆਂ ਗਈਆਂ।';

  @override
  String get familyDetailsSaved => 'ਪਰਿਵਾਰ ਦੇ ਵੇਰਵੇ ਸੰਭਾਲੇ ਗਏ।';

  @override
  String get vanshavaliTitleField => 'ਵੰਸ਼ਾਵਲੀ ਸਿਰਲੇਖ';

  @override
  String get district => 'ਜ਼ਿਲ੍ਹਾ';

  @override
  String get taluka => 'ਤਹਿਸੀਲ';

  @override
  String get nativeVillageHelper => 'ਸੂਚੀ ਵਿੱਚੋਂ ਚੁਣੋ ਜਾਂ ਹੋਰ ਪਿੰਡ ਲਿਖੋ';

  @override
  String get joinRequestsTitle => 'ਸ਼ਾਮਲ ਹੋਣ ਦੀਆਂ ਬੇਨਤੀਆਂ';

  @override
  String get noPendingRequests => 'ਕੋਈ ਬਕਾਇਆ ਬੇਨਤੀ ਨਹੀਂ।';

  @override
  String wantsToJoinTree(String name) {
    return '$name ਵਜੋਂ ਤੁਹਾਡੇ ਰੁੱਖ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣਾ ਚਾਹੁੰਦੇ ਹਨ';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ਦੇ ਰਿਕਾਰਡ ਤੇ ਦਾਅਵਾ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹਨ';
  }

  @override
  String sentOnDate(String date) {
    return '$date ਨੂੰ ਭੇਜਿਆ';
  }

  @override
  String get reject => 'ਅਸਵੀਕਾਰ ਕਰੋ';

  @override
  String get approve => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get requestRejected => 'ਬੇਨਤੀ ਰੱਦ ਕੀਤੀ।';

  @override
  String get requestApproved => 'ਬੇਨਤੀ ਮਨਜ਼ੂਰ ਕੀਤੀ।';

  @override
  String get waitingForApproval => 'ਮਨਜ਼ੂਰੀ ਦੀ ਉਡੀਕ';

  @override
  String get vanshavaliSetup => 'ਵੰਸ਼ਾਵਲੀ ਸੈੱਟਅੱਪ';

  @override
  String get pendingApprovalMessage =>
      'ਸਾਂਝੀ ਵੰਸ਼ਾਵਲੀ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣ ਦੀ ਤੁਹਾਡੀ ਬੇਨਤੀ ਭੇਜ ਦਿੱਤੀ ਗਈ ਹੈ। ਮਨਜ਼ੂਰੀ ਤੱਕ ਮੈਂਬਰਾਂ ਦੇ ਨਾਮ ਜਾਂ ਰੁੱਖ ਡੇਟਾ ਨਹੀਂ ਦਿਸਣਗੇ।';

  @override
  String get checkApprovalStatus => 'ਮਨਜ਼ੂਰੀ ਸਥਿਤੀ ਜਾਂਚੋ';

  @override
  String get aboutYou => 'ਤੁਹਾਡੇ ਬਾਰੇ';

  @override
  String get identifyFamilyChain => 'ਆਪਣੀ ਪਰਿਵਾਰਕ ਲੜੀ ਪਛਾਣੋ';

  @override
  String get identifyFamilyChainHint =>
      'ਜੇ ਕਿਸੇ ਪਰਿਵਾਰਕ ਮੈਂਬਰ ਨੇ ਤੁਹਾਨੂੰ ਪਹਿਲਾਂ ਹੀ ਜੋੜਿਆ ਹੈ, ਤਾਂ ਪਿਤਾ ਦਾ ਨਾਮ ਜਾਂ ਜਨਮ ਮਿਤੀ ਤੁਹਾਨੂੰ ਲੱਭਣ ਵਿੱਚ ਮਦਦ ਕਰਦੀ ਹੈ।';

  @override
  String get fathersName => 'ਪਿਤਾ ਦਾ ਨਾਮ';

  @override
  String get familyOrigin => 'ਪਰਿਵਾਰਕ ਮੂਲ';

  @override
  String get isThisYou => 'ਕੀ ਇਹ ਤੁਸੀਂ ਹੋ?';

  @override
  String get matchingRecordsFound =>
      'ਮੌਜੂਦਾ ਵੰਸ਼ਾਵਲੀ ਵਿੱਚ ਮਿਲਦੇ ਰਿਕਾਰਡ ਮਿਲੇ ਹਨ। ਸ਼ਾਮਲ ਹੋਣ ਦੀ ਬੇਨਤੀ ਭੇਜਣ ਲਈ ਪੁਸ਼ਟੀ ਕਰੋ।';

  @override
  String fatherValue(String name) {
    return 'ਪਿਤਾ: $name';
  }

  @override
  String kulValue(String kul) {
    return 'ਕੁਲ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ਗੋਤਰ: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ਪਿੰਡ: $village';
  }

  @override
  String get yesThisIsMe => 'ਹਾਂ, ਇਹ ਮੈਂ ਹਾਂ';

  @override
  String get searchByVillage => 'ਪਿੰਡ ਰਾਹੀਂ ਖੋਜੋ';

  @override
  String get searchVanshavaliByVillage => 'ਪਿੰਡ ਅਨੁਸਾਰ ਵੰਸ਼ਾਵਲੀ ਖੋਜੋ';

  @override
  String get matchingFamilies => 'ਮਿਲਦੇ ਪਰਿਵਾਰ';

  @override
  String get noMatchingVanshavali =>
      'ਇਸ ਪਿੰਡ ਜਾਂ ਨੇੜੇ ਕੋਈ ਮਿਲਦੀ ਵੰਸ਼ਾਵਲੀ ਨਹੀਂ ਮਿਲੀ।';

  @override
  String get nearbyFamilies => 'ਸਹੀ ਮੇਲ ਨਹੀਂ ਮਿਲਿਆ। ਨੇੜਲੇ ਪਿੰਡਾਂ ਦੇ ਪਰਿਵਾਰ:';

  @override
  String familyNamedKul(String kul) {
    return '$kul ਪਰਿਵਾਰ';
  }

  @override
  String generationsCount(int count) {
    return 'ਪੀੜ੍ਹੀਆਂ: $count';
  }

  @override
  String get requestToJoin => 'ਸ਼ਾਮਲ ਹੋਣ ਦੀ ਬੇਨਤੀ ਕਰੋ';

  @override
  String get startNewVanshavali => 'ਨਵੀਂ ਵੰਸ਼ਾਵਲੀ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get originalNameLabel => 'ਮੂਲ ਨਾਮ';

  @override
  String localizedSpellingLabel(String language) {
    return '$language ਵਿੱਚ ਸਪੈਲਿੰਗ';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language ਸਪੈਲਿੰਗ ਸੋਧੋ';
  }

  @override
  String get localizedSpellingHelper =>
      'ਆਟੋ-ਲਿਪੀਅੰਤਰਿਤ। ਜੇ ਪਰਿਵਾਰ ਵਿੱਚ ਵੱਖਰੀ ਸਪੈਲਿੰਗ ਵਰਤੀ ਜਾਂਦੀ ਹੈ ਤਾਂ ਬਦਲੋ।';

  @override
  String get resetToAuto => 'ਆਟੋ \'ਤੇ ਰੀਸੈਟ ਕਰੋ';

  @override
  String get spellingSaved => 'ਖੇਤਰੀ ਸਪੈਲਿੰਗ ਸੰਭਾਲੀ ਗਈ।';

  @override
  String get choosePdfFormat => 'ਵੰਸ਼ਾਵਲੀ PDF ਫਾਰਮੈਟ ਚੁਣੋ';

  @override
  String get pdfCardLayout => 'ਕਾਰਡ ਲੇਆਉਟ';

  @override
  String get pdfCardLayoutDesc => 'ਪਰਿਵਾਰਕ ਵੇਰਵਿਆਂ ਸਮੇਤ ਪੀੜ੍ਹੀ ਕਾਰਡ';

  @override
  String get pdfLineByLine => 'ਲਾਈਨ-ਦਰ-ਲਾਈਨ';

  @override
  String get pdfLineByLineDesc => 'ਰਵਾਇਤੀ ਕਾਲਕ੍ਰਮ ਪੀੜ੍ਹੀ ਸੂਚੀ';

  @override
  String get pdfLetterhead => 'ਲੈਟਰਹੈੱਡ';

  @override
  String get pdfLetterheadDesc => 'ਰਸਮੀ ਪਰਿਵਾਰਕ ਵਿਰਾਸਤ ਸਿਰਲੇਖ';

  @override
  String get pdfTreeDiagram => 'ਰੁੱਖ ਚਿੱਤਰ';

  @override
  String get pdfTreeDiagramDesc => 'ਦ੍ਰਿਸ਼ ਪੁਰਖਿਆਂ ਦੀ ਵੰਸ਼ਾਵਲੀ';

  @override
  String get previewPrintSavePdf => 'ਪੂਰਵ-ਝਲਕ / ਪ੍ਰਿੰਟ / ਸੰਭਾਲੋ';

  @override
  String get sharePdf => 'PDF ਸਾਂਝਾ ਕਰੋ';

  @override
  String get printSaveVanshavaliTitle => 'ਪ੍ਰਿੰਟ / ਸੰਭਾਲੋ ਵੰਸ਼ਾਵਲੀ';

  @override
  String get choosePrintFormat => 'ਪ੍ਰਿੰਟ ਫਾਰਮੈਟ ਚੁਣੋ';

  @override
  String get choosePrintFormatSubtitle =>
      'ਚੁਣੋ ਕਿ ਤੁਸੀਂ ਆਪਣੀ ਵੰਸ਼ਾਵਲੀ ਕਿਵੇਂ ਬਣਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ।';

  @override
  String get printOptionsTitle => 'ਪ੍ਰਿੰਟ ਵਿਕਲਪ';

  @override
  String get colorModeColor => 'ਰੰਗੀਨ';

  @override
  String get colorModeBlackAndWhite => 'ਬਲੈਕ ਐਂਡ ਵ੍ਹਾਈਟ';

  @override
  String get colorModeGrayscale => 'ਗ੍ਰੇਸਕੇਲ';

  @override
  String get pdfCardPortraitTitle => 'ਕਾਰਡ ਲੇਆਉਟ (ਪੋਰਟ੍ਰੇਟ)';

  @override
  String get previewButton => 'ਪੂਰਵ-ਝਲਕ';

  @override
  String get generatePdfButton => 'PDF ਬਣਾਓ';

  @override
  String get savePdfAction => 'PDF ਸੰਭਾਲੋ';

  @override
  String get printAction => 'ਪ੍ਰਿੰਟ';

  @override
  String get shareAction => 'ਸਾਂਝਾ ਕਰੋ';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path \'ਤੇ ਸੰਭਾਲੀ ਗਈ';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'ਪੰਨਾ $page / $total';
  }

  @override
  String get serialNoShort => 'ਲੜੀ.';

  @override
  String get tableRelationCol => 'ਰਿਸ਼ਤਾ';

  @override
  String get occupationLabel => 'ਕਿੱਤਾ';

  @override
  String get uploadPhoto => 'ਫ਼ੋਟੋ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get chooseFromGalleryOrCamera => 'ਗੈਲਰੀ ਜਾਂ ਕੈਮਰੇ ਵਿੱਚੋਂ ਚੁਣੋ';

  @override
  String get camera => 'ਕੈਮਰਾ';

  @override
  String get gallery => 'ਗੈਲਰੀ';

  @override
  String get changePhoto => 'ਫ਼ੋਟੋ ਬਦਲੋ';

  @override
  String get removePhoto => 'ਫ਼ੋਟੋ ਹਟਾਓ';

  @override
  String get removePhotoTitle => 'ਫ਼ੋਟੋ ਹਟਾਉਣੀ ਹੈ?';

  @override
  String get removePhotoBody =>
      'ਇਸ ਨਾਲ ਅੱਪਲੋਡ ਕੀਤੀ ਫ਼ੋਟੋ ਹਟ ਜਾਵੇਗੀ ਅਤੇ ਸ਼ੁਰੂਆਤੀ ਅੱਖਰ ਦਿਸਣਗੇ।';

  @override
  String get photoUpdated => 'ਫ਼ੋਟੋ ਅੱਪਡੇਟ ਹੋ ਗਈ।';

  @override
  String get photoRemoved => 'ਫ਼ੋਟੋ ਹਟਾ ਦਿੱਤੀ ਗਈ।';

  @override
  String get photoUploadFailed =>
      'ਫ਼ੋਟੋ ਅੱਪਲੋਡ ਅਸਫਲ ਰਿਹਾ। ਮੈਂਬਰ ਦੇ ਵੇਰਵੇ ਸੁਰੱਖਿਅਤ ਹਨ—ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get retryPhotoUpload => 'ਫ਼ੋਟੋ ਦੁਬਾਰਾ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get cropPhoto => 'ਫ਼ੋਟੋ ਕ੍ਰੌਪ ਕਰੋ';

  @override
  String get saveMember => 'ਮੈਂਬਰ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String get personalDetails => 'ਨਿੱਜੀ ਵੇਰਵੇ';

  @override
  String get relationshipDetails => 'ਰਿਸ਼ਤੇ ਦੇ ਵੇਰਵੇ';

  @override
  String get photoPickFailed => 'ਚੁਣੀ ਗਈ ਤਸਵੀਰ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ।';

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
