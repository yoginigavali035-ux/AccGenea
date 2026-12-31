// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sindhi (`sd`).
class AppLocalizationsSd extends AppLocalizations {
  AppLocalizationsSd([String locale = 'sd']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'روٽس اينڊ برانچز';

  @override
  String get familyTree => 'خانداني شجرو';

  @override
  String get vanshavali => 'ونشاولي';

  @override
  String get treeTab => 'شجرو';

  @override
  String get listTab => 'فهرست';

  @override
  String get cancel => 'رد ڪريو';

  @override
  String get close => 'بند ڪريو';

  @override
  String get save => 'محفوظ ڪريو';

  @override
  String get saveChanges => 'تبديليون محفوظ ڪريو';

  @override
  String get saveDetails => 'تفصيل محفوظ ڪريو';

  @override
  String get saving => 'محفوظ ٿي رهيو آهي...';

  @override
  String get delete => 'ختم ڪريو';

  @override
  String get edit => 'سنواريو';

  @override
  String get retry => 'ٻيهر ڪوشش ڪريو';

  @override
  String get tryAgain => 'وري ڪوشش ڪريو';

  @override
  String get refresh => 'تازو ڪريو';

  @override
  String get back => 'پوئتي';

  @override
  String get search => 'ڳوليو';

  @override
  String get continueLabel => 'جاري رکو';

  @override
  String get unknown => 'اڻڄاتل';

  @override
  String get none => 'ڪو به نه';

  @override
  String get noneRecorded => 'ڪو رڪارڊ درج ناهي.';

  @override
  String get notSelected => 'چونڊيل ناهي';

  @override
  String get youBadge => 'توهان';

  @override
  String get unlinked => 'اڻڳنڍيل';

  @override
  String get unlinkedMembers => 'اڻڳنڍيل ميمبر';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ميمبر',
      one: '1 ميمبر',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total مان $shown ميمبر';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ميمبر ڏيکاريو',
      one: '1 ميمبر ڏيکاريو',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'پيڙهي $n';
  }

  @override
  String genShort(int n) {
    return 'پيڙهي $n';
  }

  @override
  String allCount(int count) {
    return 'سڀ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'پيڙهي $n ($count)';
  }

  @override
  String get generationOldest => 'پيڙهي 1 — سڀ کان پراڻا ڄاتل وڏڙا';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اولاد',
      one: '1 اولاد',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names جو اولاد';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents جا $count اولاد',
      one: '$parents جو 1 اولاد',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'والدين درج ناهن';

  @override
  String parentsLabel(String names) {
    return 'والدين: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'جيون ساٿي: $names';
  }

  @override
  String get marriedTo => 'شادي شده';

  @override
  String get accountAndOptions => 'اڪائونٽ ۽ آپشن';

  @override
  String get myProfile => 'منهنجي پروفائل';

  @override
  String get editFamilyDetails => 'خاندان جا تفصيل سنواريو';

  @override
  String get language => 'ٻولي';

  @override
  String get signOut => 'سائين آئوٽ';

  @override
  String get signOutConfirmTitle => 'سائين آئوٽ ڪريو؟';

  @override
  String get signOutConfirmBody =>
      'ڇا توهان پڪ سان پنهنجي اڪائونٽ مان سائين آئوٽ ڪرڻ چاهيو ٿا؟';

  @override
  String get chooseLanguage => 'ٻولي چونڊيو';

  @override
  String get selectPreferredLanguage => 'پنهنجي پسند جي ٻولي چونڊيو.';

  @override
  String get searchLanguageHint => 'ٻولي ڳوليو';

  @override
  String get noMatchingLanguages => 'ملندڙ ٻولي نه ملي.';

  @override
  String get applyLanguage => 'ٻولي لاڳو ڪريو';

