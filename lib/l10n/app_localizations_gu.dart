// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'રૂટ્સ એન્ડ બ્રાન્ચિસ';

  @override
  String get familyTree => 'કુટુંબ વૃક્ષ';

  @override
  String get vanshavali => 'વંશાવળી';

  @override
  String get treeTab => 'વૃક્ષ';

  @override
  String get listTab => 'યાદી';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get close => 'बंद કરો';

  @override
  String get save => 'સાચવો';

  @override
  String get saveChanges => 'ફેરફારો સાચવો';

  @override
  String get saveDetails => 'વિગતો સાચવો';

  @override
  String get saving => 'સાચવી રહ્યું છે...';

  @override
  String get delete => 'કાઢી નાખો';

  @override
  String get edit => 'સંપાદિત કરો';

  @override
  String get retry => 'ફરી પ્રયાસ કરો';

  @override
  String get tryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get refresh => 'તાજું કરો';

  @override
  String get back => 'પાછા';

  @override
  String get search => 'શોધો';

  @override
  String get continueLabel => 'આગળ વધો';

  @override
  String get unknown => 'અજાણ્યું';

  @override
  String get none => 'કોઈ નહીં';

  @override
  String get noneRecorded => 'કોઈ નોંધ નથી.';

  @override
  String get notSelected => 'પસંદ કરેલ નથી';

  @override
  String get youBadge => 'તમે';

  @override
  String get unlinked => 'અસંબદ્ધ';

  @override
  String get unlinkedMembers => 'અસંબદ્ધ સભ્યો';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સભ્યો',
      one: '1 સભ્ય',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total માંથી $shown સભ્યો';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સભ્યો બતાવો',
      one: '1 સભ્ય બતાવો',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'પેઢી $n';
  }

  @override
  String genShort(int n) {
    return 'પેઢી $n';
  }

  @override
  String allCount(int count) {
    return 'બધા ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'પેઢી $n ($count)';
  }

  @override
  String get generationOldest => 'પેઢી 1 — સૌથી જૂના જાણીતા પૂર્વજો';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સંતાનો',
      one: '1 સંતાન',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names ના સંતાનો';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents ના $count સંતાનો',
      one: '$parents નું 1 સંતાન',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'માતાપિતા નોંધાયેલા નથી';

  @override
  String parentsLabel(String names) {
    return 'માતાપિતા: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'જીવનસાથી: $names';
  }

  @override
  String get marriedTo => 'પરિણીત';

  @override
  String get accountAndOptions => 'ખાતું અને વિકલ્પો';

  @override
  String get myProfile => 'મારી પ્રોફાઇલ';

  @override
  String get editFamilyDetails => 'કુટુંબ વિગતો સંપાદિત કરો';

  @override
  String get language => 'ભાષા';

  @override
  String get signOut => 'સાઇન આઉટ';

  @override
  String get signOutConfirmTitle => 'સાઇન આઉટ કરવું?';

  @override
  String get signOutConfirmBody =>
      'શું તમે ખરેખર તમારા ખાતામાંથી સાઇન આઉટ કરવા માંગો છો?';

  @override
  String get chooseLanguage => 'ભાષા પસંદ કરો';

  @override
  String get selectPreferredLanguage => 'તમારી પસંદગીની ભાષા પસંદ કરો.';

  @override
  String get searchLanguageHint => 'ભાષા શોધો';

  @override
  String get noMatchingLanguages => 'કોઈ મળતી ભાષા મળી નથી.';

  @override
  String get applyLanguage => 'ભાષા લાગુ કરો';

  @override
  String languageApplied(String language) {
    return 'ભાષા $language પર અપડેટ કરવામાં આવી.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ફરી સ્વાગત છે';

  @override
  String get createAccountTitle => 'ખાતું બનાવો';

  @override
  String get signInSubtitle => 'તમારું ખાનગી કુટુંબ વૃક્ષ જોવા સાઇન ઇન કરો.';

  @override
  String get registerSubtitle =>
      'સેકન્ડોમાં તમારું કુટુંબ વૃક્ષ શરૂ કરો અથવા જોડાઓ.';

  @override
  String get emailLabel => 'ઈમેલ';

  @override
  String get passwordLabel => 'પાસવર્ડ';

  @override
  String get confirmPasswordLabel => 'પાસવર્ડની પુષ્ટિ કરો';

  @override
  String get showPassword => 'પાસવર્ડ બતાવો';

  @override
  String get hidePassword => 'પાસવર્ડ છુપાવો';

  @override
  String get showConfirmPassword => 'પુષ્ટિ પાસવર્ડ બતાવો';

  @override
  String get hideConfirmPassword => 'પુષ્ટિ પાસવર્ડ છુપાવો';

  @override
  String get signInButton => 'સાઇન ઇન';

  @override
  String get createAccountButton => 'ખાતું બનાવો';

  @override
  String get dontHaveAccount => 'ખાતું નથી? ';

  @override
  String get createOneAction => 'નવું બનાવો';

  @override
  String get alreadyHaveAccount => 'પહેલેથી ખાતું છે? ';

  @override
  String get invalidEmailError => 'માન્ય ઈમેલ સરનામું દાખલ કરો.';

  @override
  String get passwordRequiredError => 'પાસવર્ડ જરૂરી છે.';

  @override
  String get passwordLengthError => 'પાસવર્ડ ઓછામાં ઓછા 6 અક્ષરોનો હોવો જોઈએ.';

  @override
  String get passwordsMismatchError => 'પાસવર્ડ મેળ ખાતા નથી.';

  @override
  String get sessionExpired =>
      'તમારું સત્ર સમાપ્ત થઈ ગયું છે. કૃપા કરીને ફરી સાઇન ઇન કરો.';

  @override
  String get serverNotReady => 'સર્વર હજુ તૈયાર નથી.';

  @override
  String get familyTreeLogoLabel => 'કુટુંબ વૃક્ષ લોગો';

  @override
  String get familyIllustrationLabel => 'કુટુંબ વૃક્ષ ચિત્ર';

  @override
  String get joinRequestsTooltip => 'જોડાવાની વિનંતીઓ';

  @override
  String get addRelative => 'સંબંધી ઉમેરો';

  @override
  String get noFamilyMembersYet => 'હજુ સુધી કોઈ કુટુંબ સભ્ય નથી';

  @override
  String get vanshavaliSubtitle => 'પેઢી-દર-પેઢી કૌટુંબિક ઇતિહાસ';

  @override
  String get familyDetailsTitle => 'કુટુંબની વિગતો';

  @override
  String get familyField => 'કુટુંબ';

  @override
  String get familyVanshavali => 'કૌટુંબિક વંશાવળી';

  @override
  String get kulSurname => 'કુળ / અટક';

  @override
  String get gotra => 'ગોત્ર';

  @override
  String get nativeVillage => 'મૂળ ગામ';

  @override
  String get printSavePdf => 'પ્રિન્ટ / PDF સાચવો';

  @override
  String get preparingPdf => 'તૈયાર થઈ રહ્યું છે…';

  @override
  String get editDetails => 'વિગતો સંપાદિત કરો';

  @override
  String get printFailed => 'વંશાવળી પ્રિન્ટ કરી શકાઈ નહીં.';

  @override
  String get familyMembersTitle => 'કુટુંબના સભ્યો';

  @override
  String get familyMembersSubtitle => 'તમારા કુટુંબના બધા સભ્યો';

  @override
  String get searchMembersHint => 'નામ, સંબંધ અથવા સ્થળ દ્વારા શોધો';

  @override
  String get clearSearch => 'શોધ સાફ કરો';

  @override
  String get filterMembers => 'સભ્યો ફિલ્ટર કરો';

  @override
  String get showAll => 'બધું બતાવો';

  @override
  String get noMatchingMembers => 'કોઈ મળતા સભ્યો મળ્યા નથી.';

  @override
  String get allMembers => 'બધા સભ્યો';

  @override
  String get generationHeading => 'પેઢી';

  @override
  String get genderHeading => 'લિંગ';

  @override
  String get relationshipHeading => 'સંબંધ';

  @override
  String get personNoLongerInTree => 'આ વ્યક્તિ હવે તમારા વૃક્ષમાં નથી.';

  @override
  String get deletePersonTitle => 'વ્યક્તિને કાઢી નાખવી?';

  @override
  String deletePersonBody(String name) {
    return '$name ને કાઢી નાખવા અને તેમની બધી લિંક દૂર કરવી?';
  }

  @override
  String personDeleted(String name) {
    return '$name ને કાઢી નાખવામાં આવ્યા.';
  }

  @override
  String get editProfileDetails => 'પ્રોફાઇલ વિગતો સંપાદિત કરો';

  @override
  String get quickAddRelative => 'ઝડપી સંબંધી ઉમેરો';

  @override
  String quickAddRelation(String relation) {
    return '$relation ઉમેરો';
  }

  @override
  String get profileInformation => 'પ્રોફાઇલ માહિતી';

  @override
  String get parents => 'માતાપિતા';

  @override
  String get spouses => 'જીવનસાથી';

  @override
  String get children => 'સંતાનો';

  @override
  String get siblings => 'ભાઈ-બહેન';

  @override
  String get readOnlyRecordNote =>
      'ફક્ત આ રેકોર્ડ ઉમેરનાર અથવા દાવો કરનાર સભ્ય જ તેમાં ફેરફાર કરી શકે છે.';

  @override
  String get born => 'જન્મ';

  @override
  String get dateOfBirth => 'જન્મ તારીખ';

  @override
  String get birthplace => 'જન્મ સ્થળ';

  @override
  String get marriageDate => 'લગ્ન તારીખ';

  @override
  String get married => 'લગ્ન';

  @override
  String get deathDate => 'મૃત્યુ તારીખ';

  @override
  String get died => 'અવસાન';

  @override
  String get currentPlace => 'હાલનું સ્થળ';

  @override
  String get livesIn => 'રહે છે';

  @override
  String get maidenName => 'પિયરનું નામ';

  @override
  String get parentsVillage => 'માતાપિતાનું ગામ';

  @override
  String get spouseCountLabel => 'જીવનસાથી';

  @override
  String get notes => 'નોંધ';

  @override
  String get son => 'પુત્ર';

  @override
  String get daughter => 'પુત્રી';

  @override
  String get child => 'સંતાન';

  @override
  String get brother => 'ભાઈ';

  @override
  String get sister => 'બહેન';

  @override
  String get sibling => 'ભાઈ/બહેન';

  @override
  String get spouse => 'જીવનસાથી';

  @override
  String get father => 'પિતા';

  @override
  String get mother => 'માતા';

  @override
  String get relativeDefault => 'સંબંધી';

  @override
  String get genderUnspecified => 'નિર્દિષ્ટ નથી';

  @override
  String get genderFemale => 'સ્ત્રી';

  @override
  String get genderMale => 'પુરુષ';

  @override
  String get genderOther => 'અન્ય';

  @override
  String get parentBiological => 'જૈવિક';

  @override
  String get parentAdoptive => 'દત્તક';

  @override
  String get parentStep => 'સાવકું';

  @override
  String get addRelativeSubtitle => 'તમારા કુટુંબ વૃક્ષમાં સભ્ય ઉમેરો';

  @override
  String get relativeOf => 'કોના સંબંધી';

  @override
  String get choosePersonError => 'વ્યક્તિ પસંદ કરો.';

  @override
  String get selectRelationship => 'સંબંધ પસંદ કરો';

  @override
  String missingParentWarning(String name) {
    return '$name ના માતાપિતા હજુ નોંધાયેલા નથી. ભાઈ-બહેન ઉમેરવા પહેલા પિતા કે માતા ઉમેરો.';
  }

  @override
  String get thisPerson => 'આ વ્યક્તિ';

  @override
  String get parentLinkType => 'માતાપિતા સંબંધ પ્રકાર';

  @override
  String get profileDetails => 'પ્રોફાઇલ વિગતો';

  @override
  String get linkExistingMember => 'વૃક્ષમાં પહેલાથી રહેલા સભ્યને લિંક કરો';

  @override
  String get personLabel => 'વ્યક્તિ';

  @override
  String get additionalVanshavaliDetails => 'વધારાની વંશાવળી વિગતો';

  @override
  String get relativeSaved => 'સંબંધી સાચવવામાં આવ્યા.';

  @override
  String get possibleDuplicate => 'સંભવિત ડુપ્લિકેટ';

  @override
  String get duplicateExistsMsg => 'તમારા વૃક્ષમાં આ નામની વ્યક્તિ પહેલેથી છે.';

  @override
  String get useAction => 'વાપરો';

  @override
  String get createNewAnyway => 'છતાં નવું બનાવો';

  @override
  String get fullNameRequired => 'પૂરું નામ *';

  @override
  String get nameRequiredError => 'નામ જરૂરી છે.';

  @override
  String clearField(String label) {
    return '$label સાફ કરો';
  }

  @override
  String editPersonTitle(String name) {
    return '$name સંપાદિત કરો';
  }

  @override
  String get changesSaved => 'ફેરફારો સાચવવામાં આવ્યા.';

  @override
  String get familyDetailsSaved => 'કુટુંબ વિગતો સાચવવામાં આવી.';

  @override
  String get vanshavaliTitleField => 'વંશાવળી શીર્ષક';

  @override
  String get district => 'જિલ્લો';

  @override
  String get taluka => 'તાલુકો';

  @override
  String get nativeVillageHelper => 'યાદીમાંથી પસંદ કરો અથવા બીજું ગામ લખો';

  @override
  String get joinRequestsTitle => 'જોડાવાની વિનંતીઓ';

  @override
  String get noPendingRequests => 'કોઈ બાકી વિનંતી નથી.';

  @override
  String wantsToJoinTree(String name) {
    return '$name તરીકે તમારા વૃક્ષમાં જોડાવા માંગે છે';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ના રેકોર્ડ પર દાવો કરવા માંગે છે';
  }

  @override
  String sentOnDate(String date) {
    return '$date ના રોજ મોકલેલ';
  }

  @override
  String get reject => 'નકારો';

  @override
  String get approve => 'મંજૂર કરો';

  @override
  String get requestRejected => 'વિનંતી નકારી.';

  @override
  String get requestApproved => 'વિનંતી મંજૂર કરી.';

  @override
  String get waitingForApproval => 'મંજૂરીની રાહ જોવાઈ રહી છે';

  @override
  String get vanshavaliSetup => 'વંશાવળી સેટઅપ';

  @override
  String get pendingApprovalMessage =>
      'શેર કરેલ વંશાવળીમાં જોડાવાની તમારી વિનંતી મોકલાઈ છે. મંજૂરી મળે ત્યાં સુધી સભ્યોના નામ કે વૃક્ષ ડેટા દેખાશે નહીં.';

  @override
  String get checkApprovalStatus => 'મંજૂરીની સ્થિતિ તપાસો';

  @override
  String get aboutYou => 'તમારા વિશે';

  @override
  String get identifyFamilyChain => 'તમારી કૌટુંબિક સાંકળ ઓળખો';

  @override
  String get identifyFamilyChainHint =>
      'જો કોઈ સભ્યે તમને પહેલેથી ઉમેર્યા હોય, તો તમારા પિતાનું નામ અથવા જન્મ તારીખથી અમે તમને શોધી શકીએ છીએ.';

  @override
  String get fathersName => 'પિતાનું નામ';

  @override
  String get familyOrigin => 'કૌટુંબિક મૂળ';

  @override
  String get isThisYou => 'શું આ તમે છો?';

  @override
  String get matchingRecordsFound =>
      'હાલની વંશાવળીમાં મળતા રેકોર્ડ મળ્યા છે. જોડાવાની વિનંતી મોકલવા ખાતરી કરો.';

  @override
  String fatherValue(String name) {
    return 'પિતા: $name';
  }

  @override
  String kulValue(String kul) {
    return 'કુળ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ગોત્ર: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ગામ: $village';
  }

  @override
  String get yesThisIsMe => 'હા, આ હું છું';

  @override
  String get searchByVillage => 'ગામ દ્વારા શોધો';

  @override
  String get searchVanshavaliByVillage => 'ગામ દ્વારા વંશાવળી શોધો';

  @override
  String get matchingFamilies => 'મળતા કુટુંબો';

  @override
  String get noMatchingVanshavali =>
      'આ ગામમાં અથવા નજીકમાં કોઈ મળતી વંશાવળી મળી નથી.';

  @override
  String get nearbyFamilies => 'ચોક્કસ મેળ મળ્યો નહીં. નજીકના ગામોના કુટુંબો:';

  @override
  String familyNamedKul(String kul) {
    return '$kul પરિવાર';
  }

  @override
  String generationsCount(int count) {
    return 'પેઢીઓ: $count';
  }

  @override
  String get requestToJoin => 'જોડાવા માટે વિનંતી કરો';

  @override
  String get startNewVanshavali => 'નવી વંશાવળી શરૂ કરો';

  @override
  String get originalNameLabel => 'મૂળ નામ';

  @override
  String localizedSpellingLabel(String language) {
    return '$language માં જોડણી';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language માં જોડણી સંપાદિત કરો';
  }

  @override
  String get localizedSpellingHelper =>
      'આપોઆપ લિપ્યંતરિત. જો તમારો પરિવાર અલગ જોડણી પસંદ કરે તો સુધારો.';

  @override
  String get resetToAuto => 'આપોઆપ પર રીસેટ કરો';

  @override
  String get spellingSaved => 'પ્રાદેશિક જોડણી સાચવી.';

  @override
  String get choosePdfFormat => 'વંશાવળી PDF ફોર્મેટ પસંદ કરો';

  @override
  String get pdfCardLayout => 'કાર્ડ લેઆઉટ';

  @override
  String get pdfCardLayoutDesc => 'પરિવારની વિગતો સાથે પેઢી કાર્ડ્સ';

  @override
  String get pdfLineByLine => 'લાઇન-બાય-લાઇન';

  @override
  String get pdfLineByLineDesc => 'પરંપરાગત કાળક્રમિક પેઢી યાદી';

  @override
  String get pdfLetterhead => 'લેટરહેડ';

  @override
  String get pdfLetterheadDesc => 'ઔપચારિક પરિવાર વારસા રેકોર્ડ હેડર';

  @override
  String get pdfTreeDiagram => 'વૃક્ષ આકૃતિ';

  @override
  String get pdfTreeDiagramDesc => 'દ્રશ્ય પૂર્વજ વંશાવળી આકૃતિ';

  @override
  String get previewPrintSavePdf => 'પૂર્વાવલોકન / પ્રિન્ટ / સાચવો';

  @override
  String get sharePdf => 'PDF શેર કરો';

  @override
  String get printSaveVanshavaliTitle => 'પ્રિન્ટ / સાચવો વંશાવળી';

  @override
  String get choosePrintFormat => 'પ્રિન્ટ ફોર્મેટ પસંદ કરો';

  @override
  String get choosePrintFormatSubtitle =>
      'તમારી વંશાવળી કેવી રીતે બનાવવી તે પસંદ કરો.';

  @override
  String get printOptionsTitle => 'પ્રિન્ટ વિકલ્પો';

  @override
  String get colorModeColor => 'રંગીન';

  @override
  String get colorModeBlackAndWhite => 'બ્લેક એન્ડ વ્હાઇટ';

  @override
  String get colorModeGrayscale => 'ગ્રેસ્કેલ';

  @override
  String get pdfCardPortraitTitle => 'કાર્ડ લેઆઉટ (પોર્ટ્રેટ)';

  @override
  String get previewButton => 'પૂર્વાવલોકન';

  @override
  String get generatePdfButton => 'PDF બનાવો';

  @override
  String get savePdfAction => 'PDF સાચવો';

  @override
  String get printAction => 'પ્રિન્ટ';

  @override
  String get shareAction => 'શેર કરો';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path પર સાચવવામાં આવી';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'પાનું $page / $total';
  }

  @override
  String get serialNoShort => 'ક્રમ';

  @override
  String get tableRelationCol => 'સંબંધ';

  @override
  String get occupationLabel => 'વ્યવસાય';

  @override
  String get uploadPhoto => 'ફોટો અપલોડ કરો';

  @override
  String get chooseFromGalleryOrCamera => 'ગેલેરી અથવા કેમેરામાંથી પસંદ કરો';

  @override
  String get camera => 'કેમેરા';

  @override
  String get gallery => 'ગેલેરી';

  @override
  String get changePhoto => 'ફોટો બદલો';

  @override
  String get removePhoto => 'ફોટો દૂર કરો';

  @override
  String get removePhotoTitle => 'ફોટો દૂર કરવો?';

  @override
  String get removePhotoBody =>
      'આનાથી અપલોડ કરેલો ફોટો દૂર થશે અને આદ્યાક્ષરો દેખાશે.';

  @override
  String get photoUpdated => 'ફોટો અપડેટ થયો.';

  @override
  String get photoRemoved => 'ફોટો દૂર થયો.';

  @override
  String get photoUploadFailed =>
      'ફોટો અપલોડ નિષ્ફળ ગયું. સભ્યની વિગતો સાચવાઈ ગઈ છે—તમે ફરી પ્રયાસ કરી શકો છો.';

  @override
  String get retryPhotoUpload => 'ફોટો અપલોડ ફરી પ્રયાસ કરો';

  @override
  String get cropPhoto => 'ફોટો ક્રોપ કરો';

  @override
  String get saveMember => 'સભ્ય સાચવો';

  @override
  String get personalDetails => 'વ્યક્તિગત વિગતો';

  @override
  String get relationshipDetails => 'સંબંધની વિગતો';

  @override
  String get photoPickFailed => 'પસંદ કરેલ છબી લોડ થઈ શકી નથી.';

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
