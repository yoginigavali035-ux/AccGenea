// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Assamese (`as`).
class AppLocalizationsAs extends AppLocalizations {
  AppLocalizationsAs([String locale = 'as']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ৰুটছ এণ্ড ব্ৰাঞ্চেছ';

  @override
  String get familyTree => 'পৰিয়াল বৃক্ষ';

  @override
  String get vanshavali => 'বংশাৱলী';

  @override
  String get treeTab => 'বৃক্ষ';

  @override
  String get listTab => 'তালিকা';

  @override
  String get cancel => 'বাতিল';

  @override
  String get close => 'বন্ধ কৰক';

  @override
  String get save => 'সংৰক্ষণ';

  @override
  String get saveChanges => 'সলনি সংৰক্ষণ';

  @override
  String get saveDetails => 'বিৱৰণ সংৰক্ষণ';

  @override
  String get saving => 'সংৰক্ষণ হৈ আছে...';

  @override
  String get delete => 'মচক';

  @override
  String get edit => 'সম্পাদনা';

  @override
  String get retry => 'পুনৰ চেষ্টা';

  @override
  String get tryAgain => 'আকৌ চেষ্টা কৰক';

  @override
  String get refresh => 'সতেজ কৰক';

  @override
  String get back => 'পিছলৈ';

  @override
  String get search => 'সন্ধান';

  @override
  String get continueLabel => 'আগবাঢ়ক';

  @override
  String get unknown => 'অজ্ঞাত';

  @override
  String get none => 'কোনো নহয়';

  @override
  String get noneRecorded => 'কোনো তথ্য লিপিবদ্ধ নাই।';

  @override
  String get notSelected => 'বাছনি কৰা নাই';

  @override
  String get youBadge => 'আপুনি';

  @override
  String get unlinked => 'সংযোগহীন';

  @override
  String get unlinkedMembers => 'সংযোগহীন সদস্য';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সদস্য',
      one: '1 সদস্য',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ৰ ভিতৰত $shown সদস্য';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সদস্য দেখুৱাওক',
      one: '1 সদস্য দেখুৱাওক',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'প্ৰজন্ম $n';
  }

  @override
  String genShort(int n) {
    return 'প্ৰজন্ম $n';
  }

  @override
  String allCount(int count) {
    return 'সকলো ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'প্ৰজন্ম $n ($count)';
  }

  @override
  String get generationOldest => 'প্ৰজন্ম 1 — আটাইতকৈ পুৰণি জনা পূৰ্বপুৰুষ';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সন্তান',
      one: '1 সন্তান',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names-ৰ সন্তান';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents-ৰ $count সন্তান',
      one: '$parents-ৰ 1 সন্তান',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'পিতৃ-মাতৃ লিপিবদ্ধ নাই';

  @override
  String parentsLabel(String names) {
    return 'পিতৃ-মাতৃ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'জীৱনসংগী: $names';
  }

  @override
  String get marriedTo => 'বিবাহিত';

  @override
  String get accountAndOptions => 'একাউণ্ট আৰু বিকল্প';

  @override
  String get myProfile => 'মোৰ প্ৰ\'ফাইল';

  @override
  String get editFamilyDetails => 'পৰিয়ালৰ বিৱৰণ সম্পাদনা';

  @override
  String get language => 'ভাষা';

  @override
  String get signOut => 'ছাইন আউট';

  @override
  String get signOutConfirmTitle => 'ছাইন আউট কৰিবনে?';

  @override
  String get signOutConfirmBody =>
      'আপুনি নিশ্চিতভাৱে আপোনাৰ একাউণ্টৰ পৰা ছাইন আউট কৰিব বিচাৰেনে?';

  @override
  String get chooseLanguage => 'ভাষা বাছনি কৰক';

  @override
  String get selectPreferredLanguage => 'আপোনাৰ পচন্দৰ ভাষা বাছনি কৰক।';

  @override
  String get searchLanguageHint => 'ভাষা বিচাৰক';

