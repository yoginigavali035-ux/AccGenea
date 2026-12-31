// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dogri (`doi`).
class AppLocalizationsDoi extends AppLocalizations {
  AppLocalizationsDoi([String locale = 'doi']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रूट्स एंड ब्रांचेस';

  @override
  String get familyTree => 'परिवार बिरख';

  @override
  String get vanshavali => 'वंशावली';

  @override
  String get treeTab => 'बिरख';

  @override
  String get listTab => 'सूची';

  @override
  String get cancel => 'रद्द करो';

  @override
  String get close => 'बंद करो';

  @override
  String get save => 'सहेजो';

  @override
  String get saveChanges => 'तब्दीलियां सहेजो';

  @override
  String get saveDetails => 'वेरवा सहेजो';

  @override
  String get saving => 'सहेजा जा करदा...';

  @override
  String get delete => 'हटाओ';

  @override
  String get edit => 'बदलो';

  @override
  String get retry => 'फिर कोशिश करो';

  @override
  String get tryAgain => 'फेर कोशिश करो';

  @override
  String get refresh => 'ताजा करो';

  @override
  String get back => 'पिच्छें';

  @override
  String get search => 'खोजो';

  @override
  String get continueLabel => 'जारी रक्खो';

  @override
  String get unknown => 'अनजाना';

  @override
  String get none => 'कोई नेईं';

  @override
  String get noneRecorded => 'कोई वेरवा दर्ज नेईं।';

  @override
  String get notSelected => 'चुनेआ नेईं';

  @override
  String get youBadge => 'तुस';

  @override
  String get unlinked => 'अनजुड़ेआ';

  @override
  String get unlinkedMembers => 'अनजुड़े सदस्य';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य',
      one: '1 सदस्य',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total चों $shown सदस्य';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य दस्सो',
      one: '1 सदस्य दस्सो',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'पीढ़ी $n';
  }

  @override
  String genShort(int n) {
    return 'पीढ़ी $n';
  }

  @override
  String allCount(int count) {
    return 'सारे ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पीढ़ी $n ($count)';
  }

  @override
  String get generationOldest => 'पीढ़ी 1 — सत्तूं पुराने बड़े-बुजर्ग';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नियाने',
      one: '1 नियाना',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names दे नियाने';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents दे $count नियाने',
      one: '$parents दा 1 नियाना',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'मां-प्यो दर्ज नेईं';

  @override
  String parentsLabel(String names) {
    return 'मां-प्यो: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'साथी: $names';
  }

  @override
  String get marriedTo => 'ब्याहता';

  @override
  String get accountAndOptions => 'खाता ते विकल्प';

  @override
  String get myProfile => 'मेरी प्रोफाइल';

  @override
  String get editFamilyDetails => 'परिवार वेरवा बदलो';

  @override
  String get language => 'भाशा';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट करियै?';

  @override
  String get signOutConfirmBody =>
      'क्या तुस सचमुच अपने खाते थमां साइन आउट करना चांह्दे ओ?';

  @override
  String get chooseLanguage => 'भाशा चुनो';

  @override
  String get selectPreferredLanguage => 'अपनी पसंद दी भाशा चुनो।';

  @override
  String get searchLanguageHint => 'भाशा खोजो';

  @override
  String get noMatchingLanguages => 'कोई मिलदी भाशा नेईं लब्भी।';

  @override
  String get applyLanguage => 'भाशा लागू करो';

