// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sanskrit (`sa`).
class AppLocalizationsSa extends AppLocalizations {
  AppLocalizationsSa([String locale = 'sa']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'मूलानि शाखाश्च';

  @override
  String get familyTree => 'कुटुम्बवृक्षः';

  @override
  String get vanshavali => 'वंशावली';

  @override
  String get treeTab => 'वृक्षः';

  @override
  String get listTab => 'सूची';

  @override
  String get cancel => 'निरस्तम्';

  @override
  String get close => 'पिधायताम्';

  @override
  String get save => 'रक्षतु';

  @override
  String get saveChanges => 'परिवर्तनानि रक्षतु';

  @override
  String get saveDetails => 'विवरणं रक्षतु';

  @override
  String get saving => 'रक्ष्यते...';

  @override
  String get delete => 'विलोपयतु';

  @override
  String get edit => 'सम्पादयतु';

  @override
  String get retry => 'पुनः प्रयतताम्';

  @override
  String get tryAgain => 'पुनः प्रयतताम्';

  @override
  String get refresh => 'नवीकरोतु';

  @override
  String get back => 'पृष्ठतः';

  @override
  String get search => 'अन्विष्यतु';

  @override
  String get continueLabel => 'अनुवर्तताम्';

  @override
  String get unknown => 'अज्ञातम्';

  @override
  String get none => 'न किमपि';

  @override
  String get noneRecorded => 'किमपि न लिखितम्।';

  @override
  String get notSelected => 'न चितम्';

  @override
  String get youBadge => 'भवान्';

  @override
  String get unlinked => 'असम्बद्धम्';

  @override
  String get unlinkedMembers => 'असम्बद्धाः सदस्याः';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्याः',
      one: '1 सदस्यः',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total मध्ये $shown सदस्याः';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्यान् दर्शयतु',
      one: '1 सदस्यं दर्शयतु',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'पीढिः $n';
  }

  @override
  String genShort(int n) {
    return 'पीढिः $n';
  }

  @override
  String allCount(int count) {
    return 'सर्वे ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'पीढिः $n ($count)';
  }

  @override
  String get generationOldest => 'पीढिः 1 — प्राचीनतमाः पूर्वजाः';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सन्तानाः',
      one: '1 सन्तानः',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names इत्यस्य सन्तानाः';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents इत्यस्य $count सन्तानाः',
      one: '$parents इत्यस्य 1 सन्तानः',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'पित्रौ न लिखितौ';

  @override
  String parentsLabel(String names) {
    return 'पित्रौ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'सहचरः: $names';
  }

  @override
  String get marriedTo => 'विवाहितः';

  @override
  String get accountAndOptions => 'लेखा विकल्पाश्च';

  @override
  String get myProfile => 'मम परिचयः';

  @override
  String get editFamilyDetails => 'कुटुम्बविवरणं सम्पादयतु';

  @override
  String get language => 'भाषा';

  @override
  String get signOut => 'निर्गच्छतु';

  @override
  String get signOutConfirmTitle => 'निर्गच्छतु किम्?';

  @override
  String get signOutConfirmBody => 'किं भवान् स्वलेखातः निर्गन्तुम् इच्छति?';

  @override
  String get chooseLanguage => 'भाषां चिनोतु';

  @override
  String get selectPreferredLanguage => 'स्वीयां प्रियां भाषां चिनोतु।';

  @override
  String get searchLanguageHint => 'भाषाम् अन्विष्यतु';

  @override
  String get noMatchingLanguages => 'कापि समाना भाषा न लब्धा।';

  @override
  String get applyLanguage => 'भाषां प्रयुङ्क्ताम्';