  @override
  String get noMatchingLanguages => 'মিল থকা ভাষা পোৱা নগ\'ল।';

  @override
  String get applyLanguage => 'ভাষা প্ৰয়োগ কৰক';

  @override
  String languageApplied(String language) {
    return 'ভাষা $language-লৈ সলনি কৰা হ\'ল।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'পুনৰ স্বাগতম';

  @override
  String get createAccountTitle => 'একাউণ্ট সৃষ্টি কৰক';

  @override
  String get signInSubtitle =>
      'আপোনাৰ ব্যক্তিগত পৰিয়াল বৃক্ষ চাবলৈ ছাইন ইন কৰক।';

  @override
  String get registerSubtitle =>
      'কিছু ছেকেণ্ডতে আপোনাৰ পৰিয়াল বৃক্ষ আৰম্ভ বা যোগ দিয়ক।';

  @override
  String get emailLabel => 'ইমেইল';

  @override
  String get passwordLabel => 'পাছৱৰ্ড';

  @override
  String get confirmPasswordLabel => 'পাছৱৰ্ড নিশ্চিত কৰক';

  @override
  String get showPassword => 'পাছৱৰ্ড দেখুৱাওক';

  @override
  String get hidePassword => 'পাছৱৰ্ড লুকুৱাওক';

  @override
  String get showConfirmPassword => 'নিশ্চিত পাছৱৰ্ড দেখুৱাওক';

  @override
  String get hideConfirmPassword => 'নিশ্চিত পাছৱৰ্ড লুকুৱাওক';

  @override
  String get signInButton => 'ছাইন ইন';

  @override
  String get createAccountButton => 'একাউণ্ট সৃষ্টি কৰক';

  @override
  String get dontHaveAccount => 'একাউণ্ট নাই নেকি? ';

  @override
  String get createOneAction => 'নতুন বনাওক';

  @override
  String get alreadyHaveAccount => 'আগতেই একাউণ্ট আছে নেকি? ';

  @override
  String get invalidEmailError => 'বৈধ ইমেইল ঠিকনা দিয়ক।';

  @override
  String get passwordRequiredError => 'পাছৱৰ্ড প্ৰয়োজনীয়।';

  @override
  String get passwordLengthError => 'পাছৱৰ্ড কমেও 6 টা আখৰৰ হ\'ব লাগিব।';

  @override
  String get passwordsMismatchError => 'পাছৱৰ্ড মিলা নাই।';

  @override
  String get sessionExpired =>
      'আপোনাৰ অধিবেশন শেষ হৈছে। অনুগ্ৰহ কৰি আকৌ ছাইন ইন কৰক।';

  @override
  String get serverNotReady => 'চাৰ্ভাৰ এতিয়াও সাজু নহয়।';

  @override
  String get familyTreeLogoLabel => 'পৰিয়াল বৃক্ষ ল\'গ\'';

  @override
  String get familyIllustrationLabel => 'পৰিয়াল বৃক্ষ চিত্ৰ';

  @override
  String get joinRequestsTooltip => 'যোগদানৰ অনুৰোধ';

  @override
  String get addRelative => 'আত্মীয় যোগ কৰক';

  @override
  String get noFamilyMembersYet => 'এতিয়ালৈকে কোনো পৰিয়ালৰ সদস্য নাই';

  @override
  String get vanshavaliSubtitle => 'প্ৰজন্ম অনুসৰি পাৰিবাৰিক ইতিহাস';

  @override
  String get familyDetailsTitle => 'পৰিয়ালৰ বিৱৰণ';

  @override
  String get familyField => 'পৰিয়াল';

  @override
  String get familyVanshavali => 'পাৰিবাৰিক বংশাৱলী';

  @override
  String get kulSurname => 'কুল / উপাধি';

  @override
  String get gotra => 'গোত্ৰ';

  @override
  String get nativeVillage => 'মূল গাঁও';

  @override
  String get printSavePdf => 'প্ৰিণ্ট / PDF সংৰক্ষণ';

  @override
  String get preparingPdf => 'প্ৰস্তুত হৈ আছে…';

  @override
  String get editDetails => 'বিৱৰণ সম্পাদনা';

  @override
  String get printFailed => 'বংশাৱলী প্ৰিণ্ট কৰিব পৰা নগ\'ল।';

  @override
  String get familyMembersTitle => 'পৰিয়ালৰ সদস্য';

  @override
  String get familyMembersSubtitle => 'আপোনাৰ পৰিয়ালৰ সকলো সদস্য';

  @override
  String get searchMembersHint => 'নাম, সম্পৰ্ক বা ঠাইৰে বিচাৰক';

  @override
  String get clearSearch => 'সন্ধান মচক';

  @override
  String get filterMembers => 'সদস্য ফিল্টাৰ কৰক';

  @override
  String get showAll => 'সকলো দেখুৱাওক';

  @override
  String get noMatchingMembers => 'মিল থকা সদস্য পোৱা নগ\'ল।';

  @override
  String get allMembers => 'সকলো সদস্য';

  @override
  String get generationHeading => 'প্ৰজন্ম';

  @override
  String get genderHeading => 'লিংগ';

  @override
  String get relationshipHeading => 'সম্পৰ্ক';

  @override
  String get personNoLongerInTree => 'এই ব্যক্তিজন এতিয়া আপোনাৰ বৃক্ষত নাই।';

  @override
  String get deletePersonTitle => 'ব্যক্তিক মচিবনে?';

  @override
  String deletePersonBody(String name) {
    return '$name-ক মচিব আৰু সকলো সংযোগ আঁতৰাবনে?';
  }

  @override
  String personDeleted(String name) {
    return '$name-ক মচি পেলোৱা হ\'ল।';
  }

  @override
  String get editProfileDetails => 'প্ৰ\'ফাইল বিৱৰণ সম্পাদনা';

  @override
  String get quickAddRelative => 'দ্ৰুত আত্মীয় যোগ';

  @override
  String quickAddRelation(String relation) {
    return '$relation যোগ কৰক';
  }

  @override
  String get profileInformation => 'প্ৰ\'ফাইল তথ্য';

  @override
  String get parents => 'পিতৃ-মাতৃ';

  @override
  String get spouses => 'জীৱনসংগী';

  @override
  String get children => 'সন্তান';

  @override
  String get siblings => 'ভাই-ভনী';

  @override
  String get readOnlyRecordNote =>
      'কেৱল এই তথ্য যোগ বা দাবী কৰা সদস্যইহে ইয়াক সম্পাদনা কৰিব পাৰে।';

  @override
  String get born => 'জন্ম';

  @override
  String get dateOfBirth => 'জন্ম তাৰিখ';

  @override
  String get birthplace => 'জন্মস্থান';

  @override
  String get marriageDate => 'বিবাহ তাৰিখ';

  @override
  String get married => 'বিবাহিত';

  @override
  String get deathDate => 'মৃত্যু তাৰিখ';

  @override
  String get died => 'মৃত্যু';

  @override
  String get currentPlace => 'বৰ্তমান ঠাই';

  @override
  String get livesIn => 'বাসস্থান';

  @override
  String get maidenName => 'পিতৃগৃহৰ নাম';

  @override
  String get parentsVillage => 'পিতৃ-মাতৃৰ গাঁও';

  @override
  String get spouseCountLabel => 'জীৱনসংগী';

  @override
  String get notes => 'টোকা';

  @override
  String get son => 'পুত্ৰ';

  @override
  String get daughter => 'কন্যা';

  @override
  String get child => 'সন্তান';

  @override
  String get brother => 'ভাই/ককাই';

  @override
  String get sister => 'ভনী/বাই';

  @override
  String get sibling => 'ভাই-ভনী';

  @override
  String get spouse => 'জীৱনসংগী';

  @override
  String get father => 'পিতা';

  @override
  String get mother => 'মাতা';

  @override
  String get relativeDefault => 'আত্মীয়';

  @override
  String get genderUnspecified => 'উল্লেখ নাই';

  @override
  String get genderFemale => 'মহিলা';

  @override
  String get genderMale => 'পুৰুষ';

  @override
  String get genderOther => 'অন্য';

  @override
  String get parentBiological => 'জৈৱিক';

  @override
  String get parentAdoptive => 'তোলনীয়া';

  @override
  String get parentStep => 'সতীয়া';

  @override
  String get addRelativeSubtitle => 'আপোনাৰ পৰিয়াল বৃক্ষত সদস্য সংযোগ কৰক';

  @override
  String get relativeOf => 'কাৰ আত্মীয়';

  @override
  String get choosePersonError => 'এজন ব্যক্তি বাছনি কৰক।';

  @override
  String get selectRelationship => 'সম্পৰ্ক বাছনি কৰক';

  @override
  String missingParentWarning(String name) {
    return '$name-ৰ পিতৃ-মাতৃ লিপিবদ্ধ নাই। ভাই-ভনী যোগ কৰাৰ আগতে পিতা বা মাতা যোগ কৰক।';
  }

  @override
  String get thisPerson => 'এই ব্যক্তি';

  @override
  String get parentLinkType => 'পিতৃ-মাতৃ সংযোগৰ প্ৰকাৰ';

  @override
  String get profileDetails => 'প্ৰ\'ফাইল বিৱৰণ';

  @override
  String get linkExistingMember => 'বৃক্ষত আগৰে পৰা থকা সদস্যক সংযোগ কৰক';

  @override
  String get personLabel => 'ব্যক্তি';

  @override
  String get additionalVanshavaliDetails => 'অতিৰিক্ত বংশাৱলী বিৱৰণ';

  @override
  String get relativeSaved => 'আত্মীয় সংৰক্ষণ কৰা হ\'ল।';

  @override
  String get possibleDuplicate => 'সম্ভাৱ্য দ্বৈত তথ্য';

  @override
  String get duplicateExistsMsg => 'আপোনাৰ বৃক্ষত এই নামৰ ব্যক্তি আগতেই আছে।';

  @override
  String get useAction => 'ব্যৱহাৰ কৰক';

  @override
  String get createNewAnyway => 'তথাপিও নতুন বনাওক';

  @override
  String get fullNameRequired => 'সম্পূৰ্ণ নাম *';

  @override
  String get nameRequiredError => 'নাম প্ৰয়োজনীয়।';

  @override
  String clearField(String label) {
    return '$label মচক';
  }

  @override
  String editPersonTitle(String name) {
    return '$name সম্পাদনা';
  }

  @override
  String get changesSaved => 'সলনি সংৰক্ষণ কৰা হ\'ল।';

  @override
  String get familyDetailsSaved => 'পৰিয়ালৰ বিৱৰণ সংৰক্ষণ কৰা হ\'ল।';

  @override
  String get vanshavaliTitleField => 'বংশাৱলী শিৰোনাম';

  @override
  String get district => 'জিলা';

  @override
  String get taluka => 'তালুকা/মহকুমা';

  @override
  String get nativeVillageHelper => 'তালিকাৰ পৰা বাছক বা আন গাঁও লিখক';

  @override
  String get joinRequestsTitle => 'যোগদানৰ অনুৰোধ';

  @override
  String get noPendingRequests => 'কোনো বাকী অনুৰোধ নাই।';

  @override
  String wantsToJoinTree(String name) {
    return '$name হিচাপে আপোনাৰ বৃক্ষত যোগ দিব বিচাৰে';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name-ৰ তথ্য দাবী কৰিব বিচাৰে';
  }

  @override
  String sentOnDate(String date) {
    return '$date তাৰিখে পঠিওৱা';
  }

  @override
  String get reject => 'অগ্ৰাহ্য';

  @override
  String get approve => 'অনুমোদন';

  @override
  String get requestRejected => 'অনুৰোধ অগ্ৰাহ্য কৰা হ\'ল।';

  @override
  String get requestApproved => 'অনুৰোধ অনুমোদন কৰা হ\'ল।';

  @override
  String get waitingForApproval => 'অনুমোদনৰ বাবে অপেক্ষা';

  @override
  String get vanshavaliSetup => 'বংশাৱলী ছেটআপ';

  @override
  String get pendingApprovalMessage =>
      'আপোনাৰ যোগদানৰ অনুৰোধ পঠিওৱা হৈছে। অনুমোদন নোহোৱালৈকে সদস্যৰ নাম বা তথ্য দেখা নাযাব।';

  @override
  String get checkApprovalStatus => 'অনুমোদনৰ স্থিতি চাওক';

  @override
  String get aboutYou => 'আপোনাৰ বিষয়ে';

  @override
  String get identifyFamilyChain => 'আপোনাৰ পাৰিবাৰিক শৃংখলা চিনাক্ত কৰক';

  @override
  String get identifyFamilyChainHint =>
      'পিতাৰ নাম বা জন্ম তাৰিখে আপোনাক আগতে যোগ দিয়া হৈছে নে নাই বিচাৰিবলৈ সহায় কৰে।';

  @override
  String get fathersName => 'পিতাৰ নাম';

  @override
  String get familyOrigin => 'পাৰিবাৰিক মূল';

  @override
  String get isThisYou => 'এইজন আপুনি নেকি?';

  @override
  String get matchingRecordsFound =>
      'বৰ্তমান বংশাৱলীত মিল থকা তথ্য পোৱা গৈছে। নিশ্চিত কৰক।';

  @override
  String fatherValue(String name) {
    return 'পিতা: $name';
  }

  @override
  String kulValue(String kul) {
    return 'কুল: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'গোত্ৰ: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'গাঁও: $village';
  }

  @override
  String get yesThisIsMe => 'হয়, এইজন মই';

  @override
  String get searchByVillage => 'গাঁও অনুসৰি বিচাৰক';

  @override
  String get searchVanshavaliByVillage => 'গাঁও অনুসৰি বংশাৱলী বিচাৰক';

  @override
  String get matchingFamilies => 'মিল থকা পৰিয়াল';

  @override
  String get noMatchingVanshavali =>
      'এই গাঁও বা ওচৰত মিল থকা বংশাৱলী পোৱা নগ\'ল।';

  @override
  String get nearbyFamilies => 'সঠিক মিল নাই। ওচৰৰ গাঁৱৰ পৰিয়াল:';

  @override
  String familyNamedKul(String kul) {
    return '$kul পৰিয়াল';
  }

  @override
  String generationsCount(int count) {
    return 'প্ৰজন্ম: $count';
  }

  @override
  String get requestToJoin => 'যোগদানৰ অনুৰোধ';

  @override
  String get startNewVanshavali => 'নতুন বংশাৱলী আৰম্ভ কৰক';

  @override
  String get originalNameLabel => 'মূল নাম';

  @override
  String localizedSpellingLabel(String language) {
    return '$languageত বানান';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language বানান সম্পাদনা কৰক';
  }

  @override
  String get localizedSpellingHelper =>
      'স্বয়ংক্ৰিয়ভাৱে লিপ্যন্তৰিত। পৰিয়ালৰ পছন্দ অনুসৰি সলনি কৰক।';

  @override
  String get resetToAuto => 'অটোলৈ ৰিছেট কৰক';

  @override
  String get spellingSaved => 'আঞ্চলিক বানান সংৰক্ষণ কৰা হ\'ল।';

  @override
  String get choosePdfFormat => 'বংশাৱলী PDF ফৰ্মেট বাছনি কৰক';

  @override
  String get pdfCardLayout => 'কাৰ্ড লেআউট';

  @override
  String get pdfCardLayoutDesc => 'পৰিয়ালৰ বিৱৰণসহ প্ৰজন্ম কাৰ্ড';

  @override
  String get pdfLineByLine => 'শাৰী-প্ৰতি-শাৰী';

  @override
  String get pdfLineByLineDesc => 'পৰম্পৰাগত প্ৰজন্ম তালিকা';

  @override
  String get pdfLetterhead => 'লেটাৰহেড';

  @override
  String get pdfLetterheadDesc => 'আনুষ্ঠানিক পাৰিবাৰিক ঐতিহ্য শীৰ্ষক';

  @override
  String get pdfTreeDiagram => 'বৃক্ষ চিত্ৰ';

  @override
  String get pdfTreeDiagramDesc => 'দৃশ্যমান পূৰ্বপুৰুষৰ বংশাৱলী';

  @override
  String get previewPrintSavePdf => 'পূৰ্বদৰ্শন / প্ৰিণ্ট / সংৰক্ষণ';

  @override
  String get sharePdf => 'PDF শ্বেয়াৰ কৰক';

  @override
  String get printSaveVanshavaliTitle => 'প্ৰিণ্ট / সংৰক্ষণ বংশাৱলী';

  @override
  String get choosePrintFormat => 'প্ৰিণ্ট ফৰ্মেট বাছনি কৰক';

  @override
  String get choosePrintFormatSubtitle =>
      'আপোনাৰ বংশাৱলী কেনেকৈ তৈয়াৰ কৰিব বিচাৰে বাছনি কৰক।';

  @override
  String get printOptionsTitle => 'প্ৰিণ্ট বিকল্প';

  @override
  String get colorModeColor => 'ৰঙীন';

  @override
  String get colorModeBlackAndWhite => 'ক\'লা-বগা';

  @override
  String get colorModeGrayscale => 'গ্ৰেস্কেল';

  @override
  String get pdfCardPortraitTitle => 'কাৰ্ড লেআউট (প\'ৰ্ট্ৰেইট)';

  @override
  String get previewButton => 'পূৰ্বদৰ্শন';

  @override
  String get generatePdfButton => 'PDF তৈয়াৰ কৰক';

  @override
  String get savePdfAction => 'PDF সংৰক্ষণ';

  @override
  String get printAction => 'প্ৰিণ্ট';

  @override
  String get shareAction => 'শ্বেয়াৰ';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $pathত সংৰক্ষণ কৰা হ\'ল';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'পৃষ্ঠা $page / $total';
  }

