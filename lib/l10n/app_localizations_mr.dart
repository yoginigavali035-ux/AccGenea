// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रूट्स अँड ब्रँचस';

  @override
  String get familyTree => 'कुटुंब वृक्ष';

  @override
  String get vanshavali => 'वंशावळी';

  @override
  String get treeTab => 'वृक्ष';

  @override
  String get listTab => 'यादी';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get close => 'बंद करा';

  @override
  String get save => 'जतन करा';

  @override
  String get saveChanges => 'बदल जतन करा';

  @override
  String get saveDetails => 'तपशील जतन करा';

  @override
  String get saving => 'जतन होत आहे...';

  @override
  String get delete => 'हटवा';

  @override
  String get edit => 'संपादित करा';

  @override
  String get retry => 'पुन्हा प्रयत्न करा';

  @override
  String get tryAgain => 'पुन्हा प्रयत्न करा';

  @override
  String get refresh => 'रीफ्रेश करा';

  @override
  String get back => 'मागे';

  @override
  String get search => 'शोधा';

  @override
  String get continueLabel => 'पुढे जा';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get none => 'काहीही नाही';

  @override
  String get noneRecorded => 'कोणतीही नोंद नाही.';

  @override
  String get notSelected => 'निवडलेले नाही';

  @override
  String get youBadge => 'तुम्ही';

  @override
  String get unlinked => 'जोडलेले नाही';

  @override
  String get unlinkedMembers => 'न जोडलेले सदस्य';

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
    return '$total पैकी $shown सदस्य';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य दाखवा',
      one: '1 सदस्य दाखवा',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'पिढी $n';
  }

  @override
  String genShort(int n) {
    return 'पिढी $n';
  }

  @override
  String allCount(int count) {
    return 'सर्व ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पिढी $n ($count)';
  }

  @override
  String get generationOldest => 'पिढी 1 — सर्वात जुने ज्ञात पूर्वज';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपत्ये',
      one: '1 अपत्य',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names यांची अपत्ये';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents यांची $count अपत्ये',
      one: '$parents यांचे 1 अपत्य',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'पालक नोंदवलेले नाहीत';

  @override
  String parentsLabel(String names) {
    return 'पालक: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'जोडीदार: $names';
  }

  @override
  String get marriedTo => 'विवाहित';

  @override
  String get accountAndOptions => 'खाते आणि पर्याय';

  @override
  String get myProfile => 'माझी प्रोफाइल';

  @override
  String get editFamilyDetails => 'कुटुंब तपशील संपादित करा';

  @override
  String get language => 'भाषा';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट करायचे?';

  @override
  String get signOutConfirmBody =>
      'तुम्हाला खरोखर तुमच्या खात्यातून साइन आउट करायचे आहे का?';

  @override
  String get chooseLanguage => 'भाषा निवडा';

  @override
  String get selectPreferredLanguage => 'तुमची पसंतीची भाषा निवडा.';

  @override
  String get searchLanguageHint => 'भाषा शोधा';

  @override
  String get noMatchingLanguages => 'जुळणारी भाषा सापडली नाही.';

  @override
  String get applyLanguage => 'भाषा लागू करा';

  @override
  String languageApplied(String language) {
    return 'भाषा $language मध्ये बदलली आहे.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'पुन्हा स्वागत आहे';

  @override
  String get createAccountTitle => 'खाते तयार करा';

  @override
  String get signInSubtitle =>
      'तुमचा खाजगी कुटुंब वृक्ष पाहण्यासाठी साइन इन करा.';

  @override
  String get registerSubtitle =>
      'काही सेकंदात तुमचा कुटुंब वृक्ष सुरू करा किंवा सामील व्हा.';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्डची पुष्टी करा';

  @override
  String get showPassword => 'पासवर्ड दाखवा';

  @override
  String get hidePassword => 'पासवर्ड लपवा';

  @override
  String get showConfirmPassword => 'पुष्टी पासवर्ड दाखवा';

  @override
  String get hideConfirmPassword => 'पुष्टी पासवर्ड लपवा';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccountButton => 'खाते तयार करा';

  @override
  String get dontHaveAccount => 'खाते नाही का? ';

  @override
  String get createOneAction => 'नवीन तयार करा';

  @override
  String get alreadyHaveAccount => 'आधीपासून खाते आहे का? ';

  @override
  String get invalidEmailError => 'वैध ईमेल पत्ता प्रविष्ट करा.';

  @override
  String get passwordRequiredError => 'पासवर्ड आवश्यक आहे.';

  @override
  String get passwordLengthError => 'पासवर्ड किमान 6 अक्षरांचा असावा.';

  @override
  String get passwordsMismatchError => 'पासवर्ड जुळत नाहीत.';

  @override
  String get sessionExpired =>
      'तुमचे सत्र कालबाह्य झाले आहे. कृपया पुन्हा साइन इन करा.';

  @override
  String get serverNotReady => 'सर्व्हर अद्याप तयार नाही.';

  @override
  String get familyTreeLogoLabel => 'कुटुंब वृक्ष लोगो';

  @override
  String get familyIllustrationLabel => 'कुटुंब वृक्ष चित्र';

  @override
  String get joinRequestsTooltip => 'सामील होण्याच्या विनंत्या';

  @override
  String get addRelative => 'नातेवाईक जोडा';

  @override
  String get noFamilyMembersYet => 'अद्याप कुटुंबातील सदस्य नाहीत';

  @override
  String get vanshavaliSubtitle => 'पिढ्यान्पिढ्या कौटुंबिक इतिहास';

  @override
  String get familyDetailsTitle => 'कुटुंबाचा तपशील';

  @override
  String get familyField => 'कुटुंब';

  @override
  String get familyVanshavali => 'कौटुंबिक वंशावळी';

  @override
  String get kulSurname => 'कुळ / आडनाव';

  @override
  String get gotra => 'गोत्र';

  @override
  String get nativeVillage => 'मूळ गाव';

  @override
  String get printSavePdf => 'प्रिंट / PDF जतन करा';

  @override
  String get preparingPdf => 'तयार होत आहे…';

  @override
  String get editDetails => 'तपशील संपादित करा';

  @override
  String get printFailed => 'वंशावळी प्रिंट करता आली नाही.';

  @override
  String get familyMembersTitle => 'कुटुंबातील सदस्य';

  @override
  String get familyMembersSubtitle => 'तुमच्या कुटुंबातील सर्व सदस्य';

  @override
  String get searchMembersHint => 'नाव, नाते किंवा ठिकाणानुसार शोधा';

  @override
  String get clearSearch => 'शोध पुसा';

  @override
  String get filterMembers => 'सदस्य फिल्टर करा';

  @override
  String get showAll => 'सर्व दाखवा';

  @override
  String get noMatchingMembers => 'जुळणारे सदस्य सापडले नाहीत.';

  @override
  String get allMembers => 'सर्व सदस्य';

  @override
  String get generationHeading => 'पिढी';

  @override
  String get genderHeading => 'लिंग';

  @override
  String get relationshipHeading => 'नाते';

  @override
  String get personNoLongerInTree => 'ही व्यक्ती आता तुमच्या वृक्षात नाही.';

  @override
  String get deletePersonTitle => 'व्यक्ती हटवायची?';

  @override
  String deletePersonBody(String name) {
    return '$name यांना हटवायचे आणि त्यांचे सर्व दुवे काढायचे का?';
  }

  @override
  String personDeleted(String name) {
    return '$name यांना हटवले.';
  }

  @override
  String get editProfileDetails => 'प्रोफाइल तपशील संपादित करा';

  @override
  String get quickAddRelative => 'झटपट नातेवाईक जोडा';

  @override
  String quickAddRelation(String relation) {
    return '$relation जोडा';
  }

  @override
  String get profileInformation => 'प्रोफाइल माहिती';

  @override
  String get parents => 'पालक';

  @override
  String get spouses => 'जोडीदार';

  @override
  String get children => 'अपत्ये';

  @override
  String get siblings => 'भावंडे';

  @override
  String get readOnlyRecordNote =>
      'केवळ हा विक्रम जोडणारा किंवा दावा करणारा सदस्यच यात बदल करू शकतो.';

  @override
  String get born => 'जन्म';

  @override
  String get dateOfBirth => 'जन्मतारीख';

  @override
  String get birthplace => 'जन्मस्थान';

  @override
  String get marriageDate => 'विवाह तारीख';

  @override
  String get married => 'विवाहित';

  @override
  String get deathDate => 'मृत्यू तारीख';

  @override
  String get died => 'निधन';

  @override
  String get currentPlace => 'सध्याचे ठिकाण';

  @override
  String get livesIn => 'सध्याचे निवासस्थान';

  @override
  String get maidenName => 'माहेरचे नाव';

  @override
  String get parentsVillage => 'पालकांचे गाव';

  @override
  String get spouseCountLabel => 'जोडीदार';

  @override
  String get notes => 'टीप';

  @override
  String get son => 'मुलगा';

  @override
  String get daughter => 'मुलगी';

  @override
  String get child => 'अपत्य';

  @override
  String get brother => 'भाऊ';

  @override
  String get sister => 'बहीण';

  @override
  String get sibling => 'भावंड';

  @override
  String get spouse => 'जोडीदार';

  @override
  String get father => 'वडील';

  @override
  String get mother => 'आई';

  @override
  String get relativeDefault => 'नातेवाईक';

  @override
  String get genderUnspecified => 'निर्दिष्ट नाही';

  @override
  String get genderFemale => 'स्त्री';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderOther => 'इतर';

  @override
  String get parentBiological => 'जैविक';

  @override
  String get parentAdoptive => 'दत्तक';

  @override
  String get parentStep => 'सावत्र';

  @override
  String get addRelativeSubtitle => 'तुमच्या कुटुंब वृक्षात नातेवाईक जोडा';

  @override
  String get relativeOf => 'कोणाचे नातेवाईक';

  @override
  String get choosePersonError => 'कृपया व्यक्ती निवडा.';

  @override
  String get selectRelationship => 'नाते निवडा';

  @override
  String missingParentWarning(String name) {
    return '$name यांचे पालक अद्याप नोंदवलेले नाहीत. भावंडे जोडण्यासाठी आधी वडील किंवा आई जोडा.';
  }

  @override
  String get thisPerson => 'ही व्यक्ती';

  @override
  String get parentLinkType => 'पालक नाते प्रकार';

  @override
  String get profileDetails => 'प्रोफाइल तपशील';

  @override
  String get linkExistingMember => 'वृक्षात आधीपासून असलेल्या व्यक्तीला जोडा';

  @override
  String get personLabel => 'व्यक्ती';

  @override
  String get additionalVanshavaliDetails => 'अतिरिक्त वंशावळी तपशील';

  @override
  String get relativeSaved => 'नातेवाईक जतन केले.';

  @override
  String get possibleDuplicate => 'संभाव्य दुहेरी नोंद';

  @override
  String get duplicateExistsMsg =>
      'तुमच्या वृक्षात या नावाची व्यक्ती आधीच आहे.';

  @override
  String get useAction => 'वापरा';

  @override
  String get createNewAnyway => 'तरीही नवीन तयार करा';

  @override
  String get fullNameRequired => 'पूर्ण नाव *';

  @override
  String get nameRequiredError => 'नाव आवश्यक आहे.';

  @override
  String clearField(String label) {
    return '$label पुसा';
  }

  @override
  String editPersonTitle(String name) {
    return '$name संपादित करा';
  }

  @override
  String get changesSaved => 'बदल जतन केले.';

  @override
  String get familyDetailsSaved => 'कुटुंब तपशील जतन केले.';

  @override
  String get vanshavaliTitleField => 'वंशावळी शीर्षक';

  @override
  String get district => 'जिल्हा';

  @override
  String get taluka => 'तालुका';

  @override
  String get nativeVillageHelper => 'यादीतून निवडा किंवा दुसरे गाव टाइप करा';

  @override
  String get joinRequestsTitle => 'सामील होण्याच्या विनंत्या';

  @override
  String get noPendingRequests => 'कोणतीही प्रलंबित विनंती नाही.';

  @override
  String wantsToJoinTree(String name) {
    return '$name म्हणून तुमच्या वृक्षात सामील होऊ इच्छितात';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name यांच्या नोंदीवर दावा करू इच्छितात';
  }

  @override
  String sentOnDate(String date) {
    return '$date रोजी पाठवले';
  }

  @override
  String get reject => 'नाकारा';

  @override
  String get approve => 'मंजूर करा';

  @override
  String get requestRejected => 'विनंती नाकारली.';

  @override
  String get requestApproved => 'विनंती मंजूर केली.';

  @override
  String get waitingForApproval => 'मंजुरीची प्रतीक्षा';

  @override
  String get vanshavaliSetup => 'वंशावळी सेटअप';

  @override
  String get pendingApprovalMessage =>
      'सामायिक वंशावळीत सामील होण्याची तुमची विनंती पाठवली आहे. मंजुरी मिळेपर्यंत सदस्यांची नावे किंवा वृक्ष डेटा दिसणार नाही.';

  @override
  String get checkApprovalStatus => 'मंजुरीची स्थिती तपासा';

  @override
  String get aboutYou => 'तुमच्याबद्दल';

  @override
  String get identifyFamilyChain => 'तुमची कौटुंबिक साखळी ओळखा';

  @override
  String get identifyFamilyChainHint =>
      'तुमच्या वडिलांचे नाव किंवा जन्मतारीख दिल्यास कुटुंबातील कोणी तुम्हाला आधीच जोडले असेल तर शोधता येईल.';

  @override
  String get fathersName => 'वडिलांचे नाव';

  @override
  String get familyOrigin => 'कौटुंबिक मूळ';

  @override
  String get isThisYou => 'हे तुम्ही आहात का?';

  @override
  String get matchingRecordsFound =>
      'विद्यमान वंशावळीत जुळणाऱ्या नोंदी सापडल्या. सामील होण्याची विनंती पाठवण्यासाठी खात्री करा.';

  @override
  String fatherValue(String name) {
    return 'वडील: $name';
  }

  @override
  String kulValue(String kul) {
    return 'कुळ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'गोत्र: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'गाव: $village';
  }

  @override
  String get yesThisIsMe => 'होय, हे मीच आहे';

  @override
  String get searchByVillage => 'गावानुसार शोधा';

  @override
  String get searchVanshavaliByVillage => 'गावानुसार वंशावळी शोधा';

  @override
  String get matchingFamilies => 'जुळणारी कुटुंबे';

  @override
  String get noMatchingVanshavali =>
      'या गावात किंवा जवळपास जुळणारी वंशावळी सापडली नाही.';

  @override
  String get nearbyFamilies => 'अचूक जुळणी नाही. जवळपासच्या गावांमधील कुटुंबे:';

  @override
  String familyNamedKul(String kul) {
    return '$kul कुटुंब';
  }

  @override
  String generationsCount(int count) {
    return 'पिढ्या: $count';
  }

  @override
  String get requestToJoin => 'सामील होण्याची विनंती करा';

  @override
  String get startNewVanshavali => 'नवीन वंशावळी सुरू करा';

  @override
  String get originalNameLabel => 'मूळ नाव';

  @override
  String localizedSpellingLabel(String language) {
    return '$language मधील शब्दलेखन';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language मधील शब्दलेखन संपादित करा';
  }

  @override
  String get localizedSpellingHelper =>
      'स्वयंचलित लिप्यंतरण. आपल्या कुटुंबासाठी वेगळे शब्दलेखन हवे असल्यास बदला.';

  @override
  String get resetToAuto => 'स्वयंचलितवर रीसेट करा';

  @override
  String get spellingSaved => 'प्रादेशिक शब्दलेखन जतन केले.';

  @override
  String get choosePdfFormat => 'वंशावळ PDF स्वरूप निवडा';

  @override
  String get pdfCardLayout => 'कार्ड मांडणी';

  @override
  String get pdfCardLayoutDesc => 'कौटुंबिक तपशीलासह पिढी कार्ड्स';

  @override
  String get pdfLineByLine => 'ओळ-दर-ओळ';

  @override
  String get pdfLineByLineDesc => 'पारंपरिक कालक्रमानुसार पिढी यादी';

  @override
  String get pdfLetterhead => 'लेटरहेड';

  @override
  String get pdfLetterheadDesc => 'औपचारिक कौटुंबिक वारसा नोंद शीर्षक';

  @override
  String get pdfTreeDiagram => 'वृक्ष आकृती';

  @override
  String get pdfTreeDiagramDesc => 'दृश्य पूर्वज वंशावळ आकृती';

  @override
  String get previewPrintSavePdf => 'पूर्वावलोकन / प्रिंट / जतन करा';

  @override
  String get sharePdf => 'PDF शेअर करा';

  @override
  String get printSaveVanshavaliTitle => 'प्रिंट / जतन वंशावळ';

  @override
  String get choosePrintFormat => 'प्रिंट स्वरूप निवडा';

  @override
  String get choosePrintFormatSubtitle =>
      'तुम्हाला वंशावळ कशी तयार करायची आहे ते निवडा.';

  @override
  String get printOptionsTitle => 'प्रिंट पर्याय';

  @override
  String get colorModeColor => 'रंगीत';

  @override
  String get colorModeBlackAndWhite => 'ब्लॅक अँड व्हाइट';

  @override
  String get colorModeGrayscale => 'ग्रेस्केल';

  @override
  String get pdfCardPortraitTitle => 'कार्ड मांडणी (पोर्ट्रेट)';

  @override
  String get previewButton => 'पूर्वावलोकन';

  @override
  String get generatePdfButton => 'PDF तयार करा';

  @override
  String get savePdfAction => 'PDF जतन करा';

  @override
  String get printAction => 'प्रिंट करा';

  @override
  String get shareAction => 'शेअर करा';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path येथे जतन केले';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'पृष्ठ $page / $total';
  }

  @override
  String get serialNoShort => 'अ.क्र.';

  @override
  String get tableRelationCol => 'नाते';

  @override
  String get occupationLabel => 'व्यवसाय';

  @override
  String get uploadPhoto => 'फोटो अपलोड करा';

  @override
  String get chooseFromGalleryOrCamera => 'गॅलरी किंवा कॅमेऱ्यातून निवडा';

  @override
  String get camera => 'कॅमेरा';

  @override
  String get gallery => 'गॅलरी';

  @override
  String get changePhoto => 'फोटो बदला';

  @override
  String get removePhoto => 'फोटो काढून टाका';

  @override
  String get removePhotoTitle => 'फोटो काढायचा का?';

  @override
  String get removePhotoBody =>
      'अपलोड केलेला फोटो काढला जाईल आणि नावाची आद्याक्षरे दिसतील.';

  @override
  String get photoUpdated => 'फोटो अपडेट झाला.';

  @override
  String get photoRemoved => 'फोटो काढून टाकला.';

  @override
  String get photoUploadFailed =>
      'फोटो अपलोड अयशस्वी झाले. सदस्याची माहिती जतन केली आहे—तुम्ही पुन्हा प्रयत्न करू शकता.';

  @override
  String get retryPhotoUpload => 'फोटो अपलोड पुन्हा करा';

  @override
  String get cropPhoto => 'फोटो क्रॉप करा';

  @override
  String get saveMember => 'सदस्य जतन करा';

  @override
  String get personalDetails => 'वैयक्तिक तपशील';

  @override
  String get relationshipDetails => 'नात्याचा तपशील';

  @override
  String get photoPickFailed => 'निवडलेला फोटो लोड होऊ शकला नाही.';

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
  String get privacyPolicy => 'गोपनीयता धोरण';

  @override
  String get deleteAccount => 'खाते हटवा';

  @override
  String get deleteAccountBody =>
      'तुमचे AccGenea खाते कायमचे हटवले जाईल आणि तुम्ही साइन आउट व्हाल. तुम्ही तुमच्या वंशवृक्षाचे एकमेव सदस्य असाल, तर वृक्ष आणि त्यातील सर्व नोंदीही हटवल्या जातील. वृक्षात इतर सदस्य असतील, तर त्यातील नोंदी तशाच राहतील. हे पूर्ववत करता येणार नाही.';

  @override
  String get accountDeleted => 'तुमचे खाते हटवले आहे.';

  @override
  String couldNotOpen(String address) {
    return '$address उघडता आले नाही';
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
