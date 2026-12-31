// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Konkani (`kok`).
class AppLocalizationsKok extends AppLocalizations {
  AppLocalizationsKok([String locale = 'kok']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रूट्स अँड ब्रांचेस';

  @override
  String get familyTree => 'कुटुंब वृक्ष';

  @override
  String get vanshavali => 'वंशावळ';

  @override
  String get treeTab => 'वृक्ष';

  @override
  String get listTab => 'वळेरी';

  @override
  String get cancel => 'रद्द करात';

  @override
  String get close => 'बंद करात';

  @override
  String get save => 'सांठयात';

  @override
  String get saveChanges => 'बदल सांठयात';

  @override
  String get saveDetails => 'तपशील सांठयात';

  @override
  String get saving => 'सांठयता...';

  @override
  String get delete => 'काडून उडयात';

  @override
  String get edit => 'बदल करात';

  @override
  String get retry => 'परतून यत्न करात';

  @override
  String get tryAgain => 'परतून यत्न करात';

  @override
  String get refresh => 'ताजें करात';

  @override
  String get back => 'फाटीं';

  @override
  String get search => 'सोदात';

  @override
  String get continueLabel => 'फुडें वचात';

  @override
  String get unknown => 'खबर ना';

  @override
  String get none => 'कोण ना';

  @override
  String get noneRecorded => 'कांय नोंद ना.';

  @override
  String get notSelected => 'विंचिल्लें ना';

  @override
  String get youBadge => 'तुमी';

  @override
  String get unlinked => 'जोडिल्लें ना';

  @override
  String get unlinkedMembers => 'जोडिल्ले ना वांगडी';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वांगडी',
      one: '1 वांगडी',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total मदीं $shown वांगडी';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वांगडी दाखयात',
      one: '1 वांगडी दाखयात',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'पिळगी $n';
  }

  @override
  String genShort(int n) {
    return 'पिळगी $n';
  }

  @override
  String allCount(int count) {
    return 'सगळे ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पिळगी $n ($count)';
  }

  @override
  String get generationOldest => 'पिळगी 1 — सगळ्यांत पोरने पूर्वज';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भुरगीं',
      one: '1 भुरगें',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names चीं भुरगीं';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents चीं $count भुरगीं',
      one: '$parents चें 1 भुरगें',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'आवय-बापूय नोंद नात';

  @override
  String parentsLabel(String names) {
    return 'आवय-बापूय: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'जोडीदार: $names';
  }

  @override
  String get marriedTo => 'लग्न जाल्लें';

  @override
  String get accountAndOptions => 'खातें आनी पर्याय';

  @override
  String get myProfile => 'म्हजी प्रोफायल';

  @override
  String get editFamilyDetails => 'कुटुंबाचो तपशील बदलात';

  @override
  String get language => 'भास';

  @override
  String get signOut => 'सायन आउट';

  @override
  String get signOutConfirmTitle => 'सायन आउट करूं?';

  @override
  String get signOutConfirmBody =>
      'तुमकां खऱ्यानीच तुमच्या खात्यांतल्यान सायन आउट जाय?';

  @override
  String get chooseLanguage => 'भास विंचात';

  @override
  String get selectPreferredLanguage => 'तुमची आवडीची भास विंचात.';

  @override
  String get searchLanguageHint => 'भास सोदात';

  @override
  String get noMatchingLanguages => 'जुळपी भास मेळ्ळी ना.';

  @override
  String get applyLanguage => 'भास लागू करात';