  @override
  String languageApplied(String language) {
    return 'भाशा $language होई गेई ऐ।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'फेर सुआगत ऐ';

  @override
  String get createAccountTitle => 'खाता बनाओ';

  @override
  String get signInSubtitle =>
      'अपना निजी परिवार बिरख दिक्खने आस्तै साइन इन करो।';

  @override
  String get registerSubtitle =>
      'थोड़े पलें च अपना परिवार बिरख शुरू जां शामिल होओ।';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्ड पक्का करो';

  @override
  String get showPassword => 'पासवर्ड दस्सो';

  @override
  String get hidePassword => 'पासवर्ड लुकाओ';

  @override
  String get showConfirmPassword => 'पक्का पासवर्ड दस्सो';

  @override
  String get hideConfirmPassword => 'पक्का पासवर्ड लुकाओ';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccountButton => 'खाता बनाओ';

  @override
  String get dontHaveAccount => 'खाता नेईं ऐ? ';

  @override
  String get createOneAction => 'नमां बनाओ';

  @override
  String get alreadyHaveAccount => 'पैह्लें थमां खाता ऐ? ';

  @override
  String get invalidEmailError => 'सही ईमेल पता पाओ।';

  @override
  String get passwordRequiredError => 'पासवर्ड जरूरी ऐ।';

  @override
  String get passwordLengthError =>
      'पासवर्ड घट्टो-घट्ट 6 अक्षरें दा होना चाहिदा।';

  @override
  String get passwordsMismatchError => 'पासवर्ड नेईं मिलदे।';

  @override
  String get sessionExpired => 'तुंदा सेशन मुक्की गेआ ऐ। फेर साइन इन करो।';

  @override
  String get serverNotReady => 'सर्वर अजें तैयार नेईं।';

  @override
  String get familyTreeLogoLabel => 'परिवार बिरख लोगो';

  @override
  String get familyIllustrationLabel => 'परिवार बिरख मूरत';

  @override
  String get joinRequestsTooltip => 'शामिल होने दी अरजियां';

  @override
  String get addRelative => 'रिश्तेदार जोड़ो';

  @override
  String get noFamilyMembersYet => 'अजें कोई परिवार सदस्य नेईं';

  @override
  String get vanshavaliSubtitle => 'पीढ़ी-दर-पीढ़ी परिवार इतिहास';

  @override
  String get familyDetailsTitle => 'परिवार वेरवा';

  @override
  String get familyField => 'परिवार';

  @override
  String get familyVanshavali => 'पारिवारिक वंशावली';

  @override
  String get kulSurname => 'कुल / गोत';

  @override
  String get gotra => 'गोत्र';

  @override
  String get nativeVillage => 'मूल ग्रां';

  @override
  String get printSavePdf => 'प्रिंट / PDF सहेजो';

  @override
  String get preparingPdf => 'तैयार होआ करदा…';

  @override
  String get editDetails => 'वेरवा बदलो';

  @override
  String get printFailed => 'वंशावली प्रिंट नेईं होई सकी।';

  @override
  String get familyMembersTitle => 'परिवार दे सदस्य';

  @override
  String get familyMembersSubtitle => 'तुंदे परिवार दे सारे सदस्य';

  @override
  String get searchMembersHint => 'नां, रिश्ते जां थां कन्नै खोजो';

  @override
  String get clearSearch => 'खोज साफ करो';

  @override
  String get filterMembers => 'सदस्य छांटो';

  @override
  String get showAll => 'सारे दस्सो';

  @override
  String get noMatchingMembers => 'कोई मिलता सदस्य नेईं लब्भा।';

  @override
  String get allMembers => 'सारे सदस्य';

  @override
  String get generationHeading => 'पीढ़ी';

  @override
  String get genderHeading => 'लिंग';

  @override
  String get relationshipHeading => 'रिश्ता';

  @override
  String get personNoLongerInTree => 'एह् माह्णू हून तुंदे बिरख च नेईं।';

  @override
  String get deletePersonTitle => 'माह्णू हटाओ?';

  @override
  String deletePersonBody(String name) {
    return '$name गी हटाना ते सारे जोड़ मिटाने?';
  }

  @override
  String personDeleted(String name) {
    return '$name हटाया गेआ।';
  }

  @override
  String get editProfileDetails => 'प्रोफाइल वेरवा बदलो';

  @override
  String get quickAddRelative => 'तुरंत रिश्तेदार जोड़ो';

  @override
  String quickAddRelation(String relation) {
    return '$relation जोड़ो';
  }

  @override
  String get profileInformation => 'प्रोफाइल जानकारी';

  @override
  String get parents => 'मां-प्यो';

  @override
  String get spouses => 'साथी';

  @override
  String get children => 'नियाने';

  @override
  String get siblings => 'भ्रा-भैन';

  @override
  String get readOnlyRecordNote =>
      'सिर्फ ओह् सदस्य बदल सकदा जिस एह् रिकॉर्ड जोड़ेआ जां दावा कीता ऐ।';

  @override
  String get born => 'जन्म';

  @override
  String get dateOfBirth => 'जन्म तरीख';

  @override
  String get birthplace => 'जन्म थां';

  @override
  String get marriageDate => 'ब्याह तरीख';

  @override
  String get married => 'ब्याह';

  @override
  String get deathDate => 'मरण तरीख';

  @override
  String get died => 'मरण';

  @override
  String get currentPlace => 'हुन दी थां';

  @override
  String get livesIn => 'रौंह्दा ऐ';

  @override
  String get maidenName => 'पेके दा नां';

  @override
  String get parentsVillage => 'मां-प्यो दा ग्रां';

  @override
  String get spouseCountLabel => 'साथी';

  @override
  String get notes => 'टिप्पणी';

  @override
  String get son => 'पुत्तर';

  @override
  String get daughter => 'धी';

  @override
  String get child => 'नियाना';

  @override
  String get brother => 'भ्रा';

  @override
  String get sister => 'भैन';

  @override
  String get sibling => 'भ्रा/भैन';

  @override
  String get spouse => 'साथी';

  @override
  String get father => 'प्यो';

  @override
  String get mother => 'मां';

  @override
  String get relativeDefault => 'रिश्तेदार';

  @override
  String get genderUnspecified => 'दस्सेआ नेईं';

  @override
  String get genderFemale => 'जनानी';

  @override
  String get genderMale => 'मरद';

  @override
  String get genderOther => 'होर';

  @override
  String get parentBiological => 'असली';

  @override
  String get parentAdoptive => 'गोद लेआ';

  @override
  String get parentStep => 'सौतेला';

  @override
  String get addRelativeSubtitle => 'अपने परिवार बिरख च सदस्य जोड़ो';

  @override
  String get relativeOf => 'कुसदा रिश्तेदार';

  @override
  String get choosePersonError => 'इक माह्णू चुनो।';

  @override
  String get selectRelationship => 'रिश्ता चुनो';

  @override
  String missingParentWarning(String name) {
    return '$name दे मां-प्यो दर्ज नेईं। भ्रा-भैन जोड़ने थमां पैह्लें प्यो जां मां जोड़ो।';
  }

  @override
  String get thisPerson => 'एह् माह्णू';

  @override
  String get parentLinkType => 'मां-प्यो जोड़ किस्म';

  @override
  String get profileDetails => 'प्रोफाइल वेरवा';

  @override
  String get linkExistingMember => 'बिरख च पैह्लें मौजूद सदस्य जोड़ो';

  @override
  String get personLabel => 'माह्णू';

  @override
  String get additionalVanshavaliDetails => 'होर वंशावली वेरवा';

  @override
  String get relativeSaved => 'रिश्तेदार सहेजा गेआ।';

  @override
  String get possibleDuplicate => 'दोहरा नां संभव';

  @override
  String get duplicateExistsMsg =>
      'तुंदे बिरख च इस नां दा माह्णू पैह्लें थमां ऐ।';

  @override
  String get useAction => 'वरतो';

  @override
  String get createNewAnyway => 'फेर बी नमां बनाओ';

  @override
  String get fullNameRequired => 'पूरा नां *';

  @override
  String get nameRequiredError => 'नां जरूरी ऐ।';

  @override
  String clearField(String label) {
    return '$label साफ करो';
  }

  @override
  String editPersonTitle(String name) {
    return '$name बदलो';
  }

  @override
  String get changesSaved => 'तब्दीलियां सहेजियां गेइयां।';

  @override
  String get familyDetailsSaved => 'परिवार वेरवा सहेजा गेआ।';

  @override
  String get vanshavaliTitleField => 'वंशावली सिरनावां';

  @override
  String get district => 'जिला';

  @override
  String get taluka => 'तहसील';

  @override
  String get nativeVillageHelper => 'सूची थमां चुनो जां होर ग्रां लिखो';

  @override
  String get joinRequestsTitle => 'शामिल होने दी अरजियां';

  @override
  String get noPendingRequests => 'कोई बाकी अरजी नेईं।';

  @override
  String wantsToJoinTree(String name) {
    return '$name रूप च तुंदे बिरख च शामिल होना चांह्दा';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name दे रिकॉर्ड पर दावा करना चांह्दा';
  }

  @override
  String sentOnDate(String date) {
    return '$date गी भेजेआ';
  }

  @override
  String get reject => 'रद्द करो';

  @override
  String get approve => 'मंजूर करो';

  @override
  String get requestRejected => 'अरजी रद्द होई।';

  @override
  String get requestApproved => 'अरजी मंजूर होई।';

  @override
  String get waitingForApproval => 'मंजूरी दा इंतजार';

  @override
  String get vanshavaliSetup => 'वंशावली सेटअप';

  @override
  String get pendingApprovalMessage =>
      'तुंदी अरजी भेजी गेई ऐ। मंजूरी तक नां नेईं दिखङन।';

  @override
  String get checkApprovalStatus => 'मंजूरी हालत दिक्खो';

  @override
  String get aboutYou => 'तुंदे बारे च';

  @override
  String get identifyFamilyChain => 'अपनी परिवार कड़ी पछाणो';

  @override
  String get identifyFamilyChainHint =>
      'प्यो दे नां जां जन्म तरीख कन्नै तुंदा रिकॉर्ड लब्भी सकदा ऐ।';

  @override
  String get fathersName => 'प्यो दा नां';

  @override
  String get familyOrigin => 'परिवार मूल';

  @override
  String get isThisYou => 'क्या एह् तुस ओ?';

  @override
  String get matchingRecordsFound => 'मिलदे रिकॉर्ड लब्भे न। पक्का करो।';

  @override
  String fatherValue(String name) {
    return 'प्यो: $name';
  }

  @override
  String kulValue(String kul) {
    return 'कुल: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'गोत्र: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ग्रां: $village';
  }

  @override
  String get yesThisIsMe => 'आहो, एह् मैं आं';

  @override
  String get searchByVillage => 'ग्रां कन्नै खोजो';

  @override
  String get searchVanshavaliByVillage => 'ग्रां अनुसार वंशावली खोजो';

  @override
  String get matchingFamilies => 'मिलदे परिवार';

  @override
  String get noMatchingVanshavali =>
      'इस ग्रां च जां नेड़े कोई वंशावली नेईं लब्भी।';

  @override
  String get nearbyFamilies => 'नेड़े दे ग्राएं दे परिवार:';

  @override
  String familyNamedKul(String kul) {
    return '$kul परिवार';
  }

  @override
  String generationsCount(int count) {
    return 'पीढ़ियां: $count';
  }

  @override
  String get requestToJoin => 'शामिल होने दी अरजी';

  @override
  String get startNewVanshavali => 'नमीं वंशावली शुरू करो';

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
  String get uploadPhoto => 'फ़ोटो अपलोड करें';

  @override
  String get chooseFromGalleryOrCamera => 'गैलरी या कैमरे से चुनें';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get changePhoto => 'फ़ोटो बदलें';

  @override
  String get removePhoto => 'फ़ोटो हटाएं';

  @override
  String get removePhotoTitle => 'फ़ोटो हटाएं?';

  @override
  String get removePhotoBody =>
      'इससे अपलोड किया गया फ़ोटो हट जाएगा और नाम के आद्याक्षर दिखाई देंगे।';

  @override
  String get photoUpdated => 'फ़ोटो अपडेट हो गया।';

  @override
  String get photoRemoved => 'फ़ोटो हटा दिया गया।';

  @override
  String get photoUploadFailed =>
      'फ़ोटो अपलोड विफल रहा। सदस्य का विवरण सहेज लिया गया है—आप पुनः प्रयास कर सकते हैं।';

  @override
  String get retryPhotoUpload => 'फ़ोटो अपलोड पुनः प्रयास करें';

  @override
  String get cropPhoto => 'फ़ोटो क्रॉप करें';

  @override
  String get saveMember => 'सदस्य सहेजें';

  @override
  String get personalDetails => 'व्यक्तिगत विवरण';

  @override
  String get relationshipDetails => 'रिश्ते का विवरण';

  @override
  String get photoPickFailed => 'चयनित छवि लोड नहीं हो सकी।';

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
      'Your AccGenea account will be deleted permanently and you will be signed out. If you are the only member of your family tree, the tree and all its records are deleted too. If the tree has other members, its records stay in the tree. This cannot be undone.';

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
