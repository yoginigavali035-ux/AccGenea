// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'রুটস অ্যান্ড ব্রাঞ্চেস';

  @override
  String get familyTree => 'বংশবৃক্ষ';

  @override
  String get vanshavali => 'বংশাবলী';

  @override
  String get treeTab => 'বৃক্ষ';

  @override
  String get listTab => 'তালিকা';

  @override
  String get cancel => 'বাতিল';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get saveChanges => 'পরিবর্তন সংরক্ষণ';

  @override
  String get saveDetails => 'বিবরণ সংরক্ষণ';

  @override
  String get saving => 'সংরক্ষণ হচ্ছে...';

  @override
  String get delete => 'মুছুন';

  @override
  String get edit => 'সম্পাদনা';

  @override
  String get retry => 'আবার চেষ্টা';

  @override
  String get tryAgain => 'পুনরায় চেষ্টা করুন';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get back => 'পিছনে';

  @override
  String get search => 'অনুসন্ধান';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get unknown => 'অজানা';

  @override
  String get none => 'কিছুই না';

  @override
  String get noneRecorded => 'কোনো তথ্য নথিভুক্ত নেই।';

  @override
  String get notSelected => 'নির্বাচিত নয়';

  @override
  String get youBadge => 'আপনি';

  @override
  String get unlinked => 'সংযুক্ত নয়';

  @override
  String get unlinkedMembers => 'অসংযুক্ত সদস্য';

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
    return '$total এর মধ্যে $shown সদস্য';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সদস্য দেখান',
      one: '1 সদস্য দেখান',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'প্রজন্ম $n';
  }

  @override
  String genShort(int n) {
    return 'প্রজন্ম $n';
  }

  @override
  String allCount(int count) {
    return 'সব ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'প্রজন্ম $n ($count)';
  }

  @override
  String get generationOldest => 'প্রজন্ম 1 — প্রাচীনতম জানা পূর্বপুরুষ';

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
    return '$names-এর সন্তান';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents-এর $count সন্তান',
      one: '$parents-এর 1 সন্তান',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'পিতামাতা নথিভুক্ত নেই';

  @override
  String parentsLabel(String names) {
    return 'পিতামাতা: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'জীবনসঙ্গী: $names';
  }

  @override
  String get marriedTo => 'বিবাহিত';

  @override
  String get accountAndOptions => 'অ্যাকাউন্ট ও বিকল্প';

  @override
  String get myProfile => 'আমার প্রোফাইল';

  @override
  String get editFamilyDetails => 'পরিবারের বিবরণ সম্পাদনা';

  @override
  String get language => 'ভাষা';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get signOutConfirmTitle => 'সাইন আউট করবেন?';

  @override
  String get signOutConfirmBody =>
      'আপনি কি নিশ্চিত যে আপনার অ্যাকাউন্ট থেকে সাইন আউট করতে চান?';

  @override
  String get chooseLanguage => 'ভাষা নির্বাচন করুন';

  @override
  String get selectPreferredLanguage => 'আপনার পছন্দের ভাষা নির্বাচন করুন।';

  @override
  String get searchLanguageHint => 'ভাষা খুঁজুন';

  @override
  String get noMatchingLanguages => 'কোনো মিল থাকা ভাষা পাওয়া যায়নি।';

  @override
  String get applyLanguage => 'ভাষা প্রয়োগ করুন';

  @override
  String languageApplied(String language) {
    return 'ভাষা $language-এ পরিবর্তন করা হয়েছে।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'পুনরায় স্বাগতম';

  @override
  String get createAccountTitle => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get signInSubtitle => 'আপনার ব্যক্তিগত বংশবৃক্ষ দেখতে সাইন ইন করুন।';

  @override
  String get registerSubtitle =>
      'কয়েক সেকেন্ডে আপনার বংশবৃক্ষ শুরু বা যোগ দিন।';

  @override
  String get emailLabel => 'ইমেল';

  @override
  String get passwordLabel => 'পাসওয়ার্ড';

  @override
  String get confirmPasswordLabel => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get showPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get hidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get showConfirmPassword => 'নিশ্চিত পাসওয়ার্ড দেখান';

  @override
  String get hideConfirmPassword => 'নিশ্চিত পাসওয়ার্ড লুকান';

  @override
  String get signInButton => 'সাইন ইন';

  @override
  String get createAccountButton => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get dontHaveAccount => 'অ্যাকাউন্ট নেই? ';

  @override
  String get createOneAction => 'নতুন তৈরি করুন';

  @override
  String get alreadyHaveAccount => 'আগে থেকেই অ্যাকাউন্ট আছে? ';

  @override
  String get invalidEmailError => 'সঠিক ইমেল ঠিকানা লিখুন।';

  @override
  String get passwordRequiredError => 'পাসওয়ার্ড প্রয়োজন।';

  @override
  String get passwordLengthError => 'পাসওয়ার্ড কমপক্ষে 6 অক্ষরের হতে হবে।';

  @override
  String get passwordsMismatchError => 'পাসওয়ার্ড মেলেনি।';

  @override
  String get sessionExpired =>
      'আপনার সেশন শেষ হয়েছে। অনুগ্রহ করে আবার সাইন ইন করুন।';

  @override
  String get serverNotReady => 'সার্ভার এখনও প্রস্তুত নয়।';

  @override
  String get familyTreeLogoLabel => 'বংশবৃক্ষ লোগো';

  @override
  String get familyIllustrationLabel => 'বংশবৃক্ষ চিত্র';

  @override
  String get joinRequestsTooltip => 'যোগদানের অনুরোধ';

  @override
  String get addRelative => 'আত্মীয় যোগ করুন';

  @override
  String get noFamilyMembersYet => 'এখনও কোনো পরিবারের সদস্য নেই';

  @override
  String get vanshavaliSubtitle => 'প্রজন্ম অনুযায়ী পারিবারিক ইতিহাস';

  @override
  String get familyDetailsTitle => 'পরিবারের বিবরণ';

  @override
  String get familyField => 'পরিবার';

  @override
  String get familyVanshavali => 'পারিবারিক বংশাবলী';

  @override
  String get kulSurname => 'কুল / পদবি';

  @override
  String get gotra => 'গোত্র';

  @override
  String get nativeVillage => 'মূল গ্রাম';

  @override
  String get printSavePdf => 'প্রিন্ট / PDF সংরক্ষণ';

  @override
  String get preparingPdf => 'প্রস্তুত হচ্ছে…';

  @override
  String get editDetails => 'বিবরণ সম্পাদনা';

  @override
  String get printFailed => 'বংশাবলী প্রিন্ট করা যায়নি।';

  @override
  String get familyMembersTitle => 'পরিবারের সদস্য';

  @override
  String get familyMembersSubtitle => 'আপনার পরিবারের সকল সদস্য';

  @override
  String get searchMembersHint => 'নাম, সম্পর্ক বা স্থান দিয়ে খুঁজুন';

  @override
  String get clearSearch => 'অনুসন্ধান মুছুন';

  @override
  String get filterMembers => 'সদস্য ফিল্টার করুন';

  @override
  String get showAll => 'সব দেখান';

  @override
  String get noMatchingMembers => 'কোনো মিল থাকা সদস্য পাওয়া যায়নি।';

  @override
  String get allMembers => 'সব সদস্য';

  @override
  String get generationHeading => 'প্রজন্ম';

  @override
  String get genderHeading => 'লিঙ্গ';

  @override
  String get relationshipHeading => 'সম্পর্ক';

  @override
  String get personNoLongerInTree => 'এই ব্যক্তি আর আপনার বংশবৃক্ষে নেই।';

  @override
  String get deletePersonTitle => 'সদস্য মুছবেন?';

  @override
  String deletePersonBody(String name) {
    return '$name-কে মুছে ফেলতে এবং সমস্ত সংযোগ সরাতে চান?';
  }

  @override
  String personDeleted(String name) {
    return '$name-কে মুছে ফেলা হয়েছে।';
  }

  @override
  String get editProfileDetails => 'প্রোফাইল বিবরণ সম্পাদনা';

  @override
  String get quickAddRelative => 'দ্রুত আত্মীয় যোগ করুন';

  @override
  String quickAddRelation(String relation) {
    return '$relation যোগ করুন';
  }

  @override
  String get profileInformation => 'প্রোফাইল তথ্য';

  @override
  String get parents => 'পিতামাতা';

  @override
  String get spouses => 'জীবনসঙ্গী';

  @override
  String get children => 'সন্তান';

  @override
  String get siblings => 'ভাইবোন';

  @override
  String get readOnlyRecordNote =>
      'কেবল যিনি এই তথ্য যোগ বা দাবি করেছেন তিনিই এটি সম্পাদনা করতে পারবেন।';

  @override
  String get born => 'জন্ম';

  @override
  String get dateOfBirth => 'জন্ম তারিখ';

  @override
  String get birthplace => 'জন্মস্থান';

  @override
  String get marriageDate => 'বিবাহের তারিখ';

  @override
  String get married => 'বিবাহিত';

  @override
  String get deathDate => 'মৃত্যুর তারিখ';

  @override
  String get died => 'মৃত্যু';

  @override
  String get currentPlace => 'বর্তমান স্থান';

  @override
  String get livesIn => 'বসবাস';

  @override
  String get maidenName => 'পিতৃকুলের নাম';

  @override
  String get parentsVillage => 'পিতামাতার গ্রাম';

  @override
  String get spouseCountLabel => 'জীবনসঙ্গী';

  @override
  String get notes => 'নোট';

  @override
  String get son => 'পুত্র';

  @override
  String get daughter => 'কন্যা';

  @override
  String get child => 'সন্তান';

  @override
  String get brother => 'ভাই';

  @override
  String get sister => 'বোন';

  @override
  String get sibling => 'ভাই/বোন';

  @override
  String get spouse => 'জীবনসঙ্গী';

  @override
  String get father => 'পিতা';

  @override
  String get mother => 'মাতা';

  @override
  String get relativeDefault => 'আত্মীয়';

  @override
  String get genderUnspecified => 'উল্লেখ নেই';

  @override
  String get genderFemale => 'মহিলা';

  @override
  String get genderMale => 'পুরুষ';

  @override
  String get genderOther => 'অন্যান্য';

  @override
  String get parentBiological => 'জৈবিক';

  @override
  String get parentAdoptive => 'দত্তক';

  @override
  String get parentStep => 'সৎ';

  @override
  String get addRelativeSubtitle => 'আপনার বংশবৃক্ষে নতুন সদস্য যোগ করুন';

  @override
  String get relativeOf => 'কার আত্মীয়';

  @override
  String get choosePersonError => 'একজন ব্যক্তি নির্বাচন করুন।';

  @override
  String get selectRelationship => 'সম্পর্ক নির্বাচন করুন';

  @override
  String missingParentWarning(String name) {
    return '$name-এর পিতামাতা এখনও নথিভুক্ত নেই। ভাইবোন যোগ করতে প্রথমে পিতা বা মাতা যোগ করুন।';
  }

  @override
  String get thisPerson => 'এই ব্যক্তি';

  @override
  String get parentLinkType => 'পিতামাতা সম্পর্কের ধরন';

  @override
  String get profileDetails => 'প্রোফাইল বিবরণ';

  @override
  String get linkExistingMember => 'বৃক্ষে আগে থেকেই থাকা সদস্যকে যুক্ত করুন';

  @override
  String get personLabel => 'ব্যক্তি';

  @override
  String get additionalVanshavaliDetails => 'অতিরিক্ত বংশাবলী বিবরণ';

  @override
  String get relativeSaved => 'আত্মীয় সংরক্ষিত হয়েছে।';

  @override
  String get possibleDuplicate => 'সম্ভাব্য অনুলিপি';

  @override
  String get duplicateExistsMsg =>
      'আপনার বংশবৃক্ষে এই নামের কেউ ইতিমধ্যেই আছেন।';

  @override
  String get useAction => 'ব্যবহার করুন';

  @override
  String get createNewAnyway => 'তবুও নতুন তৈরি করুন';

  @override
  String get fullNameRequired => 'পূর্ণ নাম *';

  @override
  String get nameRequiredError => 'নাম আবশ্যক।';

  @override
  String clearField(String label) {
    return '$label মুছুন';
  }

  @override
  String editPersonTitle(String name) {
    return '$name সম্পাদনা';
  }

  @override
  String get changesSaved => 'পরিবর্তন সংরক্ষিত হয়েছে।';

  @override
  String get familyDetailsSaved => 'পরিবারের বিবরণ সংরক্ষিত হয়েছে।';

  @override
  String get vanshavaliTitleField => 'বংশাবলী শিরোনাম';

  @override
  String get district => 'জেলা';

  @override
  String get taluka => 'তালুক/থানা';

  @override
  String get nativeVillageHelper => 'তালিকা থেকে বেছে নিন বা অন্য গ্রাম লিখুন';

  @override
  String get joinRequestsTitle => 'যোগদানের অনুরোধ';

  @override
  String get noPendingRequests => 'কোনো মুলতুবি অনুরোধ নেই।';

  @override
  String wantsToJoinTree(String name) {
    return '$name হিসেবে আপনার বংশবৃক্ষে যোগ দিতে চান';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name-এর তথ্য দাবি করতে চান';
  }

  @override
  String sentOnDate(String date) {
    return '$date তারিখে পাঠানো';
  }

  @override
  String get reject => 'প্রত্যাখ্যান';

  @override
  String get approve => 'অনুমোদন';

  @override
  String get requestRejected => 'অনুরোধ প্রত্যাখ্যাত হয়েছে।';

  @override
  String get requestApproved => 'অনুরোধ অনুমোদিত হয়েছে।';

  @override
  String get waitingForApproval => 'অনুমোদনের অপেক্ষায়';

  @override
  String get vanshavaliSetup => 'বংশাবলী সেটআপ';

  @override
  String get pendingApprovalMessage =>
      'আপনার যোগদানের অনুরোধ পাঠানো হয়েছে। অনুমোদন না হওয়া পর্যন্ত সদস্যদের নাম বা তথ্য দেখা যাবে না।';

  @override
  String get checkApprovalStatus => 'অনুমোদনের অবস্থা দেখুন';

  @override
  String get aboutYou => 'আপনার সম্পর্কে';

  @override
  String get identifyFamilyChain => 'আপনার পারিবারিক ধারা শনাক্ত করুন';

  @override
  String get identifyFamilyChainHint =>
      'পিতার নাম বা জন্ম তারিখ দিলে কেউ আপনাকে আগে যোগ করে থাকলে তা খুঁজে পাওয়া যাবে।';

  @override
  String get fathersName => 'পিতার নাম';

  @override
  String get familyOrigin => 'পারিবারিক উৎস';

  @override
  String get isThisYou => 'এটি কি আপনি?';

  @override
  String get matchingRecordsFound =>
      'বিদ্যমান বংশাবলীতে মিল থাকা তথ্য পাওয়া গেছে। অনুরোধ পাঠাতে নিশ্চিত করুন।';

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
    return 'গোত্র: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'গ্রাম: $village';
  }

  @override
  String get yesThisIsMe => 'হ্যাঁ, এটি আমি';

  @override
  String get searchByVillage => 'গ্রাম দিয়ে খুঁজুন';

  @override
  String get searchVanshavaliByVillage => 'গ্রাম অনুযায়ী বংশাবলী খুঁজুন';

  @override
  String get matchingFamilies => 'মিল থাকা পরিবার';

  @override
  String get noMatchingVanshavali =>
      'এই গ্রামে বা আশেপাশে কোনো মিল থাকা বংশাবলী পাওয়া যায়নি।';

  @override
  String get nearbyFamilies => 'সঠিক মিল নেই। কাছাকাছি গ্রামের পরিবার:';

  @override
  String familyNamedKul(String kul) {
    return '$kul পরিবার';
  }

  @override
  String generationsCount(int count) {
    return 'প্রজন্ম: $count';
  }

  @override
  String get requestToJoin => 'যোগদানের অনুরোধ করুন';

  @override
  String get startNewVanshavali => 'নতুন বংশাবলী শুরু করুন';

  @override
  String get originalNameLabel => 'মূল নাম';

  @override
  String localizedSpellingLabel(String language) {
    return '$language ভাষায় বানান';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language বানান সম্পাদনা করুন';
  }

  @override
  String get localizedSpellingHelper =>
      'স্বয়ংক্রিয়ভাবে প্রতিবর্ণীকৃত। পরিবারে ভিন্ন বানান ব্যবহৃত হলে পরিবর্তন করুন।';

  @override
  String get resetToAuto => 'স্বয়ংক্রিয়তে রিসেট';

  @override
  String get spellingSaved => 'আঞ্চলিক বানান সংরক্ষিত হয়েছে।';

  @override
  String get choosePdfFormat => 'বংশাবলী PDF ফর্ম্যাট বাছুন';

  @override
  String get pdfCardLayout => 'কার্ড লেআউট';

  @override
  String get pdfCardLayoutDesc => 'পারিবারিক বিবরণ সহ প্রজন্মের কার্ড';

  @override
  String get pdfLineByLine => 'লাইন-বাই-লাইন';

  @override
  String get pdfLineByLineDesc => 'প্রচলিত কালানুক্রমিক প্রজন্ম তালিকা';

  @override
  String get pdfLetterhead => 'লেটারহেড';

  @override
  String get pdfLetterheadDesc => 'আনুষ্ঠানিক পারিবারিক ঐতিহ্য শিরোনাম';

  @override
  String get pdfTreeDiagram => 'বৃক্ষ চিত্র';

  @override
  String get pdfTreeDiagramDesc => 'দৃশ্যমান পূর্বপুরুষ বংশলতিকা চিত্র';

  @override
  String get previewPrintSavePdf => 'প্রিভিউ / প্রিন্ট / সংরক্ষণ';

  @override
  String get sharePdf => 'PDF শেয়ার করুন';

  @override
  String get printSaveVanshavaliTitle => 'প্রিন্ট / সংরক্ষণ বংশাবলী';

  @override
  String get choosePrintFormat => 'প্রিন্ট ফর্ম্যাট বাছুন';

  @override
  String get choosePrintFormatSubtitle =>
      'আপনার বংশাবলী কীভাবে তৈরি করবেন তা নির্বাচন করুন।';

  @override
  String get printOptionsTitle => 'প্রিন্ট বিকল্প';

  @override
  String get colorModeColor => 'রঙিন';

  @override
  String get colorModeBlackAndWhite => 'সাদা-কালো';

  @override
  String get colorModeGrayscale => 'গ্রেস্কেল';

  @override
  String get pdfCardPortraitTitle => 'কার্ড লেআউট (পোর্ট্রেট)';

  @override
  String get previewButton => 'প্রিভিউ';

  @override
  String get generatePdfButton => 'PDF তৈরি করুন';

  @override
  String get savePdfAction => 'PDF সংরক্ষণ';

  @override
  String get printAction => 'প্রিন্ট';

  @override
  String get shareAction => 'শেয়ার';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path-এ সংরক্ষিত হয়েছে';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'পৃষ্ঠা $page / $total';
  }

  @override
  String get serialNoShort => 'ক্রমিক';

  @override
  String get tableRelationCol => 'সম্পর্ক';

  @override
  String get occupationLabel => 'পেশা';

  @override
  String get uploadPhoto => 'ছবি আপলোড করুন';

  @override
  String get chooseFromGalleryOrCamera => 'গ্যালারি বা ক্যামেরা থেকে বেছে নিন';

  @override
  String get camera => 'ক্যামেরা';

  @override
  String get gallery => 'গ্যালারি';

  @override
  String get changePhoto => 'ছবি পরিবর্তন করুন';

  @override
  String get removePhoto => 'ছবি সরান';

  @override
  String get removePhotoTitle => 'ছবি সরাবেন?';

  @override
  String get removePhotoBody =>
      'এতে আপলোড করা ছবি সরে যাবে এবং নামের আদ্যক্ষর দেখাবে।';

  @override
  String get photoUpdated => 'ছবি আপডেট হয়েছে।';

  @override
  String get photoRemoved => 'ছবি সরানো হয়েছে।';

  @override
  String get photoUploadFailed =>
      'ছবি আপলোড ব্যর্থ হয়েছে। সদস্যের তথ্য সংরক্ষিত হয়েছে—আবার চেষ্টা করুন।';

  @override
  String get retryPhotoUpload => 'আবার ছবি আপলোড করুন';

  @override
  String get cropPhoto => 'ছবি ক্রপ করুন';

  @override
  String get saveMember => 'সদস্য সংরক্ষণ করুন';

  @override
  String get personalDetails => 'ব্যক্তিগত বিবরণ';

  @override
  String get relationshipDetails => 'সম্পর্কের বিবরণ';

  @override
  String get photoPickFailed => 'নির্বাচিত ছবিটি লোড করা যায়নি।';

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
