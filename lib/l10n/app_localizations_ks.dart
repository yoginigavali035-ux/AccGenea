// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kashmiri (`ks`).
class AppLocalizationsKs extends AppLocalizations {
  AppLocalizationsKs([String locale = 'ks']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'روٗٹس تہٕ برانچز';

  @override
  String get familyTree => 'خاندٲنی شجرہ';

  @override
  String get vanshavali => 'ونشاولی';

  @override
  String get treeTab => 'شجرہ';

  @override
  String get listTab => 'فہرست';

  @override
  String get cancel => 'منسوخ';

  @override
  String get close => 'بند کٔرو';

  @override
  String get save => 'محفوظ کٔرو';

  @override
  String get saveChanges => 'تبدیلیہٕ محفوظ کٔرو';

  @override
  String get saveDetails => 'تفصیل محفوظ کٔرو';

  @override
  String get saving => 'محفوظ گژھان...';

  @override
  String get delete => 'مٹٲوِو';

  @override
  String get edit => 'ترمیم کٔرو';

  @override
  String get retry => 'بیٚیہِ کوٗشش';

  @override
  String get tryAgain => 'بیٚیہِ کوٗشش کٔرو';

  @override
  String get refresh => 'تازہ کٔرو';

  @override
  String get back => 'واپس';

  @override
  String get search => 'ژھانڈِو';

  @override
  String get continueLabel => 'جٲری تھٲوِو';

  @override
  String get unknown => 'نامعلوٗم';

  @override
  String get none => 'کانٛہہ تہِ نہٕ';

  @override
  String get noneRecorded => 'کانٛہہ ریکارڈ چُھ نہٕ درج۔';

  @override
  String get notSelected => 'منتخب نہٕ';

  @override
  String get youBadge => 'تۄہہِ';

  @override
  String get unlinked => 'غیر مربوط';

  @override
  String get unlinkedMembers => 'غیر مربوط رُکُن';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رُکُن',
      one: '1 رُکُن',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total منٛزٕ $shown رُکُن';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رُکُن ہٲوِو',
      one: '1 رُکُن ہٲوِو',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'نسٕل $n';
  }

  @override
  String genShort(int n) {
    return 'نسٕل $n';
  }

  @override
  String allCount(int count) {
    return 'سٲری ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'نسٕل $n ($count)';
  }

  @override
  String get generationOldest => 'نسٕل 1 — ساروٕے کھۄتہٕ پُرٲنی بُزرگ';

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
    return '$names سُنٛد اولاد';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents سٕنٛدِ $count اولاد',
      one: '$parents سُنٛد 1 اولاد',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'مٲلؠ ماجہِ درج نٔہ';

  @override
  String parentsLabel(String names) {
    return 'مٲلؠ ماجہِ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'شریکِ حیات: $names';
  }

  @override
  String get marriedTo => 'نکاح شدہ';

  @override
  String get accountAndOptions => 'اکاؤنٹ تہٕ اختیار';

  @override
  String get myProfile => 'میٲنؠ پروفائل';

  @override
  String get editFamilyDetails => 'خاندٲنی تفصیل بدلٲوِو';

  @override
  String get language => 'زبان';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get signOutConfirmTitle => 'سائن آؤٹ کٔرو؟';

  @override
  String get signOutConfirmBody =>
      'کیٛاہ تُہہِ چھیہِ پننہِ اکاؤنٹہٕ منٛزٕ سائن آؤٹ کرُن؟';

  @override
  String get chooseLanguage => 'زبان ژٲرو';

  @override
  String get selectPreferredLanguage => 'پنٕنؠ پسندیٖدہ زبان ژٲرو۔';

  @override
  String get searchLanguageHint => 'زبان ژھانڈِو';

  @override
  String get noMatchingLanguages => 'کانٛہہ زبان آیہِ نہٕ لبنہٕ۔';

  @override
  String get applyLanguage => 'زبان لاگو کٔرو';