  @override
  String get serialNoShort => 'ক্ৰমিক';

  @override
  String get tableRelationCol => 'সম্পৰ্ক';

  @override
  String get occupationLabel => 'বৃত্তি';

  @override
  String get uploadPhoto => 'ফটো আপলোড কৰক';

  @override
  String get chooseFromGalleryOrCamera => 'গেলেৰী বা কেমেৰাৰ পৰা বাছনি কৰক';

  @override
  String get camera => 'কেমেৰা';

  @override
  String get gallery => 'গেলেৰী';

  @override
  String get changePhoto => 'ফটো সলনি কৰক';

  @override
  String get removePhoto => 'ফটো আঁতৰাওক';

  @override
  String get removePhotoTitle => 'ফটো আঁতৰাবনে?';

  @override
  String get removePhotoBody => 'ই আপলোড কৰা ফটো আঁতৰাব আৰু আদ্যক্ষৰ দেখুৱাব।';

  @override
  String get photoUpdated => 'ফটো আপডেট হ\'ল।';

  @override
  String get photoRemoved => 'ফটো আঁতৰোৱা হ\'ল।';

  @override
  String get photoUploadFailed =>
      'ফটো আপলোড বিফল হ\'ল। সদস্যৰ তথ্য সংৰক্ষিত হৈছে—পুনৰ চেষ্টা কৰক।';

  @override
  String get retryPhotoUpload => 'পুনৰ আপলোড কৰক';

  @override
  String get cropPhoto => 'ফটো ক্ৰপ কৰক';

  @override
  String get saveMember => 'সদস্য সংৰক্ষণ কৰক';

  @override
  String get personalDetails => 'ব্যক্তিগত বিৱৰণ';

  @override
  String get relationshipDetails => 'সম্পৰ্কৰ বিৱৰণ';

  @override
  String get photoPickFailed => 'নিৰ্বাচিত ছবি লোড কৰিব পৰা নগ\'ল।';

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