  @override
  String languageApplied(String language) {
    return 'ٻولي تبديل ڪري $language ڪئي وئي.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ڀلي ڪري آيا';

  @override
  String get createAccountTitle => 'اڪائونٽ ٺاهيو';

  @override
  String get signInSubtitle =>
      'پنهنجو خانگي خانداني شجرو ڏسڻ لاءِ سائين ان ڪريو.';

  @override
  String get registerSubtitle => 'چند سيڪنڊن ۾ خانداني شجرو شروع يا شامل ٿيو.';

  @override
  String get emailLabel => 'اي ميل';

  @override
  String get passwordLabel => 'پاسورڊ';

  @override
  String get confirmPasswordLabel => 'پاسورڊ جي پڪ ڪريو';

  @override
  String get showPassword => 'پاسورڊ ڏيکاريو';

  @override
  String get hidePassword => 'پاسورڊ لڪايو';

  @override
  String get showConfirmPassword => 'تصديقي پاسورڊ ڏيکاريو';

  @override
  String get hideConfirmPassword => 'تصديقي پاسورڊ لڪايو';

  @override
  String get signInButton => 'سائين ان';

  @override
  String get createAccountButton => 'اڪائونٽ ٺاهيو';

  @override
  String get dontHaveAccount => 'اڪائونٽ ناهي؟ ';

  @override
  String get createOneAction => 'نئون ٺاهيو';

  @override
  String get alreadyHaveAccount => 'اڳ ۾ اڪائونٽ آهي؟ ';

  @override
  String get invalidEmailError => 'صحيح اي ميل پتو لکو.';

  @override
  String get passwordRequiredError => 'پاسورڊ ضروري آهي.';

  @override
  String get passwordLengthError => 'پاسورڊ گهٽ ۾ گهٽ 6 اکرن جو هجڻ گهرجي.';

  @override
  String get passwordsMismatchError => 'پاسورڊ نٿا ملن.';

  @override
  String get sessionExpired =>
      'توهان جو سيشن ختم ٿي ويو. مھرباني ڪري ٻيهر سائين ان ڪريو.';

  @override
  String get serverNotReady => 'سرور اڃا تيار ناهي.';

  @override
  String get familyTreeLogoLabel => 'خانداني شجري جو لوگو';

  @override
  String get familyIllustrationLabel => 'خانداني شجري جي تصوير';

  @override
  String get joinRequestsTooltip => 'شامل ٿيڻ جون درخواستون';

  @override
  String get addRelative => 'مٽ مائٽ شامل ڪريو';

  @override
  String get noFamilyMembersYet => 'اڃا ڪو خانداني ميمبر ناهي';

  @override
  String get vanshavaliSubtitle => 'پيڙهي وار خانداني تاريخ';

  @override
  String get familyDetailsTitle => 'خاندان جا تفصيل';

  @override
  String get familyField => 'خاندان';

  @override
  String get familyVanshavali => 'خانداني ونشاولي';

  @override
  String get kulSurname => 'ڪل / ذات';

  @override
  String get gotra => 'گوترا';

  @override
  String get nativeVillage => 'اباڻو ڳوٺ';

  @override
  String get printSavePdf => 'پرنٽ / PDF محفوظ';

  @override
  String get preparingPdf => 'تيار ٿي رهيو آهي…';

  @override
  String get editDetails => 'تفصيل سنواريو';

  @override
  String get printFailed => 'ونشاولي پرنٽ نه ٿي سگهي.';

  @override
  String get familyMembersTitle => 'خاندان جا ميمبر';

  @override
  String get familyMembersSubtitle => 'توهان جي خاندان جا سڀ ميمبر';

  @override
  String get searchMembersHint => 'نالو، رشتو يا جاءِ سان ڳوليو';

  @override
  String get clearSearch => 'ڳولا صاف ڪريو';

  @override
  String get filterMembers => 'ميمبر فلٽر ڪريو';

  @override
  String get showAll => 'سڀ ڏيکاريو';

  @override
  String get noMatchingMembers => 'ملندڙ ميمبر نه مليو.';

  @override
  String get allMembers => 'سڀ ميمبر';

  @override
  String get generationHeading => 'پيڙهي';

  @override
  String get genderHeading => 'جنس';

  @override
  String get relationshipHeading => 'رشتو';

  @override
  String get personNoLongerInTree => 'هي شخص هاڻي توهان جي شجري ۾ ناهي.';

  @override
  String get deletePersonTitle => 'شخص ختم ڪريو؟';

  @override
  String deletePersonBody(String name) {
    return '$name کي ختم ڪري سڀ لاڳاپا هٽايا وڃن؟';
  }

  @override
  String personDeleted(String name) {
    return '$name ختم ڪيو ويو.';
  }

  @override
  String get editProfileDetails => 'پروفائل تفصيل سنواريو';

  @override
  String get quickAddRelative => 'جلدي مٽ شامل ڪريو';

  @override
  String quickAddRelation(String relation) {
    return '$relation شامل ڪريو';
  }

  @override
  String get profileInformation => 'پروفائل معلومات';

  @override
  String get parents => 'والدين';

  @override
  String get spouses => 'جيون ساٿي';

  @override
  String get children => 'اولاد';

  @override
  String get siblings => 'ڀائر ۽ ڀينرون';

  @override
  String get readOnlyRecordNote =>
      'صرف اهو ميمبر تبديلي ڪري سگهي ٿو جنهن هي رڪارڊ شامل يا دعويٰ ڪيو هجي.';

  @override
  String get born => 'ڄم';

  @override
  String get dateOfBirth => 'ڄم جي تاريخ';

  @override
  String get birthplace => 'ڄمڻ جو هنڌ';

  @override
  String get marriageDate => 'شادي جي تاريخ';

  @override
  String get married => 'شادي';

  @override
  String get deathDate => 'وفات جي تاريخ';

  @override
  String get died => 'وفات';

  @override
  String get currentPlace => 'موجوده هنڌ';

  @override
  String get livesIn => 'رهندو آهي';

  @override
  String get maidenName => 'مائٽن جو نالو';

  @override
  String get parentsVillage => 'والدين جو ڳوٺ';

  @override
  String get spouseCountLabel => 'جيون ساٿي';

  @override
  String get notes => 'نوٽس';

  @override
  String get son => 'پٽ';

  @override
  String get daughter => 'ڌيءَ';

  @override
  String get child => 'اولاد';

  @override
  String get brother => 'ڀاءُ';

  @override
  String get sister => 'ڀيڻ';

  @override
  String get sibling => 'ڀاءُ/ڀيڻ';

  @override
  String get spouse => 'جيون ساٿي';

  @override
  String get father => 'پيءُ';

  @override
  String get mother => 'ماءُ';

  @override
  String get relativeDefault => 'مٽ مائٽ';

  @override
  String get genderUnspecified => 'بيان نه ٿيل';

  @override
  String get genderFemale => 'عورت';

  @override
  String get genderMale => 'مرد';

  @override
  String get genderOther => 'ٻيو';

  @override
  String get parentBiological => 'حقيقي';

  @override
  String get parentAdoptive => 'پاليل';

  @override
  String get parentStep => 'ماٽيجو';

  @override
  String get addRelativeSubtitle => 'پنهنجي خانداني شجري ۾ ميمبر شامل ڪريو';

  @override
  String get relativeOf => 'ڪنهن جو مٽ';

  @override
  String get choosePersonError => 'هڪ شخص چونڊيو.';

  @override
  String get selectRelationship => 'رشتو چونڊيو';

  @override
  String missingParentWarning(String name) {
    return '$name جا والدين درج ناهن. ڀائر ڀينرون شامل ڪرڻ کان اڳ پيءُ يا ماءُ شامل ڪريو.';
  }

  @override
  String get thisPerson => 'هي شخص';

  @override
  String get parentLinkType => 'والدين جي لاڳاپي جو قسم';

  @override
  String get profileDetails => 'پروفائل تفصيل';

  @override
  String get linkExistingMember => 'شجري ۾ اڳ موجود شخص کي ڳنڍيو';

  @override
  String get personLabel => 'شخص';

  @override
  String get additionalVanshavaliDetails => 'وڌيڪ ونشاولي تفصيل';

  @override
  String get relativeSaved => 'مٽ محفوظ ڪيو ويو.';

  @override
  String get possibleDuplicate => 'ممڪن ٻٽو رڪارڊ';

  @override
  String get duplicateExistsMsg =>
      'توهان جي شجري ۾ هن نالي جو شخص اڳ ئي موجود آهي.';

  @override
  String get useAction => 'استعمال ڪريو';

  @override
  String get createNewAnyway => 'پوءِ به نئون ٺاهيو';

  @override
  String get fullNameRequired => 'پورو نالو *';

  @override
  String get nameRequiredError => 'نالو ضروري آهي.';

  @override
  String clearField(String label) {
    return '$label صاف ڪريو';
  }

  @override
  String editPersonTitle(String name) {
    return '$name سنواريو';
  }

  @override
  String get changesSaved => 'تبديليون محفوظ ٿيون.';

  @override
  String get familyDetailsSaved => 'خاندان جا تفصيل محفوظ ٿيا.';

  @override
  String get vanshavaliTitleField => 'ونشاولي عنوان';

  @override
  String get district => 'ضلعو';

  @override
  String get taluka => 'تعلقو';

  @override
  String get nativeVillageHelper => 'فهرست مان چونڊيو يا ٻيو ڳوٺ لکو';

  @override
  String get joinRequestsTitle => 'شامل ٿيڻ جون درخواستون';

  @override
  String get noPendingRequests => 'ڪا به باقي درخواست ناهي.';

  @override
  String wantsToJoinTree(String name) {
    return '$name طور توهان جي شجري ۾ شامل ٿيڻ چاهي ٿو';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name جي رڪارڊ تي دعويٰ ڪرڻ چاهي ٿو';
  }

  @override
  String sentOnDate(String date) {
    return '$date تي موڪليل';
  }

  @override
  String get reject => 'رد ڪريو';

  @override
  String get approve => 'منظور ڪريو';

  @override
  String get requestRejected => 'درخواست رد ڪئي وئي.';

  @override
  String get requestApproved => 'درخواست منظور ڪئي وئي.';

  @override
  String get waitingForApproval => 'منظوري جو انتظار';

  @override
  String get vanshavaliSetup => 'ونشاولي سيٽ اپ';

  @override
  String get pendingApprovalMessage =>
      'توهان جي درخواست موڪلي وئي آهي. منظوري تائين ميمبرن جا نالا ظاهر نه ٿيندا.';

  @override
  String get checkApprovalStatus => 'منظوري جي حالت چيڪ ڪريو';

  @override
  String get aboutYou => 'توهان بابت';

  @override
  String get identifyFamilyChain => 'پنهنجو خانداني سلسلو سڃاڻو';

  @override
  String get identifyFamilyChainHint =>
      'پيءُ جو نالو يا ڄم جي تاريخ ذريعي ڳولا ٿي سگهي ٿي.';

  @override
  String get fathersName => 'پيءُ جو نالو';

  @override
  String get familyOrigin => 'خانداني اصل';

  @override
  String get isThisYou => 'ڇا هي توهان آهيو؟';

  @override
  String get matchingRecordsFound => 'ملندڙ رڪارڊ مليا آهن. پڪ ڪريو.';

  @override
  String fatherValue(String name) {
    return 'پيءُ: $name';
  }

  @override
  String kulValue(String kul) {
    return 'ڪل: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'گوترا: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ڳوٺ: $village';
  }

  @override
  String get yesThisIsMe => 'ها، هي مان آهيان';

  @override
  String get searchByVillage => 'ڳوٺ ذريعي ڳوليو';

  @override
  String get searchVanshavaliByVillage => 'ڳوٺ موجب ونشاولي ڳوليو';

  @override
  String get matchingFamilies => 'ملندڙ خاندان';

  @override
  String get noMatchingVanshavali => 'هن ڳوٺ يا ويجهو ڪا ونشاولي نه ملي.';

  @override
  String get nearbyFamilies => 'مڪمل ميل نه مليو. ويجهن ڳوٺن جا خاندان:';

  @override
  String familyNamedKul(String kul) {
    return '$kul خاندان';
  }

  @override
  String generationsCount(int count) {
    return 'پيڙهيون: $count';
  }

  @override
  String get requestToJoin => 'شامل ٿيڻ جي درخواست';

  @override
  String get startNewVanshavali => 'نئين ونشاولي شروع ڪريو';

  @override
  String get originalNameLabel => 'اصل نام';

  @override
  String localizedSpellingLabel(String language) {
    return '$language میں ہجے';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language میں ہجے میں ترمیم کریں';
  }

  @override
  String get localizedSpellingHelper =>
      'خودکار نقل حرفی۔ اگر خاندان میں مختلف ہجے مستعمل ہوں تو تبدیل کریں۔';

  @override
  String get resetToAuto => 'خودکار پر ری سیٹ کریں';

  @override
  String get spellingSaved => 'علاقائی ہجے محفوظ ہو گئے۔';

  @override
  String get choosePdfFormat => 'ونشاولی PDF فارمیٹ منتخب کریں';

  @override
  String get pdfCardLayout => 'کارڈ لے آؤٹ';

  @override
  String get pdfCardLayoutDesc => 'خاندانی تفصیلات کے ساتھ نسل کارڈز';

  @override
  String get pdfLineByLine => 'سطر بہ سطر';

  @override
  String get pdfLineByLineDesc => 'روایتی تاریخی نسل فہرست';

  @override
  String get pdfLetterhead => 'لیٹر ہیڈ';

  @override
  String get pdfLetterheadDesc => 'رسمی خاندانی ورثہ ہیڈر';

  @override
  String get pdfTreeDiagram => 'شجرہ خاکہ';

  @override
  String get pdfTreeDiagramDesc => 'بصری آباؤ اجداد کا شجرہ نسب';

  @override
  String get previewPrintSavePdf => 'پیش نظارہ / پرنٹ / محفوظ کریں';

  @override
  String get sharePdf => 'PDF شیئر کریں';

  @override
  String get printSaveVanshavaliTitle => 'ونشاولی پرنٹ / محفوظ کریں';

  @override
  String get choosePrintFormat => 'پرنٹ فارمیٹ منتخب کریں';

  @override
  String get choosePrintFormatSubtitle =>
      'منتخب کریں کہ آپ اپنی ونشاولی کیسے بنانا چاہتے ہیں۔';

  @override
  String get printOptionsTitle => 'پرنٹ اختیارات';

  @override
  String get colorModeColor => 'رنگین';

  @override
  String get colorModeBlackAndWhite => 'بلیک اینڈ وائٹ';

  @override
  String get colorModeGrayscale => 'گرے اسکیل';

  @override
  String get pdfCardPortraitTitle => 'کارڈ لے آؤٹ (پورٹریٹ)';

  @override
  String get previewButton => 'پیش نظارہ';

  @override
  String get generatePdfButton => 'PDF بنائیں';

  @override
  String get savePdfAction => 'PDF محفوظ کریں';

  @override
  String get printAction => 'پرنٹ';

  @override
  String get shareAction => 'شیئر';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path پر محفوظ ہو گئی';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'صفحہ $page از $total';
  }

  @override
  String get serialNoShort => 'شمار';

  @override
  String get tableRelationCol => 'رشتہ';

  @override
  String get occupationLabel => 'پیشہ';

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