  @override
  String languageApplied(String language) {
    return 'भाषा $language इति परिवर्तिता।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'पुनः स्वागतम्';

  @override
  String get createAccountTitle => 'लेखां रचयतु';

  @override
  String get signInSubtitle => 'स्वकीयं कुटुम्बवृक्षं द्रष्टुं प्रविशतु।';

  @override
  String get registerSubtitle => 'क्षणमात्रेण कुटुम्बवृक्षम् आरभताम्।';

  @override
  String get emailLabel => 'ईमेल-संकेतः';

  @override
  String get passwordLabel => 'कूटशब्दः';

  @override
  String get confirmPasswordLabel => 'कूटशब्दं दृढयतु';

  @override
  String get showPassword => 'कूटशब्दं दर्शयतु';

  @override
  String get hidePassword => 'कूटशब्दं गोपयतु';

  @override
  String get showConfirmPassword => 'पुष्टिकूटशब्दं दर्शयतु';

  @override
  String get hideConfirmPassword => 'पुष्टिकूटशब्दं गोपयतु';

  @override
  String get signInButton => 'प्रवेशः';

  @override
  String get createAccountButton => 'लेखां रचयतु';

  @override
  String get dontHaveAccount => 'लेखा नास्ति किम्? ';

  @override
  String get createOneAction => 'नवां रचयतु';

  @override
  String get alreadyHaveAccount => 'पूर्वमेव लेखा अस्ति किम्? ';

  @override
  String get invalidEmailError => 'साधु ईमेल-संकेतं लिखतु।';

  @override
  String get passwordRequiredError => 'कूटशब्दः आवश्यकः।';

  @override
  String get passwordLengthError =>
      'कूटशब्दः न्यूनातिन्यूनं षडक्षरात्मकः स्यात्।';

  @override
  String get passwordsMismatchError => 'कूटशब्दौ न मिलतः।';

  @override
  String get sessionExpired => 'सत्रं समाप्तम्। पुनः प्रविशतु।';

  @override
  String get serverNotReady => 'सर्वरः अधुना न सज्जः।';

  @override
  String get familyTreeLogoLabel => 'कुटुम्बवृक्षचिह्नम्';

  @override
  String get familyIllustrationLabel => 'कुटुम्बवृक्षचित्रम्';

  @override
  String get joinRequestsTooltip => 'सङ्गमप्रार्थनाः';

  @override
  String get addRelative => 'बन्धुं योजयतु';

  @override
  String get noFamilyMembersYet => 'अद्यापि कुटुम्बसदस्याः न सन्ति';

  @override
  String get vanshavaliSubtitle => 'पीढिक्रमेण कुलवृत्तान्तः';

  @override
  String get familyDetailsTitle => 'कुटुम्बविवरणम्';

  @override
  String get familyField => 'कुटुम्बम्';

  @override
  String get familyVanshavali => 'कुलवंशावली';

  @override
  String get kulSurname => 'कुलम् / उपनाम';

  @override
  String get gotra => 'गोत्रम्';

  @override
  String get nativeVillage => 'मूलग्रामः';

  @override
  String get printSavePdf => 'मुद्रणम् / PDF रक्षणम्';

  @override
  String get preparingPdf => 'सज्जीक्रियते…';

  @override
  String get editDetails => 'विवरणं सम्पादयतु';

  @override
  String get printFailed => 'वंशावली मुद्रयितुं न अशक्यत।';

  @override
  String get familyMembersTitle => 'कुटुम्बसदस्याः';

  @override
  String get familyMembersSubtitle => 'कुटुम्बस्य सर्वे सदस्याः';

  @override
  String get searchMembersHint => 'नाम्ना सम्बन्धेन स्थानेन वा अन्विष्यतु';

  @override
  String get clearSearch => 'अन्वेषणं शोधयतु';

  @override
  String get filterMembers => 'सदस्यान् पृथक्करोतु';

  @override
  String get showAll => 'सर्वान् दर्शयतु';

  @override
  String get noMatchingMembers => 'समानः सदस्यः न लब्धः।';

  @override
  String get allMembers => 'सर्वे सदस्याः';

  @override
  String get generationHeading => 'पीढिः';

  @override
  String get genderHeading => 'लिङ्गम्';

  @override
  String get relationshipHeading => 'सम्बन्धः';

  @override
  String get personNoLongerInTree => 'एषः जनः अधुना वृक्षे नास्ति।';

  @override
  String get deletePersonTitle => 'जनं विलोपयतु किम्?';

  @override
  String deletePersonBody(String name) {
    return '$name विलोप्य सर्वान् सम्बन्धान् अपनयतु किम्?';
  }

  @override
  String personDeleted(String name) {
    return '$name विलोपितः।';
  }

  @override
  String get editProfileDetails => 'परिचयविवरणं सम्पादयतु';

  @override
  String get quickAddRelative => 'शीघ्रं बन्धुं योजयतु';

  @override
  String quickAddRelation(String relation) {
    return '$relation योजयतु';
  }

  @override
  String get profileInformation => 'परिचयसूचना';

  @override
  String get parents => 'पित्रौ';

  @override
  String get spouses => 'सहचरौ';

  @override
  String get children => 'सन्तानाः';

  @override
  String get siblings => 'सहजाः';

  @override
  String get readOnlyRecordNote =>
      'केवलं यः सदस्यः एतत् लिखितवान् सः एव सम्पादयितुं शक्नोति।';

  @override
  String get born => 'जन्म';

  @override
  String get dateOfBirth => 'जन्मतिथिः';

  @override
  String get birthplace => 'जन्मस्थानम्';

  @override
  String get marriageDate => 'विवाहतिथिः';

  @override
  String get married => 'विवाहः';

  @override
  String get deathDate => 'मृत्युतिथिः';

  @override
  String get died => 'निधनम्';

  @override
  String get currentPlace => 'वर्तमानस्थानम्';

  @override
  String get livesIn => 'निवसति';

  @override
  String get maidenName => 'पित्र्यनाम';

  @override
  String get parentsVillage => 'पित्रोः ग्रामः';

  @override
  String get spouseCountLabel => 'सहचरः';

  @override
  String get notes => 'टिप्पणी';

  @override
  String get son => 'पुत्रः';

  @override
  String get daughter => 'पुत्री';

  @override
  String get child => 'सन्तानः';

  @override
  String get brother => 'भ्राता';

  @override
  String get sister => 'भगिनी';

  @override
  String get sibling => 'सहजः';

  @override
  String get spouse => 'सहचरः';

  @override
  String get father => 'पिता';

  @override
  String get mother => 'माता';

  @override
  String get relativeDefault => 'बन्धुः';

  @override
  String get genderUnspecified => 'अनिर्दिष्टम्';

  @override
  String get genderFemale => 'स्त्री';

  @override
  String get genderMale => 'पुरुषः';

  @override
  String get genderOther => 'अन्यत्';

  @override
  String get parentBiological => 'जैविकः';

  @override
  String get parentAdoptive => 'दत्तः';

  @override
  String get parentStep => 'विमातृसम्बन्धी';

  @override
  String get addRelativeSubtitle => 'कुटुम्बवृक्षे नवं बन्धुं योजयतु';

  @override
  String get relativeOf => 'कस्य बन्धुः';

  @override
  String get choosePersonError => 'जनं चिनोतु।';

  @override
  String get selectRelationship => 'सम्बन्धं चिनोतु';

  @override
  String missingParentWarning(String name) {
    return '$name इत्यस्य पित्रौ न लिखितौ। सहजात् पूर्वं पितरं मातरं वा योजयतु।';
  }

  @override
  String get thisPerson => 'एषः जनः';

  @override
  String get parentLinkType => 'पितृसम्बन्धप्रकारः';

  @override
  String get profileDetails => 'परिचयविवरणम्';

  @override
  String get linkExistingMember => 'वृक्षे विद्यमानं सदस्यं योजयतु';

  @override
  String get personLabel => 'जनः';

  @override
  String get additionalVanshavaliDetails => 'अतिरिक्तं वंशावलीविवरणम्';

  @override
  String get relativeSaved => 'बन्धुः रक्षितः।';

  @override
  String get possibleDuplicate => 'सम्भाविता द्विरुक्तिः';

  @override
  String get duplicateExistsMsg =>
      'अस्मिन् वृक्षे अयं नामयुक्तः जनः पूर्वमेव वर्तते।';

  @override
  String get useAction => 'प्रयुङ्क्ताम्';

  @override
  String get createNewAnyway => 'तथापि नवं रचयतु';

  @override
  String get fullNameRequired => 'पूर्णनाम *';

  @override
  String get nameRequiredError => 'नाम आवश्यकम्।';

  @override
  String clearField(String label) {
    return '$label शोधयतु';
  }

  @override
  String editPersonTitle(String name) {
    return '$name सम्पादयतु';
  }

  @override
  String get changesSaved => 'परिवर्तनानि रक्षितानि।';

  @override
  String get familyDetailsSaved => 'कुटुम्बविवरणं रक्षितम्।';

  @override
  String get vanshavaliTitleField => 'वंशावलीशीर्षकम्';

  @override
  String get district => 'मण्डलम्';

  @override
  String get taluka => 'तालुका';

  @override
  String get nativeVillageHelper => 'सूचीतः चिनोतु ग्रामं वा लिखतु';

  @override
  String get joinRequestsTitle => 'सङ्गमप्रार्थनाः';

  @override
  String get noPendingRequests => 'कापि अवशिष्टा प्रार्थना नास्ति।';

  @override
  String wantsToJoinTree(String name) {
    return '$name रूपेण वृक्षे सङ्गतम् इच्छति';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name इत्यस्य अभिलेखं प्रार्थयते';
  }

  @override
  String sentOnDate(String date) {
    return '$date दिनाङ्के प्रेषितम्';
  }

  @override
  String get reject => 'प्रत्याख्यातु';

  @override
  String get approve => 'अनुमन्यताम्';

  @override
  String get requestRejected => 'प्रार्थना प्रत्याख्याता।';

  @override
  String get requestApproved => 'प्रार्थना अनुमता।';

  @override
  String get waitingForApproval => 'अनुमतेः प्रतीक्षा';

  @override
  String get vanshavaliSetup => 'वंशावलीस्थापनम्';

  @override
  String get pendingApprovalMessage =>
      'वंशावल्यां सङ्गमप्रार्थना प्रेषिता। अनुमतिं विना नामानि न दृश्यन्ते।';

  @override
  String get checkApprovalStatus => 'अनुमतिस्थितिं पश्यतु';

  @override
  String get aboutYou => 'भवद्विषये';

  @override
  String get identifyFamilyChain => 'कुटुम्बपरम्पराम् अभिजानातु';

  @override
  String get identifyFamilyChainHint =>
      'पितुः नाम जन्मतिथिर्वा पूर्वलिखितस्य अभिज्ञानं करोति।';

  @override
  String get fathersName => 'पितुः नाम';

  @override
  String get familyOrigin => 'कुलमूलम्';

  @override
  String get isThisYou => 'किम् एषः भवान्?';

  @override
  String get matchingRecordsFound =>
      'विद्यमाने वृक्षे समानाः अभिलेखाः लब्धाः। पुष्टिकरोतु।';

  @override
  String fatherValue(String name) {
    return 'पिता: $name';
  }

  @override
  String kulValue(String kul) {
    return 'कुलम्: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'गोत्रम्: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ग्रामः: $village';
  }

  @override
  String get yesThisIsMe => 'आम्, अहमेव';

  @override
  String get searchByVillage => 'ग्रामेण अन्विष्यतु';

  @override
  String get searchVanshavaliByVillage => 'ग्रामानुसारेण वंशावलीम् अन्विष्यतु';

  @override
  String get matchingFamilies => 'समानकुटुम्बानि';

  @override
  String get noMatchingVanshavali => 'अस्मिन् ग्रामे समाना वंशावली न लब्धा।';

  @override
  String get nearbyFamilies => 'समीपस्थग्रामेषु कुटुम्बानि:';

  @override
  String familyNamedKul(String kul) {
    return '$kul कुटुम्बम्';
  }

  @override
  String generationsCount(int count) {
    return 'पीढयः: $count';
  }

  @override
  String get requestToJoin => 'सङ्गमाय प्रार्थयतु';

  @override
  String get startNewVanshavali => 'नवां वंशावलीम् आरभताम्';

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
