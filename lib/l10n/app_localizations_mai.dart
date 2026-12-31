// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maithili (`mai`).
class AppLocalizationsMai extends AppLocalizations {
  AppLocalizationsMai([String locale = 'mai']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रूट्स आ ब्रांचेज';

  @override
  String get familyTree => 'परिवार वृक्ष';

  @override
  String get vanshavali => 'वंशावली';

  @override
  String get treeTab => 'वृक्ष';

  @override
  String get listTab => 'सूची';

  @override
  String get cancel => 'रद्द करू';

  @override
  String get close => 'बंद करू';

  @override
  String get save => 'सहेजू';

  @override
  String get saveChanges => 'परिवर्तन सहेजू';

  @override
  String get saveDetails => 'विवरण सहेजू';

  @override
  String get saving => 'सहेजल जा रहल अछि...';

  @override
  String get delete => 'हटाबू';

  @override
  String get edit => 'संपादित करू';

  @override
  String get retry => 'फेर प्रयास करू';

  @override
  String get tryAgain => 'फेर सँ प्रयास करू';

  @override
  String get refresh => 'ताजा करू';

  @override
  String get back => 'पाछाँ';

  @override
  String get search => 'खोजू';

  @override
  String get continueLabel => 'आगाँ बढ़ू';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get none => 'किछु नहि';

  @override
  String get noneRecorded => 'कोनो विवरण दर्ज नहि अछि।';

  @override
  String get notSelected => 'चयनित नहि';

  @override
  String get youBadge => 'अहाँ';

  @override
  String get unlinked => 'असंबद्ध';

  @override
  String get unlinkedMembers => 'असंबद्ध सदस्य';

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
    return '$total मे सँ $shown सदस्य';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य देखाबू',
      one: '1 सदस्य देखाबू',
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
    return 'सभ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पीढ़ी $n ($count)';
  }

  @override
  String get generationOldest => 'पीढ़ी 1 — सभसँ पुरान ज्ञात पूर्वज';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संतान',
      one: '1 संतान',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names केर संतान';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents केर $count संतान',
      one: '$parents केर 1 संतान',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'माता-पिता दर्ज नहि छथि';

  @override
  String parentsLabel(String names) {
    return 'माता-पिता: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'जीवनसाथी: $names';
  }

  @override
  String get marriedTo => 'विवाहित';

  @override
  String get accountAndOptions => 'खाता आ विकल्प';

  @override
  String get myProfile => 'हमर प्रोफाइल';

  @override
  String get editFamilyDetails => 'परिवार विवरण संपादित करू';

  @override
  String get language => 'भाषा';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट करी?';

  @override
  String get signOutConfirmBody =>
      'की अहाँ सचमुच अपन खाता सँ साइन आउट करय चाहैत छी?';

  @override
  String get chooseLanguage => 'भाषा चुनू';

  @override
  String get selectPreferredLanguage => 'अपन पसंदीदा भाषा चुनू।';

  @override
  String get searchLanguageHint => 'भाषा खोजू';

  @override
  String get noMatchingLanguages => 'कोनो मिलैत-जुलैत भाषा नहि भेटल।';

  @override
  String get applyLanguage => 'भाषा लागू करू';

