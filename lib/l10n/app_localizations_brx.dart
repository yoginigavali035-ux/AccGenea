// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bodo (`brx`).
class AppLocalizationsBrx extends AppLocalizations {
  AppLocalizationsBrx([String locale = 'brx']) : super(locale);

  @override
  String get appName => 'AccGenea';

  @override
  String get productIdentity => 'रुट्स आरो ब्रान्सेस';

  @override
  String get familyTree => 'नखर बिफां';

  @override
  String get vanshavali => 'बंस\'आवलि';

  @override
  String get treeTab => 'बिफां';

  @override
  String get listTab => 'लिस्ट';

  @override
  String get cancel => 'नेवसि';

  @override
  String get close => 'बन्द खालाम';

  @override
  String get save => 'थि थोन';

  @override
  String get saveChanges => 'सोलायनाय थि थोन';

  @override
  String get saveDetails => 'फोरमायनाय थि थोन';

  @override
  String get saving => 'थि थोनगासिनो...';

  @override
  String get delete => 'हुखार';

  @override
  String get edit => 'सुजु';

  @override
  String get retry => 'फिन नाजा';

  @override
  String get tryAgain => 'फिन नाजा';

  @override
  String get refresh => 'गोदान खालाम';

  @override
  String get back => 'उनफिन';

  @override
  String get search => 'नायगिर';

  @override
  String get continueLabel => 'आगाय';

  @override
  String get unknown => 'मिथियै';

  @override
  String get none => 'रावबो गैया';

  @override
  String get noneRecorded => 'जेबो फोरमायनाय रेबनाय गैया।';

  @override
  String get notSelected => 'सायख\'याखै';

  @override
  String get youBadge => 'नों';

  @override
  String get unlinked => 'नangजानाय नङा';

