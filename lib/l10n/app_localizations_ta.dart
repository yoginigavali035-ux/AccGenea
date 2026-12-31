// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ரூட்ஸ் & பிரான்சஸ்';

  @override
  String get familyTree => 'குடும்ப மரம்';

  @override
  String get vanshavali => 'வம்சாவளி';

  @override
  String get treeTab => 'மரம்';

  @override
  String get listTab => 'பட்டியல்';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get close => 'மூடு';

  @override
  String get save => 'சேமி';

  @override
  String get saveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get saveDetails => 'விவரங்களைச் சேமி';

  @override
  String get saving => 'சேமிக்கிறது...';

  @override
  String get delete => 'நீக்கு';

  @override
  String get edit => 'திருத்து';

  @override
  String get retry => 'மீண்டும் முயற்சி';

  @override
  String get tryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get refresh => 'புதுப்பி';

  @override
  String get back => 'பின்செல்';

  @override
  String get search => 'தேடு';

  @override
  String get continueLabel => 'தொடர்';

  @override
  String get unknown => 'தெரியாது';

  @override
  String get none => 'இல்லை';

  @override
  String get noneRecorded => 'பதிவு இல்லை.';

  @override
  String get notSelected => 'தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get youBadge => 'நீங்கள்';

  @override
  String get unlinked => 'இணைக்கப்படாதது';

  @override
  String get unlinkedMembers => 'இணைக்கப்படாத உறுப்பினர்கள்';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உறுப்பினர்கள்',
      one: '1 உறுப்பினர்',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total இல் $shown உறுப்பினர்கள்';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உறுப்பினர்களைக் காட்டு',
      one: '1 உறுப்பினரைக் காட்டு',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'தலைமுறை $n';
  }

  @override
  String genShort(int n) {
    return 'தலைமுறை $n';
  }

  @override
  String allCount(int count) {
    return 'அனைத்தும் ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'தலைமுறை $n ($count)';
  }

  @override
  String get generationOldest => 'தலைமுறை 1 — பழமையான முன்னோர்கள்';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count குழந்தைகள்',
      one: '1 குழந்தை',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names குழந்தை(கள்)';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents இன் $count குழந்தைகள்',
      one: '$parents இன் 1 குழந்தை',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'பெற்றோர் பதிவு செய்யப்படவில்லை';

  @override
  String parentsLabel(String names) {
    return 'பெற்றோர்: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'துணைவர்: $names';
  }

  @override
  String get marriedTo => 'திருமணமானவர்';

  @override
  String get accountAndOptions => 'கணக்கு மற்றும் விருப்பங்கள்';

  @override
  String get myProfile => 'என் சுயவிவரம்';

  @override
  String get editFamilyDetails => 'குடும்ப விவரங்களைத் திருத்து';

  @override
  String get language => 'மொழி';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get signOutConfirmTitle => 'வெளியேறவா?';

  @override
  String get signOutConfirmBody =>
      'உங்கள் கணக்கிலிருந்து வெளியேற விரும்புகிறீர்களா?';

  @override
  String get chooseLanguage => 'மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectPreferredLanguage =>
      'உங்களுக்கு விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get searchLanguageHint => 'மொழியைத் தேடு';

  @override
  String get noMatchingLanguages => 'பொருத்தமான மொழி இல்லை.';

  @override
  String get applyLanguage => 'மொழியைப் பயன்படுத்து';

  @override
  String languageApplied(String language) {
    return 'மொழி $language ஆக மாற்றப்பட்டது.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'மீண்டும் வருக';

  @override
  String get createAccountTitle => 'கணக்கை உருவாக்கு';

  @override
  String get signInSubtitle =>
      'உங்கள் தனிப்பட்ட குடும்ப மரத்தைப் பார்க்க உள்நுழையவும்.';

  @override
  String get registerSubtitle =>
      'சில வினாடிகளில் குடும்ப மரத்தைத் தொடங்கவும் அல்லது இணையவும்.';

  @override
  String get emailLabel => 'மின்னஞ்சல்';

  @override
  String get passwordLabel => 'கடவுச்சொல்';

  @override
  String get confirmPasswordLabel => 'கடவுச்சொல்லை உறுதி செய்';

  @override
  String get showPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get hidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get showConfirmPassword => 'உறுதி கடவுச்சொல்லைக் காட்டு';

  @override
  String get hideConfirmPassword => 'உறுதி கடவுச்சொல்லை மறை';

  @override
  String get signInButton => 'உள்நுழை';

  @override
  String get createAccountButton => 'கணக்கை உருவாக்கு';

  @override
  String get dontHaveAccount => 'கணக்கு இல்லையா? ';

  @override
  String get createOneAction => 'புதிதாக உருவாக்கு';

  @override
  String get alreadyHaveAccount => 'ஏற்கனவே கணக்கு உள்ளதா? ';

  @override
  String get invalidEmailError => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String get passwordRequiredError => 'கடவுச்சொல் தேவை.';

  @override
  String get passwordLengthError =>
      'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்.';

  @override
  String get passwordsMismatchError => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get sessionExpired =>
      'உங்கள் அமர்வு முடிந்தது. மீண்டும் உள்நுழையவும்.';

  @override
  String get serverNotReady => 'சர்வர் இன்னும் தயாராகவில்லை.';

  @override
  String get familyTreeLogoLabel => 'குடும்ப மரம் சின்னம்';

  @override
  String get familyIllustrationLabel => 'குடும்ப மரம் படம்';

  @override
  String get joinRequestsTooltip => 'இணைப்பு கோரிக்கைகள்';

  @override
  String get addRelative => 'உறவினரைச் சேர்';

  @override
  String get noFamilyMembersYet => 'இன்னும் குடும்ப உறுப்பினர்கள் இல்லை';

  @override
  String get vanshavaliSubtitle => 'தலைமுறை வாரியான குடும்ப வரலாறு';

  @override
  String get familyDetailsTitle => 'குடும்ப விவரங்கள்';

  @override
  String get familyField => 'குடும்பம்';

  @override
  String get familyVanshavali => 'குடும்ப வம்சாவளி';

  @override
  String get kulSurname => 'குலம் / குடும்பப் பெயர்';

  @override
  String get gotra => 'கோத்திரம்';

  @override
  String get nativeVillage => 'சொந்த ஊர்';

  @override
  String get printSavePdf => 'அச்சிடு / PDF சேமி';

  @override
  String get preparingPdf => 'தயாராகிறது…';

  @override
  String get editDetails => 'விவரங்களைத் திருத்து';

  @override
  String get printFailed => 'வம்சாவளியை அச்சிட முடியவில்லை.';

  @override
  String get familyMembersTitle => 'குடும்ப உறுப்பினர்கள்';

  @override
  String get familyMembersSubtitle =>
      'உங்கள் குடும்பத்தின் அனைத்து உறுப்பினர்கள்';

  @override
  String get searchMembersHint => 'பெயர், உறவு அல்லது ஊர் மூலம் தேடு';

  @override
  String get clearSearch => 'தேடலை அழி';

  @override
  String get filterMembers => 'உறுப்பினர்களை வடிகட்டு';

  @override
  String get showAll => 'அனைத்தையும் காட்டு';

  @override
  String get noMatchingMembers => 'பொருந்தும் உறுப்பினர்கள் இல்லை.';

  @override
  String get allMembers => 'அனைத்து உறுப்பினர்கள்';

  @override
  String get generationHeading => 'தலைமுறை';

  @override
  String get genderHeading => 'பாலினம்';

  @override
  String get relationshipHeading => 'உறவு';

  @override
  String get personNoLongerInTree => 'இந்த நபர் இப்போது உங்கள் மரத்தில் இல்லை.';

  @override
  String get deletePersonTitle => 'நபரை நீக்கவா?';

  @override
  String deletePersonBody(String name) {
    return '$name மற்றும் அவர்களின் அனைத்து இணைப்புகளையும் நீக்கவா?';
  }

  @override
  String personDeleted(String name) {
    return '$name நீக்கப்பட்டார்.';
  }

  @override
  String get editProfileDetails => 'சுயவிவர விவரங்களைத் திருத்து';

  @override
  String get quickAddRelative => 'விரைவு உறவினர் சேர்க்கை';

  @override
  String quickAddRelation(String relation) {
    return '$relation சேர்';
  }

  @override
  String get profileInformation => 'சுயவிவரத் தகவல்';

  @override
  String get parents => 'பெற்றோர்';

  @override
  String get spouses => 'துணைவர்';

  @override
  String get children => 'குழந்தைகள்';

  @override
  String get siblings => 'உடன்பிறப்புகள்';

  @override
  String get readOnlyRecordNote =>
      'இந்தப் பதிவைச் சேர்த்த அல்லது கோரிய உறுப்பினர் மட்டுமே திருத்த முடியும்.';

  @override
  String get born => 'பிறப்பு';

  @override
  String get dateOfBirth => 'பிறந்த தேதி';

  @override
  String get birthplace => 'பிறந்த இடம்';

  @override
  String get marriageDate => 'திருமண தேதி';

  @override
  String get married => 'திருமணம்';

  @override
  String get deathDate => 'இறந்த தேதி';

  @override
  String get died => 'மறைவு';

  @override
  String get currentPlace => 'தற்போதைய இடம்';

  @override
  String get livesIn => 'வசிப்பிடம்';

  @override
  String get maidenName => 'பிறந்த வீட்டுப் பெயர்';

  @override
  String get parentsVillage => 'பெற்றோர் ஊர்';

  @override
  String get spouseCountLabel => 'துணைவர்';

  @override
  String get notes => 'குறிப்புகள்';

  @override
  String get son => 'மகன்';

  @override
  String get daughter => 'மகள்';

  @override
  String get child => 'குழந்தை';

  @override
  String get brother => 'சகோதரன்';

  @override
  String get sister => 'சகோதரி';

  @override
  String get sibling => 'உடன்பிறப்பு';

  @override
  String get spouse => 'துணைவர்';

  @override
  String get father => 'தந்தை';

  @override
  String get mother => 'தாய்';

  @override
  String get relativeDefault => 'உறவினர்';

  @override
  String get genderUnspecified => 'குறிப்பிடப்படாதது';

  @override
  String get genderFemale => 'பெண்';

  @override
  String get genderMale => 'ஆண்';

  @override
  String get genderOther => 'மற்றவை';

  @override
  String get parentBiological => 'உயிரியல்';

  @override
  String get parentAdoptive => 'தத்தெடுத்த';

  @override
  String get parentStep => 'மாற்றாந்தாய்/தந்தை';

  @override
  String get addRelativeSubtitle =>
      'உங்கள் குடும்ப மரத்தில் உறுப்பினரை இணைக்கவும்';

  @override
  String get relativeOf => 'யாருடைய உறவினர்';

  @override
  String get choosePersonError => 'ஒரு நபரைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get selectRelationship => 'உறவைத் தேர்ந்தெடுக்கவும்';

  @override
  String missingParentWarning(String name) {
    return '$name க்கு பெற்றோர் பதிவு இல்லை. உடன்பிறப்புகளைச் சேர்க்க முதலில் தந்தை அல்லது தாயைச் சேர்க்கவும்.';
  }

  @override
  String get thisPerson => 'இந்த நபர்';

  @override
  String get parentLinkType => 'பெற்றோர் உறவு வகை';

  @override
  String get profileDetails => 'சுயவிவர விவரங்கள்';

  @override
  String get linkExistingMember => 'மரத்தில் ஏற்கனவே உள்ள நபரை இணைக்கவும்';

  @override
  String get personLabel => 'நபர்';

  @override
  String get additionalVanshavaliDetails => 'கூடுதல் வம்சாவளி விவரங்கள்';

  @override
  String get relativeSaved => 'உறவினர் சேமிக்கப்பட்டார்.';

  @override
  String get possibleDuplicate => 'சாத்தியமான நகல்';

  @override
  String get duplicateExistsMsg =>
      'உங்கள் மரத்தில் இந்தப் பெயரில் ஏற்கனவே ஒருவர் உள்ளார்.';

  @override
  String get useAction => 'பயன்படுத்து';

  @override
  String get createNewAnyway => 'இருந்தாலும் புதிதாக உருவாக்கு';

  @override
  String get fullNameRequired => 'முழுப் பெயர் *';

  @override
  String get nameRequiredError => 'பெயர் தேவை.';

  @override
  String clearField(String label) {
    return '$label அழி';
  }

  @override
  String editPersonTitle(String name) {
    return '$name திருத்து';
  }

  @override
  String get changesSaved => 'மாற்றங்கள் சேமிக்கப்பட்டன.';

  @override
  String get familyDetailsSaved => 'குடும்ப விவரங்கள் சேமிக்கப்பட்டன.';

  @override
  String get vanshavaliTitleField => 'வம்சாவளி தலைப்பு';

  @override
  String get district => 'மாவட்டம்';

  @override
  String get taluka => 'வட்டம்';

  @override
  String get nativeVillageHelper =>
      'பட்டியலில் தேர்ந்தெடுக்கவும் அல்லது ஊரைத் தட்டச்சு செய்யவும்';

  @override
  String get joinRequestsTitle => 'இணைப்பு கோரிக்கைகள்';

  @override
  String get noPendingRequests => 'நிலுவையில் உள்ள கோரிக்கைகள் இல்லை.';

  @override
  String wantsToJoinTree(String name) {
    return '$name ஆக உங்கள் மரத்தில் இணைய விரும்புகிறார்';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name பதிவைக் கோர விரும்புகிறார்';
  }

  @override
  String sentOnDate(String date) {
    return '$date அன்று அனுப்பப்பட்டது';
  }

  @override
  String get reject => 'நிராகரி';

  @override
  String get approve => 'அனுமதி';

  @override
  String get requestRejected => 'கோரிக்கை நிராகரிக்கப்பட்டது.';

  @override
  String get requestApproved => 'கோரிக்கை அனுமதிக்கப்பட்டது.';

  @override
  String get waitingForApproval => 'ஒப்புதலுக்காகக் காத்திருக்கிறது';

  @override
  String get vanshavaliSetup => 'வம்சாவளி அமைப்பு';

  @override
  String get pendingApprovalMessage =>
      'உங்கள் இணைப்பு கோரிக்கை அனுப்பப்பட்டுள்ளது. ஒப்புதல் கிடைக்கும் வரை உறுப்பினர் பெயர்கள் அல்லது மரம் தெரியாது.';

  @override
  String get checkApprovalStatus => 'ஒப்புதல் நிலையைச் சரிபார்';

  @override
  String get aboutYou => 'உங்களைப் பற்றி';

  @override
  String get identifyFamilyChain =>
      'உங்கள் குடும்பச் சங்கிலியை அடையாளம் காணுங்கள்';

  @override
  String get identifyFamilyChainHint =>
      'தந்தை பெயர் அல்லது பிறந்த தேதி மூலம் யாராவது உங்களை முன்னரே சேர்த்திருந்தால் கண்டறியலாம்.';

  @override
  String get fathersName => 'தந்தையின் பெயர்';

  @override
  String get familyOrigin => 'குடும்பப் பூர்வீகம்';

  @override
  String get isThisYou => 'இது நீங்கள்தானா?';

  @override
  String get matchingRecordsFound =>
      'பொருந்தும் பதிவுகள் கிடைத்தன. கோரிக்கை அனுப்ப உறுதிப்படுத்தவும்.';

  @override
  String fatherValue(String name) {
    return 'தந்தை: $name';
  }

  @override
  String kulValue(String kul) {
    return 'குலம்: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'கோத்திரம்: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ஊர்: $village';
  }

  @override
  String get yesThisIsMe => 'ஆம், இது நானே';

  @override
  String get searchByVillage => 'ஊர் மூலம் தேடு';

  @override
  String get searchVanshavaliByVillage => 'ஊர் வாரியாக வம்சாவளி தேடு';

  @override
  String get matchingFamilies => 'பொருந்தும் குடும்பங்கள்';

  @override
  String get noMatchingVanshavali =>
      'இந்த ஊரிலோ அருகிலோ வம்சாவளி கிடைக்கவில்லை.';

  @override
  String get nearbyFamilies =>
      'துல்லியமான பொருத்தம் இல்லை. அருகிலுள்ள ஊர் குடும்பங்கள்:';

  @override
  String familyNamedKul(String kul) {
    return '$kul குடும்பம்';
  }

  @override
  String generationsCount(int count) {
    return 'தலைமுறைகள்: $count';
  }

  @override
  String get requestToJoin => 'இணையக் கோரிக்கை விடு';

  @override
  String get startNewVanshavali => 'புதிய வம்சாவளியைத் தொடங்கு';

  @override
  String get originalNameLabel => 'அசல் பெயர்';

  @override
  String localizedSpellingLabel(String language) {
    return '$language எழுத்துக்கூட்டல்';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language எழுத்துக்கூட்டலைத் திருத்து';
  }

  @override
  String get localizedSpellingHelper =>
      'தானாக ஒலிபெயர்க்கப்பட்டது. குடும்ப வழக்கப்படி மாற்றியமைக்கலாம்.';

  @override
  String get resetToAuto => 'தானியங்கிக்கு மீட்டமை';

  @override
  String get spellingSaved => 'பிராந்திய எழுத்துக்கூட்டல் சேமிக்கப்பட்டது.';

  @override
  String get choosePdfFormat => 'வம்சாவளி PDF வடிவத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get pdfCardLayout => 'அட்டை வடிவமைப்பு';

  @override
  String get pdfCardLayoutDesc => 'குடும்ப விவரங்களுடன் தலைமுறை அட்டைகள்';

  @override
  String get pdfLineByLine => 'வரி வரியாக';

  @override
  String get pdfLineByLineDesc => 'பாரம்பரிய காலவரிசை தலைமுறை பட்டியல்';

  @override
  String get pdfLetterhead => 'கடிதத் தலைப்பு';

  @override
  String get pdfLetterheadDesc => 'அதிகாரப்பூர்வ குடும்ப மரபு தலைப்பு';

  @override
  String get pdfTreeDiagram => 'மர வரைபடம்';

  @override
  String get pdfTreeDiagramDesc => 'காட்சி மூதாதையர் படிநிலை வரைபடம்';

  @override
  String get previewPrintSavePdf => 'முன்னோட்டம் / அச்சு / சேமி';

  @override
  String get sharePdf => 'PDF பகிர்';

  @override
  String get printSaveVanshavaliTitle => 'அச்சு / சேமி வம்சாவளி';

  @override
  String get choosePrintFormat => 'அச்சு வடிவத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get choosePrintFormatSubtitle =>
      'உங்கள் வம்சாவளியை எவ்வாறு உருவாக்குவது என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get printOptionsTitle => 'அச்சு விருப்பங்கள்';

  @override
  String get colorModeColor => 'வண்ணம்';

  @override
  String get colorModeBlackAndWhite => 'கருப்பு & வெள்ளை';

  @override
  String get colorModeGrayscale => 'கிரேஸ்கேல்';

  @override
  String get pdfCardPortraitTitle => 'அட்டை வடிவமைப்பு (நெடுக்கு)';

  @override
  String get previewButton => 'முன்னோட்டம்';

  @override
  String get generatePdfButton => 'PDF உருவாக்கு';

  @override
  String get savePdfAction => 'PDF சேமி';

  @override
  String get printAction => 'அச்சிடு';

  @override
  String get shareAction => 'பகிர்';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path இல் சேமிக்கப்பட்டது';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'பக்கம் $page / $total';
  }

  @override
  String get serialNoShort => 'வ.எண்';

  @override
  String get tableRelationCol => 'உறவு';

  @override
  String get occupationLabel => 'தொழில்';

  @override
  String get uploadPhoto => 'புகைப்படத்தைப் பதிவேற்றவும்';

  @override
  String get chooseFromGalleryOrCamera =>
      'கேலரி அல்லது கேமராவிலிருந்து தேர்வு செய்யவும்';

  @override
  String get camera => 'கேமரா';

  @override
  String get gallery => 'கேலரி';

  @override
  String get changePhoto => 'புகைப்படத்தை மாற்று';

  @override
  String get removePhoto => 'புகைப்படத்தை அகற்று';

  @override
  String get removePhotoTitle => 'புகைப்படத்தை அகற்றவா?';

  @override
  String get removePhotoBody =>
      'பதிவேற்றிய புகைப்படம் அகற்றப்பட்டு முதலெழுத்துக்கள் காட்டப்படும்.';

  @override
  String get photoUpdated => 'புகைப்படம் புதுப்பிக்கப்பட்டது.';

  @override
  String get photoRemoved => 'புகைப்படம் அகற்றப்பட்டது.';

  @override
  String get photoUploadFailed =>
      'புகைப்படப் பதிவேற்றம் தோல்வியடைந்தது. உறுப்பினர் விவரம் சேமிக்கப்பட்டது—மீண்டும் முயற்சிக்கவும்.';

  @override
  String get retryPhotoUpload => 'மீண்டும் பதிவேற்றவும்';

  @override
  String get cropPhoto => 'புகைப்படத்தை வெட்டு';

  @override
  String get saveMember => 'உறுப்பினரைச் சேமி';

  @override
  String get personalDetails => 'தனிப்பட்ட விவரங்கள்';

  @override
  String get relationshipDetails => 'உறவு விவரங்கள்';

  @override
  String get photoPickFailed => 'தேர்ந்தெடுத்த படத்தை ஏற்ற முடியவில்லை.';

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
