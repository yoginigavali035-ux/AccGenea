// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रूट्स एंड ब्रांचेस';

  @override
  String get familyTree => 'परिवार वृक्ष';

  @override
  String get vanshavali => 'वंशावली';

  @override
  String get treeTab => 'वृक्ष';

  @override
  String get listTab => 'सूची';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get close => 'बंद करें';

  @override
  String get save => 'सहेजें';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get saveDetails => 'विवरण सहेजें';

  @override
  String get saving => 'सहेजा जा रहा है...';

  @override
  String get delete => 'हटाएं';

  @override
  String get edit => 'संपादित करें';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get tryAgain => 'फिर से प्रयास करें';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get back => 'वापस';

  @override
  String get search => 'खोजें';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get none => 'कोई नहीं';

  @override
  String get noneRecorded => 'कोई विवरण दर्ज नहीं है।';

  @override
  String get notSelected => 'चयनित नहीं';

  @override
  String get youBadge => 'आप';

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
    return '$total में से $shown सदस्य';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य दिखाएं',
      one: '1 सदस्य दिखाएं',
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
    return 'सभी ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पीढ़ी $n ($count)';
  }

  @override
  String get generationOldest => 'पीढ़ी 1 — सबसे पुराने ज्ञात पूर्वज';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संतानें',
      one: '1 संतान',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names की संतानें';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents की $count संतानें',
      one: '$parents की 1 संतान',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'माता-पिता दर्ज नहीं हैं';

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
  String get accountAndOptions => 'खाता और विकल्प';

  @override
  String get myProfile => 'मेरी प्रोफ़ाइल';

  @override
  String get editFamilyDetails => 'परिवार विवरण संपादित करें';

  @override
  String get language => 'भाषा';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट करें?';

  @override
  String get signOutConfirmBody =>
      'क्या आप वाकई अपने खाते से साइन आउट करना चाहते हैं?';

  @override
  String get chooseLanguage => 'भाषा चुनें';

  @override
  String get selectPreferredLanguage => 'अपनी पसंदीदा भाषा चुनें।';

  @override
  String get searchLanguageHint => 'भाषा खोजें';

  @override
  String get noMatchingLanguages => 'कोई मिलती-जुलती भाषा नहीं मिली।';

  @override
  String get applyLanguage => 'भाषा लागू करें';

  @override
  String languageApplied(String language) {
    return 'भाषा बदलकर $language कर दी गई है।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'वापसी पर स्वागत है';

  @override
  String get createAccountTitle => 'खाता बनाएं';

  @override
  String get signInSubtitle =>
      'अपने निजी परिवार वृक्ष को देखने के लिए साइन इन करें।';

  @override
  String get registerSubtitle =>
      'कुछ ही सेकंड में अपना परिवार वृक्ष शुरू करें या जुड़ें।';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्ड की पुष्टि करें';

  @override
  String get showPassword => 'पासवर्ड दिखाएं';

  @override
  String get hidePassword => 'पासवर्ड छिपाएं';

  @override
  String get showConfirmPassword => 'पुष्टि पासवर्ड दिखाएं';

  @override
  String get hideConfirmPassword => 'पुष्टि पासवर्ड छिपाएं';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccountButton => 'खाता बनाएं';

  @override
  String get dontHaveAccount => 'खाता नहीं है? ';

  @override
  String get createOneAction => 'नया बनाएं';

  @override
  String get alreadyHaveAccount => 'पहले से खाता है? ';

  @override
  String get invalidEmailError => 'कृपया मान्य ईमेल पता दर्ज करें।';

  @override
  String get passwordRequiredError => 'पासवर्ड आवश्यक है।';

  @override
  String get passwordLengthError => 'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए।';

  @override
  String get passwordsMismatchError => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get sessionExpired =>
      'आपका सत्र समाप्त हो गया है। कृपया पुनः साइन इन करें।';

  @override
  String get serverNotReady => 'सर्वर अभी तैयार नहीं है।';

  @override
  String get familyTreeLogoLabel => 'परिवार वृक्ष लोगो';

  @override
  String get familyIllustrationLabel => 'परिवार वृक्ष चित्रण';

  @override
  String get joinRequestsTooltip => 'जुड़ने के अनुरोध';

  @override
  String get addRelative => 'रिश्तेदार जोड़ें';

  @override
  String get noFamilyMembersYet => 'अभी कोई परिवार सदस्य नहीं है';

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
  String get nativeVillage => 'मूल गाँव';

  @override
  String get printSavePdf => 'प्रिंट / PDF सहेजें';

  @override
  String get preparingPdf => 'तैयार हो रहा है…';

  @override
  String get editDetails => 'विवरण संपादित करें';

  @override
  String get printFailed => 'वंशावली प्रिंट नहीं की जा सकी।';

  @override
  String get familyMembersTitle => 'परिवार के सदस्य';

  @override
  String get familyMembersSubtitle => 'आपके परिवार के सभी सदस्य';

  @override
  String get searchMembersHint => 'नाम, रिश्ते या स्थान से खोजें';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get filterMembers => 'सदस्य फ़िल्टर करें';

  @override
  String get showAll => 'सभी दिखाएं';

  @override
  String get noMatchingMembers => 'कोई मिलता-जुलता सदस्य नहीं मिला।';

  @override
  String get allMembers => 'सभी सदस्य';

  @override
  String get generationHeading => 'पीढ़ी';

  @override
  String get genderHeading => 'लिंग';

  @override
  String get relationshipHeading => 'रिश्ता';

  @override
  String get personNoLongerInTree => 'यह व्यक्ति अब आपके वृक्ष में नहीं है।';

  @override
  String get deletePersonTitle => 'व्यक्ति को हटाएं?';

  @override
  String deletePersonBody(String name) {
    return 'क्या $name को हटाएं और उनसे जुड़े सभी लिंक मिटाएं?';
  }

  @override
  String personDeleted(String name) {
    return '$name को हटा दिया गया।';
  }

  @override
  String get editProfileDetails => 'प्रोफ़ाइल विवरण संपादित करें';

  @override
  String get quickAddRelative => 'त्वरित रिश्तेदार जोड़ें';

  @override
  String quickAddRelation(String relation) {
    return '$relation जोड़ें';
  }

  @override
  String get profileInformation => 'प्रोफ़ाइल जानकारी';

  @override
  String get parents => 'माता-पिता';

  @override
  String get spouses => 'जीवनसाथी';

  @override
  String get children => 'संतानें';

  @override
  String get siblings => 'भाई-बहन';

  @override
  String get readOnlyRecordNote =>
      'केवल वही सदस्य इसे संपादित कर सकता है जिसने यह रिकॉर्ड जोड़ा या दावा किया है।';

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
  String get died => 'मृत्यु';

  @override
  String get currentPlace => 'वर्तमान स्थान';

  @override
  String get livesIn => 'निवास स्थान';

  @override
  String get maidenName => 'मायके का नाम';

  @override
  String get parentsVillage => 'माता-पिता का गाँव';

  @override
  String get spouseCountLabel => 'जीवनसाथी';

  @override
  String get notes => 'टिप्पणियाँ';

  @override
  String get son => 'पुत्र';

  @override
  String get daughter => 'पुत्री';

  @override
  String get child => 'संतान';

  @override
  String get brother => 'भाई';

  @override
  String get sister => 'बहन';

  @override
  String get sibling => 'भाई/बहन';

  @override
  String get spouse => 'जीवनसाथी';

  @override
  String get father => 'पिता';

  @override
  String get mother => 'माता';

  @override
  String get relativeDefault => 'रिश्तेदार';

  @override
  String get genderUnspecified => 'निर्दिष्ट नहीं';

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
  String get parentStep => 'सौतेला';

  @override
  String get addRelativeSubtitle => 'अपने परिवार वृक्ष में नया सदस्य जोड़ें';

  @override
  String get relativeOf => 'किसका रिश्तेदार';

  @override
  String get choosePersonError => 'कृपया एक व्यक्ति चुनें।';

  @override
  String get selectRelationship => 'रिश्ता चुनें';

  @override
  String missingParentWarning(String name) {
    return '$name के माता-पिता अभी दर्ज नहीं हैं। भाई-बहन जोड़ने के लिए पहले पिता या माता जोड़ें।';
  }

  @override
  String get thisPerson => 'यह व्यक्ति';

  @override
  String get parentLinkType => 'माता-पिता संबंध प्रकार';

  @override
  String get profileDetails => 'प्रोफ़ाइल विवरण';

  @override
  String get linkExistingMember => 'वृक्ष में पहले से मौजूद सदस्य को जोड़ें';

  @override
  String get personLabel => 'व्यक्ति';

  @override
  String get additionalVanshavaliDetails => 'अतिरिक्त वंशावली विवरण';

  @override
  String get relativeSaved => 'रिश्तेदार सहेजा गया।';

  @override
  String get possibleDuplicate => 'संभावित डुप्लिकेट';

  @override
  String get duplicateExistsMsg =>
      'आपके वृक्ष में इस नाम का व्यक्ति पहले से है।';

  @override
  String get useAction => 'उपयोग करें';

  @override
  String get createNewAnyway => 'फिर भी नया बनाएं';

  @override
  String get fullNameRequired => 'पूरा नाम *';

  @override
  String get nameRequiredError => 'नाम आवश्यक है।';

  @override
  String clearField(String label) {
    return '$label साफ़ करें';
  }

  @override
  String editPersonTitle(String name) {
    return '$name को संपादित करें';
  }

  @override
  String get changesSaved => 'बदलाव सहेजे गए।';

  @override
  String get familyDetailsSaved => 'परिवार विवरण सहेजा गया।';

  @override
  String get vanshavaliTitleField => 'वंशावली शीर्षक';

  @override
  String get district => 'जिला';

  @override
  String get taluka => 'तालुका';

  @override
  String get nativeVillageHelper => 'सूची से चुनें या दूसरा गाँव लिखें';

  @override
  String get joinRequestsTitle => 'जुड़ने के अनुरोध';

  @override
  String get noPendingRequests => 'कोई लंबित अनुरोध नहीं है।';

  @override
  String wantsToJoinTree(String name) {
    return '$name के रूप में आपके वृक्ष से जुड़ना चाहते हैं';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name के रिकॉर्ड पर दावा करना चाहते हैं';
  }

  @override
  String sentOnDate(String date) {
    return '$date को भेजा गया';
  }

  @override
  String get reject => 'अस्वीकार करें';

  @override
  String get approve => 'स्वीकार करें';

  @override
  String get requestRejected => 'अनुरोध अस्वीकार किया गया।';

  @override
  String get requestApproved => 'अनुरोध स्वीकार किया गया।';

  @override
  String get waitingForApproval => 'स्वीकृति की प्रतीक्षा';

  @override
  String get vanshavaliSetup => 'वंशावली सेटअप';

  @override
  String get pendingApprovalMessage =>
      'साझा वंशावली से जुड़ने का आपका अनुरोध भेज दिया गया है। स्वीकृति मिलने तक सदस्य नाम या वृक्ष डेटा दिखाई नहीं देंगे।';

  @override
  String get checkApprovalStatus => 'स्वीकृति स्थिति जांचें';

  @override
  String get aboutYou => 'आपके बारे में';

  @override
  String get identifyFamilyChain => 'अपनी पारिवारिक श्रृंखला पहचानें';

  @override
  String get identifyFamilyChainHint =>
      'यदि किसी परिवार सदस्य ने आपको पहले ही जोड़ा है, तो पिता का नाम या जन्म तिथि से हम आपको खोज सकते हैं।';

  @override
  String get fathersName => 'पिता का नाम';

  @override
  String get familyOrigin => 'पारिवारिक मूल';

  @override
  String get isThisYou => 'क्या यह आप हैं?';

  @override
  String get matchingRecordsFound =>
      'मौजूदा वंशावली में मिलते-जुलते रिकॉर्ड मिले हैं। जुड़ने का अनुरोध भेजने के लिए पुष्टि करें।';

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
    return 'गाँव: $village';
  }

  @override
  String get yesThisIsMe => 'हाँ, यह मैं हूँ';

  @override
  String get searchByVillage => 'गाँव से खोजें';

  @override
  String get searchVanshavaliByVillage => 'गाँव के अनुसार वंशावली खोजें';

  @override
  String get matchingFamilies => 'मिलते-जुलते परिवार';

  @override
  String get noMatchingVanshavali =>
      'इस गाँव या आस-पास कोई मिलती-जुलती वंशावली नहीं मिली।';

  @override
  String get nearbyFamilies =>
      'सटीक मिलान नहीं मिला। आस-पास के गाँवों के परिवार:';

  @override
  String familyNamedKul(String kul) {
    return '$kul परिवार';
  }

  @override
  String generationsCount(int count) {
    return 'पीढ़ियाँ: $count';
  }

  @override
  String get requestToJoin => 'जुड़ने का अनुरोध करें';

  @override
  String get startNewVanshavali => 'नई वंशावली शुरू करें';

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
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountBody =>
      'आपका AccGenea खाता हमेशा के लिए हटा दिया जाएगा और आप साइन आउट हो जाएँगे। अगर आप अपने वंश वृक्ष के अकेले सदस्य हैं, तो वृक्ष और उसके सभी रिकॉर्ड भी हटा दिए जाएँगे। अगर वृक्ष में दूसरे सदस्य हैं, तो उसके रिकॉर्ड वृक्ष में बने रहेंगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get accountDeleted => 'आपका खाता हटा दिया गया है।';

  @override
  String couldNotOpen(String address) {
    return '$address नहीं खुल सका';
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