  @override
  String languageApplied(String language) {
    return 'भास $language बदलली.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'परतून येवकार';

  @override
  String get createAccountTitle => 'खातें तयार करात';

  @override
  String get signInSubtitle => 'तुमचो खाजगी कुटुंब वृक्ष पळोवंक सायन इन करात.';

  @override
  String get registerSubtitle =>
      'थोड्याच वेळांत तुमचो कुटुंब वृक्ष सुरू करात वा सामील जायात.';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्डची खात्री करात';

  @override
  String get showPassword => 'पासवर्ड दाखयात';

  @override
  String get hidePassword => 'पासवर्ड लिपयात';

  @override
  String get showConfirmPassword => 'खात्री पासवर्ड दाखयात';

  @override
  String get hideConfirmPassword => 'खात्री पासवर्ड लिपयात';

  @override
  String get signInButton => 'सायन इन';

  @override
  String get createAccountButton => 'खातें तयार करात';

  @override
  String get dontHaveAccount => 'खातें ना? ';

  @override
  String get createOneAction => 'नवें तयार करात';

  @override
  String get alreadyHaveAccount => 'आदींच खातें आसा? ';

  @override
  String get invalidEmailError => 'बरोबर ईमेल पत्तो घालात.';

  @override
  String get passwordRequiredError => 'पासवर्ड गरजेचो.';

  @override
  String get passwordLengthError => 'पासवर्ड किमान 6 अक्षरांचो आसचो.';

  @override
  String get passwordsMismatchError => 'पासवर्ड जुळनात.';

  @override
  String get sessionExpired =>
      'तुमचें सत्र सोंपलां. उपकार करून परतून सायन इन करात.';

  @override
  String get serverNotReady => 'सर्व्हर अजून तयार ना.';

  @override
  String get familyTreeLogoLabel => 'कुटुंब वृक्ष लोगो';

  @override
  String get familyIllustrationLabel => 'कुटुंब वृक्ष चित्र';

  @override
  String get joinRequestsTooltip => 'सामील जावपाच्यो मागण्यो';

  @override
  String get addRelative => 'सोयरो जोडात';

  @override
  String get noFamilyMembersYet => 'अजून कुटुंबाचे वांगडी नात';

  @override
  String get vanshavaliSubtitle => 'पिळग्यांची कुटुंब इतिहास वळेरी';

  @override
  String get familyDetailsTitle => 'कुटुंबाचो तपशील';

  @override
  String get familyField => 'कुटुंब';

  @override
  String get familyVanshavali => 'कुटुंब वंशावळ';

  @override
  String get kulSurname => 'कूळ / आडनांव';

  @override
  String get gotra => 'गोत्र';

  @override
  String get nativeVillage => 'मूळ गांव';

  @override
  String get printSavePdf => 'प्रिंट / PDF सांठयात';

  @override
  String get preparingPdf => 'तयार जाता…';

  @override
  String get editDetails => 'तपशील बदलात';

  @override
  String get printFailed => 'वंशावळ प्रिंट करपाक मेळ्ळी ना.';

  @override
  String get familyMembersTitle => 'कुटुंबाचे वांगडी';

  @override
  String get familyMembersSubtitle => 'तुमच्या कुटुंबांतले सगळे वांगडी';

  @override
  String get searchMembersHint => 'नांव, नातें वा जाग्यान सोदात';

  @override
  String get clearSearch => 'सोद निवळ करात';

  @override
  String get filterMembers => 'वांगडी चाळ्यात';

  @override
  String get showAll => 'सगळे दाखयात';

  @override
  String get noMatchingMembers => 'जुळपी वांगडी मेळ्ळे नात.';

  @override
  String get allMembers => 'सगळे वांगडी';

  @override
  String get generationHeading => 'पिळगी';

  @override
  String get genderHeading => 'लिंग';

  @override
  String get relationshipHeading => 'नातें';

  @override
  String get personNoLongerInTree => 'हो मनीस आतां तुमच्या वृक्षांत ना.';

  @override
  String get deletePersonTitle => 'मनीस काडून उडोवचो?';

  @override
  String deletePersonBody(String name) {
    return '$name हांकां काडून उडोवचे आनी तांचे सगळे दुवे काडचे?';
  }

  @override
  String personDeleted(String name) {
    return '$name हांकां काडून उडयले.';
  }

  @override
  String get editProfileDetails => 'प्रोफायल तपशील बदलात';

  @override
  String get quickAddRelative => 'रोखडोच सोयरो जोडात';

  @override
  String quickAddRelation(String relation) {
    return '$relation जोडात';
  }

  @override
  String get profileInformation => 'प्रोफायल म्हायती';

  @override
  String get parents => 'आवय-बापूय';

  @override
  String get spouses => 'जोडीदार';

  @override
  String get children => 'भुरगीं';

  @override
  String get siblings => 'भावंडां';

  @override
  String get readOnlyRecordNote =>
      'हो दाखलो जोडपी वा हक्क सांगपी वांगडीच तातूंत बदल करूंक शकता.';

  @override
  String get born => 'जल्म';

  @override
  String get dateOfBirth => 'जल्म तारीख';

  @override
  String get birthplace => 'जल्म जागो';

  @override
  String get marriageDate => 'लग्न तारीख';

  @override
  String get married => 'लग्न';

  @override
  String get deathDate => 'मरण तारीख';

  @override
  String get died => 'मरण';

  @override
  String get currentPlace => 'सद्याचो जागो';

  @override
  String get livesIn => 'रावता';

  @override
  String get maidenName => 'कुळाराचें नांव';

  @override
  String get parentsVillage => 'आवय-बापायचो गांव';

  @override
  String get spouseCountLabel => 'जोडीदार';

  @override
  String get notes => 'टिपण्यो';

  @override
  String get son => 'पूत';

  @override
  String get daughter => 'धूव';

  @override
  String get child => 'भुरगें';

  @override
  String get brother => 'भाव';

  @override
  String get sister => 'भयण';

  @override
  String get sibling => 'भावंड';

  @override
  String get spouse => 'जोडीदार';

  @override
  String get father => 'बापूय';

  @override
  String get mother => 'आवय';

  @override
  String get relativeDefault => 'सोयरो';

  @override
  String get genderUnspecified => 'सांगिल्लें ना';

  @override
  String get genderFemale => 'बायल';

  @override
  String get genderMale => 'दादलो';

  @override
  String get genderOther => 'हेर';

  @override
  String get parentBiological => 'जल्माचें';

  @override
  String get parentAdoptive => 'दत्तक';

  @override
  String get parentStep => 'सावत्र';

  @override
  String get addRelativeSubtitle => 'तुमच्या कुटुंब वृक्षांत वांगडी जोडात';

  @override
  String get relativeOf => 'कोणाचो सोयरो';

  @override
  String get choosePersonError => 'मनीस विंचात.';

  @override
  String get selectRelationship => 'नातें विंचात';

  @override
  String missingParentWarning(String name) {
    return '$name चे आवय-बापूय अजून नोंद नात. भावंडां जोडचे पयलीं बापूय वा आवय जोडात.';
  }

  @override
  String get thisPerson => 'हो मनीस';

  @override
  String get parentLinkType => 'आवय-बापूय नातें प्रकार';

  @override
  String get profileDetails => 'प्रोफायल तपशील';

  @override
  String get linkExistingMember => 'वृक्षांत आदींच आशिल्लो वांगडी जोडात';

  @override
  String get personLabel => 'मनीस';

  @override
  String get additionalVanshavaliDetails => 'अधिक वंशावळ तपशील';

  @override
  String get relativeSaved => 'सोयरो सांठयलो.';

  @override
  String get possibleDuplicate => 'संभाव्य दुहेरी नोंद';

  @override
  String get duplicateExistsMsg =>
      'तुमच्या वृक्षांत ह्या नांवाचो मनीस आदींच आसा.';

  @override
  String get useAction => 'वापरात';

  @override
  String get createNewAnyway => 'तरीय नवें तयार करात';

  @override
  String get fullNameRequired => 'पूर्ण नांव *';

  @override
  String get nameRequiredError => 'नांव गरजेचें.';

  @override
  String clearField(String label) {
    return '$label निवळ करात';
  }

  @override
  String editPersonTitle(String name) {
    return '$name बदलात';
  }

  @override
  String get changesSaved => 'बदल सांठयले.';

  @override
  String get familyDetailsSaved => 'कुटुंबाचो तपशील सांठयलो.';

  @override
  String get vanshavaliTitleField => 'वंशावळ मथळो';

  @override
  String get district => 'जिल्हो';

  @override
  String get taluka => 'तालुको';

  @override
  String get nativeVillageHelper => 'वळेरींतल्यान विंचात वा हेर गांव बरयात';

  @override
  String get joinRequestsTitle => 'सामील जावपाच्यो मागण्यो';

  @override
  String get noPendingRequests => 'बाकी मागण्यो नात.';

  @override
  String wantsToJoinTree(String name) {
    return '$name म्हूण तुमच्या वृक्षांत सामील जावंक सोदता';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name च्या नोंदीचेर हक्क सांगूंक सोदता';
  }

  @override
  String sentOnDate(String date) {
    return '$date क धाडलां';
  }

  @override
  String get reject => 'नकारात';

  @override
  String get approve => 'मान्य करात';

  @override
  String get requestRejected => 'मागणी नकारली.';

  @override
  String get requestApproved => 'मागणी मान्य केली.';

  @override
  String get waitingForApproval => 'मान्यतायेची वाट पळयता';

  @override
  String get vanshavaliSetup => 'वंशावळ मांडावळ';

  @override
  String get pendingApprovalMessage =>
      'तुमची मागणी धाडल्या. मान्यताय मेळमेरेन वांगड्यांचीं नांवां दिसचीं नात.';

  @override
  String get checkApprovalStatus => 'मान्यताय स्थिती तपासात';

  @override
  String get aboutYou => 'तुमच्या विशीं';

  @override
  String get identifyFamilyChain => 'तुमची कुटुंब साखळी वळखात';

  @override
  String get identifyFamilyChainHint =>
      'बापायचें नांव वा जल्म तारखेंतल्यान कुटुंबांतल्यान तुमकां सोदूंक येता.';

  @override
  String get fathersName => 'बापायचें नांव';

  @override
  String get familyOrigin => 'कुटुंब मूळ';

  @override
  String get isThisYou => 'हें तुमीच न्हय?';

  @override
  String get matchingRecordsFound =>
      'जुळपी नोंदी मेळ्ळ्यात. सामील जावंक खात्री करात.';

  @override
  String fatherValue(String name) {
    return 'बापूय: $name';
  }

  @override
  String kulValue(String kul) {
    return 'कूळ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'गोत्र: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'गांव: $village';
  }

  @override
  String get yesThisIsMe => 'हय, हें हांवच';

  @override
  String get searchByVillage => 'गांवान सोदात';

  @override
  String get searchVanshavaliByVillage => 'गांवाप्रमाण वंशावळ सोदात';

  @override
  String get matchingFamilies => 'जुळपी कुटुंबां';

  @override
  String get noMatchingVanshavali => 'ह्या गांवांत वा लागीं वंशावळ मेळ्ळी ना.';

  @override
  String get nearbyFamilies => 'सगळें जुळना. लागसारच्या गांवांतलीं कुटुंबां:';

  @override
  String familyNamedKul(String kul) {
    return '$kul कुटुंब';
  }

  @override
  String generationsCount(int count) {
    return 'पिळग्यो: $count';
  }

  @override
  String get requestToJoin => 'सामील जावंक मागात';

  @override
  String get startNewVanshavali => 'नवी वंशावळ सुरू करात';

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
