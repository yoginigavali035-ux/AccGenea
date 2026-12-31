// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'روٹس اینڈ برانچز';

  @override
  String get familyTree => 'شجرہ نسب';

  @override
  String get vanshavali => 'ونشاولی';

  @override
  String get treeTab => 'شجرہ';

  @override
  String get listTab => 'فہرست';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get close => 'بند کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get saveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get saveDetails => 'تفصیلات محفوظ کریں';

  @override
  String get saving => 'محفوظ ہو رہا ہے...';

  @override
  String get delete => 'حذف کریں';

  @override
  String get edit => 'ترمیم کریں';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get tryAgain => 'دوبارہ کوشش کریں';

  @override
  String get refresh => 'تازہ کریں';

  @override
  String get back => 'واپس';

  @override
  String get search => 'تلاش کریں';

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String get unknown => 'نامعلوم';

  @override
  String get none => 'کوئی نہیں';

  @override
  String get noneRecorded => 'کوئی ریکارڈ درج نہیں ہے۔';

  @override
  String get notSelected => 'منتخب نہیں';

  @override
  String get youBadge => 'آپ';

  @override
  String get unlinked => 'غیر مربوط';

  @override
  String get unlinkedMembers => 'غیر مربوط افراد';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ارکان',
      one: '1 رکن',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total میں سے $shown ارکان';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ارکان دکھائیں',
      one: '1 رکن دکھائیں',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'نسل $n';
  }

  @override
  String genShort(int n) {
    return 'نسل $n';
  }

  @override
  String allCount(int count) {
    return 'تمام ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'نسل $n ($count)';
  }

  @override
  String get generationOldest => 'نسل 1 — قدیم ترین معلوم آباؤ اجداد';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اولادیں',
      one: '1 اولاد',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names کی اولاد';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents کی $count اولادیں',
      one: '$parents کی 1 اولاد',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'والدین درج نہیں ہیں';

  @override
  String parentsLabel(String names) {
    return 'والدین: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'شریک حیات: $names';
  }

  @override
  String get marriedTo => 'شادی شدہ';

  @override
  String get accountAndOptions => 'اکاؤنٹ اور اختیارات';

  @override
  String get myProfile => 'میری پروفائل';

  @override
  String get editFamilyDetails => 'خاندانی تفصیلات میں ترمیم';

  @override
  String get language => 'زبان';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get signOutConfirmTitle => 'سائن آؤٹ کریں؟';

  @override
  String get signOutConfirmBody =>
      'کیا آپ واقعی اپنے اکاؤنٹ سے سائن آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get chooseLanguage => 'زبان منتخب کریں';

  @override
  String get selectPreferredLanguage => 'اپنی پسندیدہ زبان منتخب کریں۔';

  @override
  String get searchLanguageHint => 'زبان تلاش کریں';

  @override
  String get noMatchingLanguages => 'کوئی ملتی جلتی زبان نہیں ملی۔';

  @override
  String get applyLanguage => 'زبان لاگو کریں';

  @override
  String languageApplied(String language) {
    return 'زبان تبدیل کر کے $language کر دی گئی۔';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'خوش آمدید';

  @override
  String get createAccountTitle => 'اکاؤنٹ بنائیں';

  @override
  String get signInSubtitle =>
      'اپنا نجی خاندانی شجرہ دیکھنے کے لیے سائن ان کریں۔';

  @override
  String get registerSubtitle =>
      'چند سیکنڈ میں اپنا شجرہ نسب شروع کریں یا شامل ہوں۔';

  @override
  String get emailLabel => 'ای میل';

  @override
  String get passwordLabel => 'پاس ورڈ';

  @override
  String get confirmPasswordLabel => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get showPassword => 'پاس ورڈ دکھائیں';

  @override
  String get hidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get showConfirmPassword => 'تصدیقی پاس ورڈ دکھائیں';

  @override
  String get hideConfirmPassword => 'تصدیقی پاس ورڈ چھپائیں';

  @override
  String get signInButton => 'سائن ان';

  @override
  String get createAccountButton => 'اکاؤنٹ بنائیں';

  @override
  String get dontHaveAccount => 'اکاؤنٹ نہیں ہے؟ ';

  @override
  String get createOneAction => 'نیا بنائیں';

  @override
  String get alreadyHaveAccount => 'پہلے سے اکاؤنٹ ہے؟ ';

  @override
  String get invalidEmailError => 'درست ای میل پتہ درج کریں۔';

  @override
  String get passwordRequiredError => 'پاس ورڈ درکار ہے۔';

  @override
  String get passwordLengthError => 'پاس ورڈ کم از کم 6 حروف کا ہونا چاہیے۔';

  @override
  String get passwordsMismatchError => 'پاس ورڈ مطابقت نہیں رکھتے۔';

  @override
  String get sessionExpired =>
      'آپ کا سیشن ختم ہو گیا ہے۔ براہ کرم دوبارہ سائن ان کریں۔';

  @override
  String get serverNotReady => 'سرور ابھی تیار نہیں ہے۔';

  @override
  String get familyTreeLogoLabel => 'شجرہ نسب لوگو';

  @override
  String get familyIllustrationLabel => 'شجرہ نسب تصویر';

  @override
  String get joinRequestsTooltip => 'شمولیت کی درخواستیں';

  @override
  String get addRelative => 'رشتہ دار شامل کریں';

  @override
  String get noFamilyMembersYet => 'ابھی کوئی خاندانی رکن نہیں ہے';

  @override
  String get vanshavaliSubtitle => 'نسل در نسل خاندانی تاریخ';

  @override
  String get familyDetailsTitle => 'خاندانی تفصیلات';

  @override
  String get familyField => 'خاندان';

  @override
  String get familyVanshavali => 'خاندانی ونشاولی';

  @override
  String get kulSurname => 'خاندان / خاندانی نام';

  @override
  String get gotra => 'گوترا';

  @override
  String get nativeVillage => 'آبائی گاؤں';

  @override
  String get printSavePdf => 'پرنٹ / PDF محفوظ کریں';

  @override
  String get preparingPdf => 'تیار ہو رہا ہے…';

  @override
  String get editDetails => 'تفصیلات میں ترمیم';

  @override
  String get printFailed => 'ونشاولی پرنٹ نہیں کی جا سکی۔';

  @override
  String get familyMembersTitle => 'خاندان کے افراد';

  @override
  String get familyMembersSubtitle => 'آپ کے خاندان کے تمام ارکان';

  @override
  String get searchMembersHint => 'نام، رشتہ یا جگہ سے تلاش کریں';

  @override
  String get clearSearch => 'تلاش صاف کریں';

  @override
  String get filterMembers => 'ارکان فلٹر کریں';

  @override
  String get showAll => 'سب دکھائیں';

  @override
  String get noMatchingMembers => 'کوئی ملتا جلتا رکن نہیں ملا۔';

  @override
  String get allMembers => 'تمام ارکان';

  @override
  String get generationHeading => 'نسل';

  @override
  String get genderHeading => 'جنس';

  @override
  String get relationshipHeading => 'رشتہ';

  @override
  String get personNoLongerInTree => 'یہ فرد اب آپ کے شجرے میں نہیں ہے۔';

  @override
  String get deletePersonTitle => 'فرد کو حذف کریں؟';

  @override
  String deletePersonBody(String name) {
    return 'کیا $name کو حذف کریں اور تمام روابط ہٹائیں؟';
  }

  @override
  String personDeleted(String name) {
    return '$name کو حذف کر دیا گیا۔';
  }

  @override
  String get editProfileDetails => 'پروفائل تفصیلات میں ترمیم';

  @override
  String get quickAddRelative => 'فوری رشتہ دار شامل کریں';

  @override
  String quickAddRelation(String relation) {
    return '$relation شامل کریں';
  }

  @override
  String get profileInformation => 'پروفائل کی معلومات';

  @override
  String get parents => 'والدین';

  @override
  String get spouses => 'شریک حیات';

  @override
  String get children => 'اولاد';

  @override
  String get siblings => 'بہن بھائی';

  @override
  String get readOnlyRecordNote =>
      'صرف وہی رکن اس ریکارڈ میں ترمیم کر سکتا ہے جس نے اسے شامل یا کلیم کیا ہو۔';

  @override
  String get born => 'پیدائش';

  @override
  String get dateOfBirth => 'تاریخ پیدائش';

  @override
  String get birthplace => 'جائے پیدائش';

  @override
  String get marriageDate => 'تاریخ نکاح';

  @override
  String get married => 'شادی';

  @override
  String get deathDate => 'تاریخ وفات';

  @override
  String get died => 'وفات';

  @override
  String get currentPlace => 'موجودہ جگہ';

  @override
  String get livesIn => 'موجودہ رہائش';

  @override
  String get maidenName => 'پیدائشی خاندانی نام';

  @override
  String get parentsVillage => 'والدین کا گاؤں';

  @override
  String get spouseCountLabel => 'شریک حیات';

  @override
  String get notes => 'نوٹس';

  @override
  String get son => 'بیٹا';

  @override
  String get daughter => 'بیٹی';

  @override
  String get child => 'اولاد';

  @override
  String get brother => 'بھائی';

  @override
  String get sister => 'بہن';

  @override
  String get sibling => 'بہن/بھائی';

  @override
  String get spouse => 'شریک حیات';

  @override
  String get father => 'والد';

  @override
  String get mother => 'والدہ';

  @override
  String get relativeDefault => 'رشتہ دار';

  @override
  String get genderUnspecified => 'غیر متعین';

  @override
  String get genderFemale => 'عورت';

  @override
  String get genderMale => 'مرد';

  @override
  String get genderOther => 'دیگر';

  @override
  String get parentBiological => 'حقیقی';

  @override
  String get parentAdoptive => 'متبنی';

  @override
  String get parentStep => 'سوتیلا';

  @override
  String get addRelativeSubtitle => 'اپنے شجرہ نسب میں نیا رکن شامل کریں';

  @override
  String get relativeOf => 'کس کا رشتہ دار';

  @override
  String get choosePersonError => 'ایک فرد منتخب کریں۔';

  @override
  String get selectRelationship => 'رشتہ منتخب کریں';

  @override
  String missingParentWarning(String name) {
    return '$name کے والدین درج نہیں ہیں۔ بہن بھائی شامل کرنے سے پہلے والد یا والدہ شامل کریں۔';
  }

  @override
  String get thisPerson => 'یہ فرد';

  @override
  String get parentLinkType => 'والدین کے تعلق کی قسم';

  @override
  String get profileDetails => 'پروفائل کی تفصیلات';

  @override
  String get linkExistingMember => 'شجرے میں پہلے سے موجود رکن کو جوڑیں';

  @override
  String get personLabel => 'فرد';

  @override
  String get additionalVanshavaliDetails => 'اضافی ونشاولی تفصیلات';

  @override
  String get relativeSaved => 'رشتہ دار محفوظ ہو گیا۔';

  @override
  String get possibleDuplicate => 'ممکنہ دوہرا نام';

  @override
  String get duplicateExistsMsg =>
      'آپ کے شجرے میں اس نام کا فرد پہلے سے موجود ہے۔';

  @override
  String get useAction => 'استعمال کریں';

  @override
  String get createNewAnyway => 'پھر بھی نیا بنائیں';

  @override
  String get fullNameRequired => 'پورا نام *';

  @override
  String get nameRequiredError => 'نام ضروری ہے۔';

  @override
  String clearField(String label) {
    return '$label صاف کریں';
  }

  @override
  String editPersonTitle(String name) {
    return '$name میں ترمیم';
  }

  @override
  String get changesSaved => 'تبدیلیاں محفوظ ہو گئیں۔';

  @override
  String get familyDetailsSaved => 'خاندانی تفصیلات محفوظ ہو گئیں۔';

  @override
  String get vanshavaliTitleField => 'ونشاولی عنوان';

  @override
  String get district => 'ضلع';

  @override
  String get taluka => 'تحصیل / تعلقہ';

  @override
  String get nativeVillageHelper => 'فہرست سے منتخب کریں یا دوسرا گاؤں لکھیں';

  @override
  String get joinRequestsTitle => 'شمولیت کی درخواستیں';

  @override
  String get noPendingRequests => 'کوئی زیر التواء درخواست نہیں ہے۔';

  @override
  String wantsToJoinTree(String name) {
    return '$name کے طور پر آپ کے شجرے میں شامل ہونا چاہتے ہیں';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name کے ریکارڈ پر دعویٰ کرنا چاہتے ہیں';
  }

  @override
  String sentOnDate(String date) {
    return '$date کو بھیجا گیا';
  }

  @override
  String get reject => 'مسترد کریں';

  @override
  String get approve => 'منظور کریں';

  @override
  String get requestRejected => 'درخواست مسترد کر دی گئی۔';

  @override
  String get requestApproved => 'درخواست منظور کر لی گئی۔';

  @override
  String get waitingForApproval => 'منظوری کا انتظار';

  @override
  String get vanshavaliSetup => 'ونشاولی سیٹ اپ';

  @override
  String get pendingApprovalMessage =>
      'آپ کی درخواست بھیج دی گئی ہے۔ منظوری تک ارکان کے نام یا شجرہ نظر نہیں آئیں گے۔';

  @override
  String get checkApprovalStatus => 'منظوری کی حیثیت چیک کریں';

  @override
  String get aboutYou => 'آپ کے بارے میں';

  @override
  String get identifyFamilyChain => 'اپنا خاندانی سلسلہ شناخت کریں';

  @override
  String get identifyFamilyChainHint =>
      'والد کا نام یا تاریخ پیدائش سے معلوم ہو سکتا ہے کہ کسی رکن نے آپ کو پہلے سے شامل کیا ہے یا نہیں۔';

  @override
  String get fathersName => 'والد کا نام';

  @override
  String get familyOrigin => 'خاندانی اصل';

  @override
  String get isThisYou => 'کیا یہ آپ ہیں؟';

  @override
  String get matchingRecordsFound =>
      'موجودہ شجرے میں ملتے جلتے ریکارڈ ملے ہیں۔ تصدیق کریں۔';

  @override
  String fatherValue(String name) {
    return 'والد: $name';
  }

  @override
  String kulValue(String kul) {
    return 'خاندان: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'گوترا: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'گاؤں: $village';
  }

  @override
  String get yesThisIsMe => 'جی ہاں، یہ میں ہوں';

  @override
  String get searchByVillage => 'گاؤں کے ذریعے تلاش کریں';

  @override
  String get searchVanshavaliByVillage => 'گاؤں کے مطابق ونشاولی تلاش کریں';

  @override
  String get matchingFamilies => 'ملتے جلتے خاندان';

  @override
  String get noMatchingVanshavali => 'اس گاؤں یا آس پاس کوئی ونشاولی نہیں ملی۔';

  @override
  String get nearbyFamilies => 'درست مطابقت نہیں ملی۔ قریبی دیہات کے خاندان:';

  @override
  String familyNamedKul(String kul) {
    return '$kul خاندان';
  }

  @override
  String generationsCount(int count) {
    return 'نسلیں: $count';
  }

  @override
  String get requestToJoin => 'شمولیت کی درخواست کریں';

  @override
  String get startNewVanshavali => 'نئی ونشاولی شروع کریں';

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
  String get uploadPhoto => 'تصویر اپ لوڈ کریں';

  @override
  String get chooseFromGalleryOrCamera => 'گیلری یا کیمرے سے منتخب کریں';

  @override
  String get camera => 'کیمرہ';

  @override
  String get gallery => 'گیلری';

  @override
  String get changePhoto => 'تصویر تبدیل کریں';

  @override
  String get removePhoto => 'تصویر ہٹائیں';

  @override
  String get removePhotoTitle => 'تصویر ہٹائیں؟';

  @override
  String get removePhotoBody =>
      'اس سے اپ لوڈ کردہ تصویر ہٹ جائے گی اور نام کے ابتدائی حروف دکھائی دیں گے۔';

  @override
  String get photoUpdated => 'تصویر اپ ڈیٹ ہو گئی۔';

  @override
  String get photoRemoved => 'تصویر ہٹا دی گئی۔';

  @override
  String get photoUploadFailed =>
      'تصویر اپ لوڈ ناکام رہی۔ رکن کی تفصیلات محفوظ کر لی گئیں—آپ دوبارہ کوشش کر سکتے ہیں۔';

  @override
  String get retryPhotoUpload => 'دوبارہ تصویر اپ لوڈ کریں';

  @override
  String get cropPhoto => 'تصویر کراپ کریں';

  @override
  String get saveMember => 'رکن محفوظ کریں';

  @override
  String get personalDetails => 'ذاتی تفصیلات';

  @override
  String get relationshipDetails => 'رشتے کی تفصیلات';

  @override
  String get photoPickFailed => 'منتخب تصویر لوڈ نہیں ہو سکی۔';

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