  @override
  String get unlinkedMembers => 'नांजायै सोद्रोमाफोर';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सोद्रोमाफोर',
      one: '1 सोद्रोमा',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total नि गेजेराव $shown सोद्रोमा';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सोद्रोमा दिनथि',
      one: '1 सोद्रोमा दिनथि',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'जोलै $n';
  }

  @override
  String genShort(int n) {
    return 'जोलै $n';
  }

  @override
  String allCount(int count) {
    return 'गासै ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'जोलै $n ($count)';
  }

  @override
  String get generationOldest => 'जोलै 1 — गोजामसिन मिथिनाय आबै-आबौफोर';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फिसाफोर',
      one: '1 फिसा',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names नि फिसाफोर';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents नि $count फिसाफोर',
      one: '$parents नि 1 फिसा',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'बिमा-बिफा रेबनाय गैया';

  @override
  String parentsLabel(String names) {
    return 'बिमा-बिफा: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'बिसि/फिसाइ: $names';
  }

  @override
  String get marriedTo => 'हाबा जानाय';

  @override
  String get accountAndOptions => 'एकाउन्ट आरो सायख\'नाय';

  @override
  String get myProfile => 'आंनि प्रफाइल';

  @override
  String get editFamilyDetails => 'नखर फोरमायनाय सुजु';

  @override
  String get language => 'राव';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट खालामनो?';

  @override
  String get signOutConfirmBody =>
      'नों नोंनि एकाउन्टनिफ्राय साइन आउट खालामनो सानदों नामा?';

  @override
  String get chooseLanguage => 'राव सायख\'';

  @override
  String get selectPreferredLanguage => 'नोंनि मोजां मोननाय रावखौ सायख\'।';

  @override
  String get searchLanguageHint => 'राव नायगिर';

  @override
  String get noMatchingLanguages => 'गोरोबनाय राव मोनाखै।';

  @override
  String get applyLanguage => 'राव बाहाय';

  @override
  String languageApplied(String language) {
    return 'रावखौ $language आव सोलायबाय।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'फिन बरायबाय';

  @override
  String get createAccountTitle => 'एकाउन्ट बानाय';

  @override
  String get signInSubtitle => 'नोंनि नखर बिफां नायनो साइन इन खालाम।';

  @override
  String get registerSubtitle => 'दसे समावनो नोंनि नखर बिफां जागाय एबा जइन जा।';

  @override
  String get emailLabel => 'इमेइल';

  @override
  String get passwordLabel => 'पासवार्ड';

  @override
  String get confirmPasswordLabel => 'पासवार्ड रोखा खालाम';

  @override
  String get showPassword => 'पासवार्ड दिनथि';

  @override
  String get hidePassword => 'पासवार्ड दोनखो';

  @override
  String get showConfirmPassword => 'रोखा पासवार्ड दिनथि';

  @override
  String get hideConfirmPassword => 'रोखा पासवार्ड दोनखो';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccountButton => 'एकाउन्ट बानाय';

  @override
  String get dontHaveAccount => 'एकाउन्ट गैया नामा? ';

  @override
  String get createOneAction => 'गोदान बानाय';

  @override
  String get alreadyHaveAccount => 'सिगाङावनो एकाउन्ट दं नामा? ';

  @override
  String get invalidEmailError => 'गोरोबनाय इमेइल थं हो।';

  @override
  String get passwordRequiredError => 'पासवार्ड नांगौ।';

  @override
  String get passwordLengthError => 'पासवार्डआ खमावबो 6 हांखोनि जानांगौ।';

  @override
  String get passwordsMismatchError => 'पासवार्डआ गोरोबाखै।';

  @override
  String get sessionExpired => 'नोंनि सम जोबबाय। अननानै फिन साइन इन खालाम।';

  @override
  String get serverNotReady => 'सार्भार दाबो थियारि नङा।';

  @override
  String get familyTreeLogoLabel => 'नखर बिफां सिन';

  @override
  String get familyIllustrationLabel => 'नखर बिफां सावगारि';

  @override
  String get joinRequestsTooltip => 'जइन जानाय आरज';

  @override
  String get addRelative => 'सोमोन्दो दाजाब';

  @override
  String get noFamilyMembersYet => 'दासिम नखर सोद्रोमा गैया';

  @override
  String get vanshavaliSubtitle => 'जोलै बायदि नखर जारिमिन';

  @override
  String get familyDetailsTitle => 'नखर फोरमायनाय';

  @override
  String get familyField => 'नखर';

  @override
  String get familyVanshavali => 'नखर बंस\'आवलि';

  @override
  String get kulSurname => 'फोलेर / मुं';

  @override
  String get gotra => 'गोत्र';

  @override
  String get nativeVillage => 'गुदि गामि';

  @override
  String get printSavePdf => 'प्रिन्ट / PDF थि थोन';

  @override
  String get preparingPdf => 'थियारि जागासिनो…';

  @override
  String get editDetails => 'फोरमायनाय सुजु';

  @override
  String get printFailed => 'बंस\'आवलि प्रिन्ट खालामनो हायाखै।';

  @override
  String get familyMembersTitle => 'नखर सोद्रोमाफोर';

  @override
  String get familyMembersSubtitle => 'नोंनि नखरनि गासै सोद्रोमाफोर';

  @override
  String get searchMembersHint => 'मुं, सोमोन्दो एबा जायगाजों नायगिर';

  @override
  String get clearSearch => 'नायगिरनाय हुखार';

  @override
  String get filterMembers => 'सोद्रोमा फिल्टार खालाम';

  @override
  String get showAll => 'गासैखौबो दिनथि';

  @override
  String get noMatchingMembers => 'गोरोबनाय सोद्रोमा मोनाखै।';

  @override
  String get allMembers => 'गासै सोद्रोमाफोर';

  @override
  String get generationHeading => 'जोलै';

  @override
  String get genderHeading => 'आथिं';

  @override
  String get relationshipHeading => 'सोमोन्दो';

  @override
  String get personNoLongerInTree => 'बे सुबुङा दा नोंनि बिफांआव गैया।';

  @override
  String get deletePersonTitle => 'सुबुंखौ हुखारनो?';

  @override
  String deletePersonBody(String name) {
    return '$name खौ हुखारनो आरो गासै लिंक गारनो?';
  }

  @override
  String personDeleted(String name) {
    return '$name हुखारबाय।';
  }

  @override
  String get editProfileDetails => 'प्रफाइल फोरमायनाय सुजु';

  @override
  String get quickAddRelative => 'थाब सोमोन्दो दाजाब';

  @override
  String quickAddRelation(String relation) {
    return '$relation दाजाब';
  }

  @override
  String get profileInformation => 'प्रफाइल खौरां';

  @override
  String get parents => 'बिमा-बिफा';

  @override
  String get spouses => 'बिसि-फिसाइ';

  @override
  String get children => 'फिसाफोर';

  @override
  String get siblings => 'बिदा-बिनानाव';

  @override
  String get readOnlyRecordNote =>
      'बे रेकर्ड दाजाबनाय सोद्रोमाल\' बेखौ सुजुनो हागोन।';

  @override
  String get born => 'जोनोम';

  @override
  String get dateOfBirth => 'जोनोम सान';

  @override
  String get birthplace => 'जोनोम जायगा';

  @override
  String get marriageDate => 'हाबा सान';

  @override
  String get married => 'हाबा';

  @override
  String get deathDate => 'थैनाय सान';

  @override
  String get died => 'थैनाय';

  @override
  String get currentPlace => 'दानि जायगा';

  @override
  String get livesIn => 'थायो';

  @override
  String get maidenName => 'बिमा-बिफा नखरनि मुं';

  @override
  String get parentsVillage => 'बिमा-बिफानि गामि';

  @override
  String get spouseCountLabel => 'बिसि/फिसाइ';

  @override
  String get notes => 'लिरनाय';

  @override
  String get son => 'फिसाज्ला';

  @override
  String get daughter => 'फिसाजो';

  @override
  String get child => 'फिसा';

  @override
  String get brother => 'बिदा/फंबाय';

  @override
  String get sister => 'बिब\'/बिनानाव';

  @override
  String get sibling => 'बिदा-बिनानाव';

  @override
  String get spouse => 'बिसि/फिसाइ';

  @override
  String get father => 'बिफा';

  @override
  String get mother => 'बिमा';

  @override
  String get relativeDefault => 'सोमोन्दो';

  @override
  String get genderUnspecified => 'थि नङा';

  @override
  String get genderFemale => 'आइजो';

  @override
  String get genderMale => 'हौवा';

  @override
  String get genderOther => 'गुबुन';

  @override
  String get parentBiological => 'जोंनोमनि';

  @override
  String get parentAdoptive => 'लानाय';

  @override
  String get parentStep => 'बिमा-बिफा एरा';

  @override
  String get addRelativeSubtitle => 'नोंनि नखर बिफांआव सोद्रोमा दाजाब';

  @override
  String get relativeOf => 'सोरनि सोमोन्दो';

  @override
  String get choosePersonError => 'सासे सुबुं सायख\'।';

  @override
  String get selectRelationship => 'सोमोन्दो सायख\'';

  @override
  String missingParentWarning(String name) {
    return '$name नि बिमा-बिफा रेबनाय गैया। गिबियाव बिफा एबा बिमा दाजाब।';
  }

  @override
  String get thisPerson => 'बे सुबुं';

  @override
  String get parentLinkType => 'बिमा-बिफा सोमोन्दो रोखोम';

  @override
  String get profileDetails => 'प्रफाइल फोरमायनाय';

  @override
  String get linkExistingMember => 'बिफांआव सिगां दंनाय सुबुंखौ नांजाब';

  @override
  String get personLabel => 'सुबुं';

  @override
  String get additionalVanshavaliDetails => 'उफ्रा बंस\'आवलि फोरमायनाय';

  @override
  String get relativeSaved => 'सोमोन्दो थि थोनबाय।';

  @override
  String get possibleDuplicate => 'नैफा रेकर्ड जानो हागौ';

  @override
  String get duplicateExistsMsg => 'नोंनि बिफांआव बे मुंनि सुबुं सिगाङावनो दं।';

  @override
  String get useAction => 'बाहाय';

  @override
  String get createNewAnyway => 'तथापि गोदान बानाय';

  @override
  String get fullNameRequired => 'आबुं मुं *';

  @override
  String get nameRequiredError => 'मुं नांगौ।';

  @override
  String clearField(String label) {
    return '$label हुखार';
  }

  @override
  String editPersonTitle(String name) {
    return '$name सुजु';
  }

  @override
  String get changesSaved => 'सोलायनाय थि थोनबाय।';

  @override
  String get familyDetailsSaved => 'नखर फोरमायनाय थि थोनबाय।';

  @override
  String get vanshavaliTitleField => 'बंस\'आवलि बिमुं';

  @override
  String get district => 'जिला';

  @override
  String get taluka => 'तालुका';

  @override
  String get nativeVillageHelper => 'लिस्टनिफ्राय सायख\' एबा गुबुन गामि लिर';

  @override
  String get joinRequestsTitle => 'जइन जानाय आरज';

  @override
  String get noPendingRequests => 'जेबो नेनाय आरज गैया।';

  @override
  String wantsToJoinTree(String name) {
    return '$name महरै नोंनि बिफांआव जइन जानो लुबैयो';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name नि रेकर्ड दाबि खालामनो लुबैयो';
  }

  @override
  String sentOnDate(String date) {
    return '$date आव हरनाय';
  }

  @override
  String get reject => 'नेवसि';

  @override
  String get approve => 'गनाय';

  @override
  String get requestRejected => 'आरज नेवसिबाय।';

  @override
  String get requestApproved => 'आरज गनायबाय।';

  @override
  String get waitingForApproval => 'गनायनाय नेगासिनो';

  @override
  String get vanshavaliSetup => 'बंस\'आवलि साजाय';

  @override
  String get pendingApprovalMessage =>
      'नोंनि आरज हरबाय। गनायनाय मोनाजासिम मुंफोर नुनो मोना।';

  @override
  String get checkApprovalStatus => 'गनायनाय हालोद नाय';

  @override
  String get aboutYou => 'नोंनि सोमोन्दै';

  @override
  String get identifyFamilyChain => 'नोंनि नखर सिनथाय सिनाय';

  @override
  String get identifyFamilyChainHint =>
      'बिफानि मुं एबा जोनोम सानजों नोंखौ नायगिरनो हायो।';

  @override
  String get fathersName => 'बिफानि मुं';

  @override
  String get familyOrigin => 'नखर गुदि';

  @override
  String get isThisYou => 'बे नों नामा?';

  @override
  String get matchingRecordsFound => 'गोरोबनाय रेकर्ड मोनबाय। रोखा खालाम।';

  @override
  String fatherValue(String name) {
    return 'बिफा: $name';
  }

  @override
  String kulValue(String kul) {
    return 'फोलेर: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'गोत्र: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'गामि: $village';
  }

  @override
  String get yesThisIsMe => 'औ, बे आंनो';

  @override
  String get searchByVillage => 'गामिजों नायगिर';

  @override
  String get searchVanshavaliByVillage => 'गामि बायदि बंस\'आवलि नायगिर';

  @override
  String get matchingFamilies => 'गोरोबनाय नखरफोर';

  @override
  String get noMatchingVanshavali => 'बे गामियाव बंस\'आवलि मोनाखै।';

  @override
  String get nearbyFamilies => 'खाथिनि गामिनि नखरफोर:';

  @override
  String familyNamedKul(String kul) {
    return '$kul नखर';
  }

  @override
  String generationsCount(int count) {
    return 'जोलै: $count';
  }

  @override
  String get requestToJoin => 'जइन जानो आरज खालाम';

  @override
  String get startNewVanshavali => 'गोदान बंस\'आवलि जागाय';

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
  String get uploadPhoto => 'Upload Photo';

  @override
  String get chooseFromGalleryOrCamera => 'Choose from Gallery or Camera';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get removePhoto => 'Remove Photo';

  @override
  String get removePhotoTitle => 'Remove photo?';

  @override
  String get removePhotoBody =>
      'This will remove the uploaded photograph and show initials instead.';

  @override
  String get photoUpdated => 'Photo updated.';

  @override
  String get photoRemoved => 'Photo removed.';

  @override
  String get photoUploadFailed =>
      'Photo upload failed. Member details were saved—you can retry uploading the photo.';

  @override
  String get retryPhotoUpload => 'Retry Photo Upload';

  @override
  String get cropPhoto => 'Crop Photo';

  @override
  String get saveMember => 'Save Member';

  @override
  String get personalDetails => 'Personal Details';

  @override
  String get relationshipDetails => 'Relationship Details';

  @override
  String get photoPickFailed => 'Could not load the selected image.';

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