  @override
  String languageApplied(String language) {
    return 'भाषा बदलिकय $language कएल गेल।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'फेर स्वागत अछि';

  @override
  String get createAccountTitle => 'खाता बनाबू';

  @override
  String get signInSubtitle => 'अपन निजी परिवार वृक्ष देखबाक लेल साइन इन करू।';

  @override
  String get registerSubtitle =>
      'किछु सेकंड मे अपन परिवार वृक्ष शुरू वा जुड़ू।';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्ड पुष्टि करू';

  @override
  String get showPassword => 'पासवर्ड देखाबू';

  @override
  String get hidePassword => 'पासवर्ड नुकाबू';

  @override
  String get showConfirmPassword => 'पुष्टि पासवर्ड देखाबू';

  @override
  String get hideConfirmPassword => 'पुष्टि पासवर्ड नुकाबू';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccountButton => 'खाता बनाबू';

  @override
  String get dontHaveAccount => 'खाता नहि अछि? ';

  @override
  String get createOneAction => 'नव बनाबू';

  @override
  String get alreadyHaveAccount => 'पहिने सँ खाता अछि? ';

  @override
  String get invalidEmailError => 'मान्य ईमेल पता दर्ज करू।';

  @override
  String get passwordRequiredError => 'पासवर्ड आवश्यक अछि।';

  @override
  String get passwordLengthError => 'पासवर्ड कम सँ कम 6 अक्षरक होयबाक चाही।';

  @override
  String get passwordsMismatchError => 'पासवर्ड मेल नहि खाइत अछि।';

  @override
  String get sessionExpired => 'अहाँक सत्र समाप्त भ गेल। फेर साइन इन करू।';

  @override
  String get serverNotReady => 'सर्वर अखन तैयार नहि अछि।';

  @override
  String get familyTreeLogoLabel => 'परिवार वृक्ष लोगो';

  @override
  String get familyIllustrationLabel => 'परिवार वृक्ष चित्र';

  @override
  String get joinRequestsTooltip => 'जुड़बाक अनुरोध';

  @override
  String get addRelative => 'संबंधी जोड़ू';

  @override
  String get noFamilyMembersYet => 'अखन धरि कोनो सदस्य नहि अछि';

  @override
  String get vanshavaliSubtitle => 'पीढ़ी-दर-पीढ़ी पारिवारिक इतिहास';

  @override
  String get familyDetailsTitle => 'परिवार विवरण';

  @override
  String get familyField => 'परिवार';

  @override
  String get familyVanshavali => 'पारिवारिक वंशावली';

  @override
  String get kulSurname => 'कुल / उपनाम';

  @override
  String get gotra => 'गोत्र';

  @override
  String get nativeVillage => 'मूल गाम';

  @override
  String get printSavePdf => 'प्रिंट / PDF सहेजू';

  @override
  String get preparingPdf => 'तैयार भ रहल अछि…';

  @override
  String get editDetails => 'विवरण संपादित करू';

  @override
  String get printFailed => 'वंशावली प्रिंट नहि भ सकल।';

  @override
  String get familyMembersTitle => 'परिवारक सदस्य';

  @override
  String get familyMembersSubtitle => 'अहाँक परिवारक सभ सदस्य';

  @override
  String get searchMembersHint => 'नाम, संबंध वा स्थान सँ खोजू';

  @override
  String get clearSearch => 'खोज साफ करू';

  @override
  String get filterMembers => 'सदस्य फिल्टर करू';

  @override
  String get showAll => 'सभ देखाबू';

  @override
  String get noMatchingMembers => 'मिलैत-जुलैत सदस्य नहि भेटल।';

  @override
  String get allMembers => 'सभ सदस्य';

  @override
  String get generationHeading => 'पीढ़ी';

  @override
  String get genderHeading => 'लिंग';

  @override
  String get relationshipHeading => 'संबंध';

  @override
  String get personNoLongerInTree => 'ई व्यक्ति आब अहाँक वृक्ष मे नहि छथि।';

  @override
  String get deletePersonTitle => 'व्यक्ति केँ हटाबी?';

  @override
  String deletePersonBody(String name) {
    return 'की $name केँ हटाबी आ हुनक सभ लिंक मिटाबी?';
  }

  @override
  String personDeleted(String name) {
    return '$name हटाओल गेल।';
  }

  @override
  String get editProfileDetails => 'प्रोफाइल विवरण संपादित करू';

  @override
  String get quickAddRelative => 'झटपट संबंधी जोड़ू';

  @override
  String quickAddRelation(String relation) {
    return '$relation जोड़ू';
  }

  @override
  String get profileInformation => 'प्रोफाइल जानकारी';

  @override
  String get parents => 'माता-पिता';

  @override
  String get spouses => 'जीवनसाथी';

  @override
  String get children => 'संतान';

  @override
  String get siblings => 'भाइ-बहिन';

  @override
  String get readOnlyRecordNote =>
      'केवल ओही सदस्य संपादित क सकैत छथि जे ई रिकॉर्ड जोड़लन्हि वा दावा कएलन्हि।';

  @override
  String get born => 'जन्म';

  @override
  String get dateOfBirth => 'जन्म तिथि';

  @override
  String get birthplace => 'जन्म स्थान';

  @override
  String get marriageDate => 'विवाह तिथि';

  @override
  String get married => 'विवाह';

  @override
  String get deathDate => 'मृत्यु तिथि';

  @override
  String get died => 'निधन';

  @override
  String get currentPlace => 'वर्तमान स्थान';

  @override
  String get livesIn => 'निवास';

  @override
  String get maidenName => 'नैहरक नाम';

  @override
  String get parentsVillage => 'माता-पिताक गाम';

  @override
  String get spouseCountLabel => 'जीवनसाथी';

  @override
  String get notes => 'टिप्पणी';

  @override
  String get son => 'पुत्र';

  @override
  String get daughter => 'पुत्री';

  @override
  String get child => 'संतान';

  @override
  String get brother => 'भाइ';

  @override
  String get sister => 'बहिन';

  @override
  String get sibling => 'भाइ/बहिन';

  @override
  String get spouse => 'जीवनसाथी';

  @override
  String get father => 'पिता';

  @override
  String get mother => 'माता';

  @override
  String get relativeDefault => 'संबंधी';

  @override
  String get genderUnspecified => 'निर्दिष्ट नहि';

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
  String get parentStep => 'सौतेल';

  @override
  String get addRelativeSubtitle => 'परिवार वृक्ष मे सदस्य जोड़ू';

  @override
  String get relativeOf => 'ककर संबंधी';

  @override
  String get choosePersonError => 'एकटा व्यक्ति चुनू।';

  @override
  String get selectRelationship => 'संबंध चुनू';

  @override
  String missingParentWarning(String name) {
    return '$name केर माता-पिता दर्ज नहि छथि। पहिने पिता वा माता जोड़ू।';
  }

  @override
  String get thisPerson => 'ई व्यक्ति';

  @override
  String get parentLinkType => 'माता-पिता संबंध प्रकार';

  @override
  String get profileDetails => 'प्रोफाइल विवरण';

  @override
  String get linkExistingMember => 'वृक्ष मे पहिने सँ मौजूद सदस्य केँ जोड़ू';

  @override
  String get personLabel => 'व्यक्ति';

  @override
  String get additionalVanshavaliDetails => 'अतिरिक्त वंशावली विवरण';

  @override
  String get relativeSaved => 'संबंधी सहेजल गेल।';

  @override
  String get possibleDuplicate => 'संभावित दोहराव';

  @override
  String get duplicateExistsMsg =>
      'अहाँक वृक्ष मे एहि नाम केर व्यक्ति पहिने सँ छथि।';

  @override
  String get useAction => 'उपयोग करू';

  @override
  String get createNewAnyway => 'तैयो नव बनाबू';

  @override
  String get fullNameRequired => 'पूरा नाम *';

  @override
  String get nameRequiredError => 'नाम आवश्यक अछि।';

  @override
  String clearField(String label) {
    return '$label साफ करू';
  }

  @override
  String editPersonTitle(String name) {
    return '$name संपादित करू';
  }

  @override
  String get changesSaved => 'परिवर्तन सहेजल गेल।';

  @override
  String get familyDetailsSaved => 'परिवार विवरण सहेजल गेल।';

  @override
  String get vanshavaliTitleField => 'वंशावली शीर्षक';

  @override
  String get district => 'जिला';

  @override
  String get taluka => 'प्रखंड / तालुका';

  @override
  String get nativeVillageHelper => 'सूची सँ चुनू वा दोसर गाम लिखू';

  @override
  String get joinRequestsTitle => 'जुड़बाक अनुरोध';

  @override
  String get noPendingRequests => 'कोनो लंबित अनुरोध नहि।';

  @override
  String wantsToJoinTree(String name) {
    return '$name रूप मे अहाँक वृक्ष मे जुड़य चाहैत छथि';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name केर रिकॉर्ड पर दावा करय चाहैत छथि';
  }

  @override
  String sentOnDate(String date) {
    return '$date केँ पठाओल गेल';
  }

  @override
  String get reject => 'अस्वीकार करू';

  @override
  String get approve => 'स्वीकार करू';

  @override
  String get requestRejected => 'अनुरोध अस्वीकार कएल गेल।';

  @override
  String get requestApproved => 'अनुरोध स्वीकार कएल गेल।';

  @override
  String get waitingForApproval => 'स्वीकृतिक प्रतीक्षा';

  @override
  String get vanshavaliSetup => 'वंशावली सेटअप';

  @override
  String get pendingApprovalMessage =>
      'अहाँक अनुरोध पठाओल गेल अछि। स्वीकृति धरि सदस्य नाम नहि देखायत।';

  @override
  String get checkApprovalStatus => 'स्वीकृति स्थिति जाँचू';

  @override
  String get aboutYou => 'अहाँक विषय मे';

  @override
  String get identifyFamilyChain => 'अपन पारिवारिक शृंखला पहचानू';

  @override
  String get identifyFamilyChainHint =>
      'पिताक नाम वा जन्म तिथि सँ पहिने जोड़ल गेल रिकॉर्ड भेट सकैत अछि।';

  @override
  String get fathersName => 'पिताक नाम';

  @override
  String get familyOrigin => 'पारिवारिक मूल';

  @override
  String get isThisYou => 'की ई अहाँ छी?';

  @override
  String get matchingRecordsFound => 'मिलैत रिकॉर्ड भेटल। पुष्टि करू।';

  @override
  String fatherValue(String name) {
    return 'पिता: $name';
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
    return 'गाम: $village';
  }

  @override
  String get yesThisIsMe => 'हँ, ई हम छी';

  @override
  String get searchByVillage => 'गाम सँ खोजू';

  @override
  String get searchVanshavaliByVillage => 'गाम अनुसार वंशावली खोजू';

  @override
  String get matchingFamilies => 'मिलैत परिवार';

  @override
  String get noMatchingVanshavali => 'एहि गाम मे वा लग मे वंशावली नहि भेटल।';

  @override
  String get nearbyFamilies => 'लगक गामक परिवार:';

  @override
  String familyNamedKul(String kul) {
    return '$kul परिवार';
  }

  @override
  String generationsCount(int count) {
    return 'पीढ़ी: $count';
  }

  @override
  String get requestToJoin => 'जुड़बाक अनुरोध करू';

  @override
  String get startNewVanshavali => 'नव वंशावली शुरू करू';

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