  @override
  String languageApplied(String language) {
    return 'زبان گیہِ $language منٛز تبدیل۔';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'خیر مقدم';

  @override
  String get createAccountTitle => 'اکاؤنٹ بنٲوِو';

  @override
  String get signInSubtitle => 'پنُن خاندٲنی شجرہ وُچھنہٕ خٲطرٕ سائن ان کٔرو۔';

  @override
  String get registerSubtitle => 'چند سیکنڈن منٛز شجرہ نسب شروٗع کٔرو۔';

  @override
  String get emailLabel => 'ای میل';

  @override
  String get passwordLabel => 'پاس ورڈ';

  @override
  String get confirmPasswordLabel => 'پاس ورڈ تصدیق کٔرو';

  @override
  String get showPassword => 'پاس ورڈ ہٲوِو';

  @override
  String get hidePassword => 'پاس ورڈ کھٹِو';

  @override
  String get showConfirmPassword => 'تصدیقی پاس ورڈ ہٲوِو';

  @override
  String get hideConfirmPassword => 'تصدیقی پاس ورڈ کھٹِو';

  @override
  String get signInButton => 'سائن ان';

  @override
  String get createAccountButton => 'اکاؤنٹ بنٲوِو';

  @override
  String get dontHaveAccount => 'اکاؤنٹ چُھ نہٕ؟ ';

  @override
  String get createOneAction => 'نٔو بنٲوِو';

  @override
  String get alreadyHaveAccount => 'گۄڈٕ پؠٹھٕ اکاؤنٹ چُھ؟ ';

  @override
  String get invalidEmailError => 'صحیح ای میل پتہ درج کٔرو۔';

  @override
  String get passwordRequiredError => 'پاس ورڈ چُھ ضروٗری۔';

  @override
  String get passwordLengthError =>
      'پاس ورڈ گژھہِ کم از کم 6 حروفن ہُنٛد آسُن۔';

  @override
  String get passwordsMismatchError => 'پاس ورڈ چِھ نہٕ میٖلان۔';

  @override
  String get sessionExpired => 'تُہُنٛد سیشن ختم گۆو۔ بیٚیہِ سائن ان کٔرو۔';

  @override
  String get serverNotReady => 'سرور چُھ نہٕ وۄنؠ تیار۔';

  @override
  String get familyTreeLogoLabel => 'خاندٲنی شجرہ لوگو';

  @override
  String get familyIllustrationLabel => 'خاندٲنی شجرہ تصویر';

  @override
  String get joinRequestsTooltip => 'شمولیتٕچ درخواستہٕ';

  @override
  String get addRelative => 'رشتہ دار رلٲوِو';

  @override
  String get noFamilyMembersYet => 'وۄنؠ تام کانٛہہ رُکُن نٔہ';

  @override
  String get vanshavaliSubtitle => 'نسلہٕ وار خاندٲنی تاریخ';

  @override
  String get familyDetailsTitle => 'خاندٲنی تفصیل';

  @override
  String get familyField => 'خاندان';

  @override
  String get familyVanshavali => 'خاندٲنی ونشاولی';

  @override
  String get kulSurname => 'کُل / زات';

  @override
  String get gotra => 'گوترہ';

  @override
  String get nativeVillage => 'آبائی گام';

  @override
  String get printSavePdf => 'پرنٹ / PDF محفوظ';

  @override
  String get preparingPdf => 'تیار گژھان…';

  @override
  String get editDetails => 'تفصیل بدلٲوِو';

  @override
  String get printFailed => 'ونشاولی پرنٹ آیہِ نہٕ کرنہٕ۔';

  @override
  String get familyMembersTitle => 'خاندانٕکؠ رُکُن';

  @override
  String get familyMembersSubtitle => 'خاندانٕکؠ سٲری رُکُن';

  @override
  String get searchMembersHint => 'ناو، رشتہ یا جایہِ سۭتؠ ژھانڈِو';

  @override
  String get clearSearch => 'ژھانڈُن صاف کٔرو';

  @override
  String get filterMembers => 'رُکُن فلٹر کٔرو';

  @override
  String get showAll => 'سٲری ہٲوِو';

  @override
  String get noMatchingMembers => 'کانٛہہ رُکُن آو نہٕ لبنہٕ۔';

  @override
  String get allMembers => 'سٲری رُکُن';

  @override
  String get generationHeading => 'نسٕل';

  @override
  String get genderHeading => 'جنس';

  @override
  String get relationshipHeading => 'رشتہ';

  @override
  String get personNoLongerInTree => 'یہِ شخص چُھ نہٕ وۄنؠ شجرس منٛز۔';

  @override
  String get deletePersonTitle => 'شخص مٹٲوِو؟';

  @override
  String deletePersonBody(String name) {
    return '$name مٹٲوِو تہٕ سٲری تعلق ختم کٔرو؟';
  }

  @override
  String personDeleted(String name) {
    return '$name آو مٹاونہٕ۔';
  }

  @override
  String get editProfileDetails => 'پروفائل تفصیل بدلٲوِو';

  @override
  String get quickAddRelative => 'جلدی رشتہ دار رلٲوِو';

  @override
  String quickAddRelation(String relation) {
    return '$relation رلٲوِو';
  }

  @override
  String get profileInformation => 'پروفائل معلومات';

  @override
  String get parents => 'مٲلؠ ماجہِ';

  @override
  String get spouses => 'شریکِ حیات';

  @override
  String get children => 'اولاد';

  @override
  String get siblings => 'بٲے تہٕ بیٚنہِ';

  @override
  String get readOnlyRecordNote =>
      'صرف سُہ رُکُن ہٮ۪کہِ تبدیلی کٔرِتھ ییٚمؠ یہِ ریکارڈ رلٲوِتھ آسہِ۔';

  @override
  String get born => 'زۄن';

  @override
  String get dateOfBirth => 'پیدائشُک تاریخ';

  @override
  String get birthplace => 'زایہِ جاے';

  @override
  String get marriageDate => 'نکاحُک تاریخ';

  @override
  String get married => 'نکاح';

  @override
  String get deathDate => 'وفاتُک تاریخ';

  @override
  String get died => 'وفات';

  @override
  String get currentPlace => 'موجودہ جاے';

  @override
  String get livesIn => 'روزان چُھ';

  @override
  String get maidenName => 'مٲلؠ گَرُک ناو';

  @override
  String get parentsVillage => 'مٲلؠ ماجہِ ہُنٛد گام';

  @override
  String get spouseCountLabel => 'شریکِ حیات';

  @override
  String get notes => 'نوٹ';

  @override
  String get son => 'نیچو';

  @override
  String get daughter => 'کور';

  @override
  String get child => 'اولاد';

  @override
  String get brother => 'بوے';

  @override
  String get sister => 'بیٚنہِ';

  @override
  String get sibling => 'بوے/بیٚنہِ';

  @override
  String get spouse => 'شریکِ حیات';

  @override
  String get father => 'مول';

  @override
  String get mother => 'ماج';

  @override
  String get relativeDefault => 'رشتہ دار';

  @override
  String get genderUnspecified => 'غیر مقرر';

  @override
  String get genderFemale => 'زنان';

  @override
  String get genderMale => 'مرد';

  @override
  String get genderOther => 'بیٛاکھ';

  @override
  String get parentBiological => 'اصلی';

  @override
  String get parentAdoptive => 'گود';

  @override
  String get parentStep => 'سوتیلہٕ';

  @override
  String get addRelativeSubtitle => 'شجرہ نسبس منٛز نٔو رُکُن رلٲوِو';

  @override
  String get relativeOf => 'کٔمؠ سُنٛد رشتہ دار';

  @override
  String get choosePersonError => 'اکھ شخص ژٲرو۔';

  @override
  String get selectRelationship => 'رشتہ ژٲرو';

  @override
  String missingParentWarning(String name) {
    return '$name سٕنٛدؠ مٲلؠ ماجہِ درج نٔہ۔ گۄڈٕ مول یا ماج رلٲوِو۔';
  }

  @override
  String get thisPerson => 'یہِ شخص';

  @override
  String get parentLinkType => 'والدین تعلق قسم';

  @override
  String get profileDetails => 'پروفائل تفصیل';

  @override
  String get linkExistingMember => 'شجرس منٛز موجود رُکُن رلٲوِو';

  @override
  String get personLabel => 'شخص';

  @override
  String get additionalVanshavaliDetails => 'اضٲفی ونشاولی تفصیل';

  @override
  String get relativeSaved => 'رشتہ دار آو محفوظ کرنہٕ۔';

  @override
  String get possibleDuplicate => 'ممکنہ دوہر ناو';

  @override
  String get duplicateExistsMsg => 'شجرس منٛز چُھ یَتھ ناوُک شخص گۄڈٕ پؠٹھٕ۔';

  @override
  String get useAction => 'استعمال کٔرو';

  @override
  String get createNewAnyway => 'تٔتہِ پَتہٕ نٔو بنٲوِو';

  @override
  String get fullNameRequired => 'پوٗرٕ ناو *';

  @override
  String get nameRequiredError => 'ناو چُھ ضروٗری۔';

  @override
  String clearField(String label) {
    return '$label صاف کٔرو';
  }

  @override
  String editPersonTitle(String name) {
    return '$name بدلٲوِو';
  }

  @override
  String get changesSaved => 'تبدیلیہٕ محفوظ گٔیہِ۔';

  @override
  String get familyDetailsSaved => 'خاندٲنی تفصیل محفوظ گٔیہِ۔';

  @override
  String get vanshavaliTitleField => 'ونشاولی عنوان';

  @override
  String get district => 'ضلع';

  @override
  String get taluka => 'تحصیل';

  @override
  String get nativeVillageHelper => 'فہرستہِ منٛزٕ ژٲرو یا گام لیکھِو';

  @override
  String get joinRequestsTitle => 'شمولیتٕچ درخواستہٕ';

  @override
  String get noPendingRequests => 'کانٛہہ درخواست چھےٚ نہٕ بٲقی۔';

  @override
  String wantsToJoinTree(String name) {
    return '$name پٲٹھؠ شجرس منٛز شامل گژھُن یژھان';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ریکارڈس پیٹھ دعویٰ یژھان';
  }

  @override
  String sentOnDate(String date) {
    return '$date پیٹھ سوزنہٕ آمت';
  }

  @override
  String get reject => 'رد کٔرو';

  @override
  String get approve => 'منظوٗر کٔرو';

  @override
  String get requestRejected => 'درخواست گیہِ رد۔';

  @override
  String get requestApproved => 'درخواست گیہِ منظوٗر۔';

  @override
  String get waitingForApproval => 'منظوٗری ہُنٛد انتظار';

  @override
  String get vanshavaliSetup => 'ونشاولی سیٹ اپ';

  @override
  String get pendingApprovalMessage =>
      'تُہٕنٛز درخواست گیہِ سوزنہٕ۔ منظوٗری تام ناو نظر نٔہ یِن۔';

  @override
  String get checkApprovalStatus => 'منظوٗری حالت وُچھِو';

  @override
  String get aboutYou => 'تۄہہِ متعلق';

  @override
  String get identifyFamilyChain => 'خاندٲنی سلسلہٕ سڃاڻو';

  @override
  String get identifyFamilyChainHint =>
      'مولُک ناو یا پیدائشُک تاریخ مدد کران ریکارڈ لبنس منٛز۔';

  @override
  String get fathersName => 'مولُک ناو';

  @override
  String get familyOrigin => 'خاندٲنی اصل';

  @override
  String get isThisYou => 'کیٛاہ یہِ تُہہِ چھیہِ؟';

  @override
  String get matchingRecordsFound => 'ریکارڈ لبنہٕ آیہِ۔ تصدیق کٔرو۔';

  @override
  String fatherValue(String name) {
    return 'مول: $name';
  }

  @override
  String kulValue(String kul) {
    return 'کُل: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'گوترہ: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'گام: $village';
  }

  @override
  String get yesThisIsMe => 'آ، یہِ چُھس بہٕ';

  @override
  String get searchByVillage => 'گام سۭتؠ ژھانڈِو';

  @override
  String get searchVanshavaliByVillage => 'گام مطٲبق ونشاولی ژھانڈِو';

  @override
  String get matchingFamilies => 'ملندڑ خاندان';

  @override
  String get noMatchingVanshavali =>
      'یتھ گامس منٛز کانٛہہ ونشاولی آیہِ نہٕ لبنہٕ۔';

  @override
  String get nearbyFamilies => 'نزدیٖکی گامن ہٕنٛدؠ خاندان:';

  @override
  String familyNamedKul(String kul) {
    return '$kul خاندان';
  }

  @override
  String generationsCount(int count) {
    return 'نسلہٕ: $count';
  }

  @override
  String get requestToJoin => 'شمولیتٕچ درخواست';

  @override
  String get startNewVanshavali => 'نٔو ونشاولی شروٗع کٔرو';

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
