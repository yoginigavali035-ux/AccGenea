// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रूट्स एण्ड ब्रान्चेस';

  @override
  String get familyTree => 'परिवार वृक्ष';

  @override
  String get vanshavali => 'वंशावली';

  @override
  String get treeTab => 'वृक्ष';

  @override
  String get listTab => 'सूची';

  @override
  String get cancel => 'रद्द गर्नुहोस्';

  @override
  String get close => 'बन्द गर्नुहोस्';

  @override
  String get save => 'सुरक्षित गर्नुहोस्';

  @override
  String get saveChanges => 'परिवर्तन सुरक्षित गर्नुहोस्';

  @override
  String get saveDetails => 'विवरण सुरक्षित गर्नुहोस्';

  @override
  String get saving => 'सुरक्षित गरिँदैछ...';

  @override
  String get delete => 'मेटाउनुहोस्';

  @override
  String get edit => 'सम्पादन गर्नुहोस्';

  @override
  String get retry => 'पुनः प्रयास गर्नुहोस्';

  @override
  String get tryAgain => 'फेरि प्रयास गर्नुहोस्';

  @override
  String get refresh => 'ताजा पार्नुहोस्';

  @override
  String get back => 'पछाडि';

  @override
  String get search => 'खोज्नुहोस्';

  @override
  String get continueLabel => 'जारी राख्नुहोस्';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get none => 'कुनै पनि होइन';

  @override
  String get noneRecorded => 'कुनै विवरण दर्ता छैन।';

  @override
  String get notSelected => 'छनोट गरिएको छैन';

  @override
  String get youBadge => 'तपाईं';

  @override
  String get unlinked => 'नजोडिएको';

  @override
  String get unlinkedMembers => 'नजोडिएका सदस्यहरू';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्यहरू',
      one: '1 सदस्य',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total मध्ये $shown सदस्यहरू';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्यहरू देखाउनुहोस्',
      one: '1 सदस्य देखाउनुहोस्',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'पुस्ता $n';
  }

  @override
  String genShort(int n) {
    return 'पुस्ता $n';
  }

  @override
  String allCount(int count) {
    return 'सबै ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पुस्ता $n ($count)';
  }

  @override
  String get generationOldest => 'पुस्ता 1 — सबैभन्दा पुराना ज्ञात पुर्खाहरू';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सन्तानहरू',
      one: '1 सन्तान',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names का सन्तानहरू';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents का $count सन्तानहरू',
      one: '$parents को 1 सन्तान',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'अभिभावक दर्ता छैनन्';

  @override
  String parentsLabel(String names) {
    return 'अभिभावक: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'जीवनसाथी: $names';
  }

  @override
  String get marriedTo => 'विवाहित';

  @override
  String get accountAndOptions => 'खाता र विकल्पहरू';

  @override
  String get myProfile => 'मेरो प्रोफाइल';

  @override
  String get editFamilyDetails => 'पारिवारिक विवरण सम्पादन गर्नुहोस्';

  @override
  String get language => 'भाषा';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट गर्ने?';

  @override
  String get signOutConfirmBody =>
      'के तपाईं साँच्चै आफ्नो खाताबाट साइन आउट गर्न चाहनुहुन्छ?';

  @override
  String get chooseLanguage => 'भाषा छान्नुहोस्';

  @override
  String get selectPreferredLanguage => 'आफ्नो मनपर्ने भाषा छान्नुहोस्।';

  @override
  String get searchLanguageHint => 'भाषा खोज्नुहोस्';

  @override
  String get noMatchingLanguages => 'मिल्दो भाषा फेला परेन।';

  @override
  String get applyLanguage => 'भाषा लागू गर्नुहोस्';

  @override
  String languageApplied(String language) {
    return 'भाषा $language मा अद्यावधिक गरियो।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'फेरि स्वागत छ';

  @override
  String get createAccountTitle => 'खाता बनाउनुहोस्';

  @override
  String get signInSubtitle =>
      'आफ्नो निजी परिवार वृक्ष हेर्न साइन इन गर्नुहोस्।';

  @override
  String get registerSubtitle =>
      'केही सेकेन्डमै आफ्नो परिवार वृक्ष सुरु गर्नुहोस् वा सामेल हुनुहोस्।';

  @override
  String get emailLabel => 'इमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्ड पुष्टि गर्नुहोस्';

  @override
  String get showPassword => 'पासवर्ड देखाउनुहोस्';

  @override
  String get hidePassword => 'पासवर्ड लुकाउनुहोस्';

  @override
  String get showConfirmPassword => 'पुष्टि पासवर्ड देखाउनुहोस्';

  @override
  String get hideConfirmPassword => 'पुष्टि पासवर्ड लुकाउनुहोस्';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccountButton => 'खाता बनाउनुहोस्';

  @override
  String get dontHaveAccount => 'खाता छैन? ';

  @override
  String get createOneAction => 'नयाँ बनाउनुहोस्';

  @override
  String get alreadyHaveAccount => 'पहिले नै खाता छ? ';

  @override
  String get invalidEmailError => 'मान्य इमेल ठेगाना प्रविष्ट गर्नुहोस्।';

  @override
  String get passwordRequiredError => 'पासवर्ड आवश्यक छ।';

  @override
  String get passwordLengthError => 'पासवर्ड कम्तीमा 6 अक्षरको हुनुपर्छ।';

  @override
  String get passwordsMismatchError => 'पासवर्ड मिलेनन्।';

  @override
  String get sessionExpired =>
      'तपाईंको सत्र समाप्त भयो। कृपया फेरि साइन इन गर्नुहोस्।';

  @override
  String get serverNotReady => 'सर्भर अझै तयार छैन।';

  @override
  String get familyTreeLogoLabel => 'परिवार वृक्ष लोगो';

  @override
  String get familyIllustrationLabel => 'परिवार वृक्ष चित्रण';

  @override
  String get joinRequestsTooltip => 'सामेल हुने अनुरोधहरू';

  @override
  String get addRelative => 'नातेदार थप्नुहोस्';

  @override
  String get noFamilyMembersYet => 'अझै परिवार सदस्यहरू छैनन्';

  @override
  String get vanshavaliSubtitle => 'पुस्ता-अनुसार पारिवारिक इतिहास';

  @override
  String get familyDetailsTitle => 'पारिवारिक विवरण';

  @override
  String get familyField => 'परिवार';

  @override
  String get familyVanshavali => 'पारिवारिक वंशावली';

  @override
  String get kulSurname => 'कुल / थर';

  @override
  String get gotra => 'गोत्र';

  @override
  String get nativeVillage => 'मूल गाउँ';

  @override
  String get printSavePdf => 'प्रिन्ट / PDF सुरक्षित गर्नुहोस्';

  @override
  String get preparingPdf => 'तयार हुँदैछ…';

  @override
  String get editDetails => 'विवरण सम्पादन गर्नुहोस्';

  @override
  String get printFailed => 'वंशावली प्रिन्ट गर्न सकिएन।';

  @override
  String get familyMembersTitle => 'परिवारका सदस्यहरू';

  @override
  String get familyMembersSubtitle => 'तपाईंको परिवारका सबै सदस्यहरू';

  @override
  String get searchMembersHint => 'नाम, नाता वा स्थानबाट खोज्नुहोस्';

  @override
  String get clearSearch => 'खोज मेटाउनुहोस्';

  @override
  String get filterMembers => 'सदस्य फिल्टर गर्नुहोस्';

  @override
  String get showAll => 'सबै देखाउनुहोस्';

  @override
  String get noMatchingMembers => 'मिल्दो सदस्य भेटिएन।';

  @override
  String get allMembers => 'सबै सदस्यहरू';

  @override
  String get generationHeading => 'पुस्ता';

  @override
  String get genderHeading => 'लिङ्ग';

  @override
  String get relationshipHeading => 'नाता';

  @override
  String get personNoLongerInTree => 'यो व्यक्ति अब तपाईंको वृक्षमा हुनुहुन्न।';

  @override
  String get deletePersonTitle => 'व्यक्ति मेटाउने?';

  @override
  String deletePersonBody(String name) {
    return '$name लाई मेटाउने र सबै लिंकहरू हटाउने?';
  }

  @override
  String personDeleted(String name) {
    return '$name मेटाइयो।';
  }

  @override
  String get editProfileDetails => 'प्रोफाइल विवरण सम्पादन गर्नुहोस्';

  @override
  String get quickAddRelative => 'छिटो नातेदार थप्नुहोस्';

  @override
  String quickAddRelation(String relation) {
    return '$relation थप्नुहोस्';
  }

  @override
  String get profileInformation => 'प्रोफाइल जानकारी';

  @override
  String get parents => 'अभिभावक';

  @override
  String get spouses => 'जीवनसाथी';

  @override
  String get children => 'सन्तानहरू';

  @override
  String get siblings => 'दाजुभाइ दिदीबहिनी';

  @override
  String get readOnlyRecordNote =>
      'यो अभिलेख थप्ने वा दाबी गर्ने सदस्यले मात्र सम्पादन गर्न सक्छन्।';

  @override
  String get born => 'जन्म';

  @override
  String get dateOfBirth => 'जन्म मिति';

  @override
  String get birthplace => 'जन्म स्थान';

  @override
  String get marriageDate => 'विवाह मिति';

  @override
  String get married => 'विवाह';

  @override
  String get deathDate => 'मृत्यु मिति';

  @override
  String get died => 'निधन';

  @override
  String get currentPlace => 'हालको स्थान';

  @override
  String get livesIn => 'बसोबास';

  @override
  String get maidenName => 'माइती नाम';

  @override
  String get parentsVillage => 'अभिभावकको गाउँ';

  @override
  String get spouseCountLabel => 'जीवनसाथी';

  @override
  String get notes => 'टिप्पणीहरू';

  @override
  String get son => 'छोरा';

  @override
  String get daughter => 'छोरी';

  @override
  String get child => 'सन्तान';

  @override
  String get brother => 'दाजु/भाइ';

  @override
  String get sister => 'दिदी/बहिनी';

  @override
  String get sibling => 'दाजुभाइ/दिदीबहिनी';

  @override
  String get spouse => 'जीवनसाथी';

  @override
  String get father => 'बुवा';

  @override
  String get mother => 'आमा';

  @override
  String get relativeDefault => 'नातेदार';

  @override
  String get genderUnspecified => 'उल्लेख नभएको';

  @override
  String get genderFemale => 'महिला';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderOther => 'अन्य';

  @override
  String get parentBiological => 'जैविक';

  @override
  String get parentAdoptive => 'दत्तक';

  @override
  String get parentStep => 'सौतेनी';

  @override
  String get addRelativeSubtitle => 'आफ्नो परिवार वृक्षमा सदस्य जोड्नुहोस्';

  @override
  String get relativeOf => 'कसको नातेदार';

  @override
  String get choosePersonError => 'कृपया व्यक्ति छान्नुहोस्।';

  @override
  String get selectRelationship => 'नाता छान्नुहोस्';

  @override
  String missingParentWarning(String name) {
    return '$name का अभिभावक अझै दर्ता छैनन्। दाजुभाइ दिदीबहिनी थप्न पहिले बुवा वा आमा थप्नुहोस्।';
  }

  @override
  String get thisPerson => 'यो व्यक्ति';

  @override
  String get parentLinkType => 'अभिभावक सम्बन्ध प्रकार';

  @override
  String get profileDetails => 'प्रोफाइल विवरण';

  @override
  String get linkExistingMember => 'वृक्षमा पहिले नै रहेका सदस्यलाई जोड्नुहोस्';

  @override
  String get personLabel => 'व्यक्ति';

  @override
  String get additionalVanshavaliDetails => 'थप वंशावली विवरण';

  @override
  String get relativeSaved => 'नातेदार सुरक्षित गरियो।';

  @override
  String get possibleDuplicate => 'सम्भावित दोहोरिएको नाम';

  @override
  String get duplicateExistsMsg =>
      'तपाईंको वृक्षमा यो नामको व्यक्ति पहिले नै छ।';

  @override
  String get useAction => 'प्रयोग गर्नुहोस्';

  @override
  String get createNewAnyway => 'तैपनि नयाँ बनाउनुहोस्';

  @override
  String get fullNameRequired => 'पूरा नाम *';

  @override
  String get nameRequiredError => 'नाम आवश्यक छ।';

  @override
  String clearField(String label) {
    return '$label मेटाउनुहोस्';
  }

  @override
  String editPersonTitle(String name) {
    return '$name सम्पादन गर्नुहोस्';
  }

  @override
  String get changesSaved => 'परिवर्तनहरू सुरक्षित गरियो।';

  @override
  String get familyDetailsSaved => 'पारिवारिक विवरण सुरक्षित गरियो।';

  @override
  String get vanshavaliTitleField => 'वंशावली शीर्षक';

  @override
  String get district => 'जिल्ला';

  @override
  String get taluka => 'तालुका';

  @override
  String get nativeVillageHelper =>
      'सूचीबाट छान्नुहोस् वा अर्को गाउँ लेख्नुहोस्';

  @override
  String get joinRequestsTitle => 'सामेल हुने अनुरोधहरू';

  @override
  String get noPendingRequests => 'कुनै बाँकी अनुरोध छैन।';

  @override
  String wantsToJoinTree(String name) {
    return '$name को रूपमा तपाईंको वृक्षमा सामेल हुन चाहनुहुन्छ';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name को अभिलेखमा दाबी गर्न चाहनुहुन्छ';
  }

  @override
  String sentOnDate(String date) {
    return '$date मा पठाइएको';
  }

  @override
  String get reject => 'अस्वीकार गर्नुहोस्';

  @override
  String get approve => 'स्वीकार गर्नुहोस्';

  @override
  String get requestRejected => 'अनुरोध अस्वीकार गरियो।';

  @override
  String get requestApproved => 'अनुरोध स्वीकार गरियो।';

  @override
  String get waitingForApproval => 'स्वीकृतिको प्रतीक्षामा';

  @override
  String get vanshavaliSetup => 'वंशावली सेटअप';

  @override
  String get pendingApprovalMessage =>
      'साझा वंशावलीमा सामेल हुने तपाईंको अनुरोध पठाइएको छ। स्वीकृत नभएसम्म सदस्य नाम वा वृक्ष डेटा देखिने छैन।';

  @override
  String get checkApprovalStatus => 'स्वीकृति स्थिति जाँच्नुहोस्';

  @override
  String get aboutYou => 'तपाईंको बारेमा';

  @override
  String get identifyFamilyChain => 'आफ्नो पारिवारिक शृङ्खला पहिचान गर्नुहोस्';

  @override
  String get identifyFamilyChainHint =>
      'यदि परिवारको सदस्यले तपाईंलाई पहिले नै थप्नुभएको छ भने बुवाको नाम वा जन्म मितिले खोज्न मद्दत गर्छ।';

  @override
  String get fathersName => 'बुवाको नाम';

  @override
  String get familyOrigin => 'पारिवारिक मूल';

  @override
  String get isThisYou => 'के यो तपाईं हुनुहुन्छ?';

  @override
  String get matchingRecordsFound =>
      'विद्यमान वंशावलीमा मिल्दो अभिलेख फेला पर्यो। सामेल अनुरोध पठाउन पुष्टि गर्नुहोस्।';

  @override
  String fatherValue(String name) {
    return 'बुवा: $name';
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
    return 'गाउँ: $village';
  }

  @override
  String get yesThisIsMe => 'हो, यो म हुँ';

  @override
  String get searchByVillage => 'गाउँबाट खोज्नुहोस्';

  @override
  String get searchVanshavaliByVillage => 'गाउँ अनुसार वंशावली खोज्नुहोस्';

  @override
  String get matchingFamilies => 'मिल्दा परिवारहरू';

  @override
  String get noMatchingVanshavali => 'यो गाउँ वा नजिकै मिल्दो वंशावली भेटिएन।';

  @override
  String get nearbyFamilies => 'ठ्याक्कै मिलेन। नजिकका गाउँका परिवारहरू:';

  @override
  String familyNamedKul(String kul) {
    return '$kul परिवार';
  }

  @override
  String generationsCount(int count) {
    return 'पुस्ताहरू: $count';
  }

  @override
  String get requestToJoin => 'सामेल हुन अनुरोध गर्नुहोस्';

  @override
  String get startNewVanshavali => 'नयाँ वंशावली सुरु गर्नुहोस्';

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
  String get uploadPhoto => 'फोटो अपलोड गर्नुहोस्';

  @override
  String get chooseFromGalleryOrCamera => 'ग्यालेरी वा क्यामेराबाट छान्नुहोस्';

  @override
  String get camera => 'क्यामेरा';

  @override
  String get gallery => 'ग्यालेरी';

  @override
  String get changePhoto => 'फोटो बदल्नुहोस्';

  @override
  String get removePhoto => 'फोटो हटाउनुहोस्';

  @override
  String get removePhotoTitle => 'फोटो हटाउने?';

  @override
  String get removePhotoBody =>
      'यसले अपलोड गरिएको फोटो हटाउनेछ र आद्याक्षर देखाउनेछ।';

  @override
  String get photoUpdated => 'फोटो अद्यावधिक भयो।';

  @override
  String get photoRemoved => 'फोटो हटाइयो।';

  @override
  String get photoUploadFailed =>
      'फोटो अपलोड असफल भयो। सदस्यको विवरण सुरक्षित छ—पुनः प्रयास गर्नुहोस्।';

  @override
  String get retryPhotoUpload => 'फोटो अपलोड पुनः प्रयास गर्नुहोस्';

  @override
  String get cropPhoto => 'फोटो क्रप गर्नुहोस्';

  @override
  String get saveMember => 'सदस्य सुरक्षित गर्नुहोस्';

  @override
  String get personalDetails => 'व्यक्तिगत विवरण';

  @override
  String get relationshipDetails => 'सम्बन्ध विवरण';

  @override
  String get photoPickFailed => 'छानिएको छवि लोड गर्न सकिएन।';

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
