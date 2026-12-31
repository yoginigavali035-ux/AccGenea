// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'ରୁଟ୍ସ ଆଣ୍ଡ ବ୍ରାଞ୍ଚେସ୍';

  @override
  String get familyTree => 'ପରିବାର ବୃକ୍ଷ';

  @override
  String get vanshavali => 'ବଂଶାବଳୀ';

  @override
  String get treeTab => 'ବୃକ୍ଷ';

  @override
  String get listTab => 'ତାଲିକା';

  @override
  String get cancel => 'ବାତିଲ୍';

  @override
  String get close => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get save => 'ସଂରକ୍ଷଣ';

  @override
  String get saveChanges => 'ପରିବର୍ତ୍ତନ ସଂରକ୍ଷଣ';

  @override
  String get saveDetails => 'ବିବରଣୀ ସଂରକ୍ଷଣ';

  @override
  String get saving => 'ସଂରକ୍ଷଣ ହେଉଛି...';

  @override
  String get delete => 'ବିଲୋପ';

  @override
  String get edit => 'ସମ୍ପାଦନ';

  @override
  String get retry => 'ପୁନଃ ଚେଷ୍ଟା';

  @override
  String get tryAgain => 'ଆଉଥରେ ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get refresh => 'ରିଫ୍ରେସ୍';

  @override
  String get back => 'ପଛକୁ';

  @override
  String get search => 'ଖୋଜନ୍ତୁ';

  @override
  String get continueLabel => 'ଆଗକୁ ବଢ଼ନ୍ତୁ';

  @override
  String get unknown => 'ଅଜଣା';

  @override
  String get none => 'କିଛି ନାହିଁ';

  @override
  String get noneRecorded => 'କୌଣସି ତଥ୍ୟ ନାହିଁ।';

  @override
  String get notSelected => 'ମନୋନୀତ ନୁହେଁ';

  @override
  String get youBadge => 'ଆପଣ';

  @override
  String get unlinked => 'ଅସଂଯୁକ୍ତ';

  @override
  String get unlinkedMembers => 'ଅସଂଯୁକ୍ତ ସଦସ୍ୟ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ସଦସ୍ୟ',
      one: '1 ସଦସ୍ୟ',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ମଧ୍ୟରୁ $shown ସଦସ୍ୟ';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ସଦସ୍ୟ ଦେଖାନ୍ତୁ',
      one: '1 ସଦସ୍ୟ ଦେଖାନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'ପିଢ଼ି $n';
  }

  @override
  String genShort(int n) {
    return 'ପିଢ଼ି $n';
  }

  @override
  String allCount(int count) {
    return 'ସବୁ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'ପିଢ଼ି $n ($count)';
  }

  @override
  String get generationOldest => 'ପିଢ଼ି 1 — ସର୍ବପୁରାତନ ଜଣା ପୂର୍ବପୁରୁଷ';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ସନ୍ତାନ',
      one: '1 ସନ୍ତାନ',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names ଙ୍କ ସନ୍ତାନ';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents ଙ୍କ $count ସନ୍ତାନ',
      one: '$parents ଙ୍କ 1 ସନ୍ତାନ',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'ପିତାମାତା ଲିପିବଦ୍ଧ ନାହାନ୍ତି';

  @override
  String parentsLabel(String names) {
    return 'ପିତାମାତା: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'ଜୀବନସାଥୀ: $names';
  }

  @override
  String get marriedTo => 'ବିବାହିତ';

  @override
  String get accountAndOptions => 'ଖାତା ଏବଂ ବିକଳ୍ପ';

  @override
  String get myProfile => 'ମୋ ପ୍ରୋଫାଇଲ୍';

  @override
  String get editFamilyDetails => 'ପରିବାର ବିବରଣୀ ସମ୍ପାଦନ';

  @override
  String get language => 'ଭାଷା';

  @override
  String get signOut => 'ସାଇନ୍ ଆଉଟ୍';

  @override
  String get signOutConfirmTitle => 'ସାଇନ୍ ଆଉଟ୍ କରିବେ?';

  @override
  String get signOutConfirmBody =>
      'ଆପଣ ନିଶ୍ଚିତ ଭାବେ ଆପଣଙ୍କ ଖାତାରୁ ସାଇନ୍ ଆଉଟ୍ କରିବାକୁ ଚାହୁଁଛନ୍ତି କି?';

  @override
  String get chooseLanguage => 'ଭାଷା ବାଛନ୍ତୁ';

  @override
  String get selectPreferredLanguage => 'ଆପଣଙ୍କ ପସନ୍ଦର ଭାଷା ବାଛନ୍ତୁ।';

  @override
  String get searchLanguageHint => 'ଭାଷା ଖୋଜନ୍ତୁ';

  @override
  String get noMatchingLanguages => 'କୌଣସି ମେଳ ଖାଉଥିବା ଭାଷା ମିଳିଲା ନାହିଁ।';

  @override
  String get applyLanguage => 'ଭାଷା ପ୍ରୟୋଗ କରନ୍ତୁ';

  @override
  String languageApplied(String language) {
    return 'ଭାଷା $language କୁ ପରିବର୍ତ୍ତିତ ହେଲା।';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'ପୁନଃ ସ୍ୱାଗତ';

  @override
  String get createAccountTitle => 'ଖାତା ତିଆରି କରନ୍ତୁ';

  @override
  String get signInSubtitle =>
      'ଆପଣଙ୍କ ବ୍ୟକ୍ତିଗତ ପରିବାର ବୃକ୍ଷ ଦେଖିବାକୁ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ।';

  @override
  String get registerSubtitle =>
      'କିଛି ସେକେଣ୍ଡରେ ଆପଣଙ୍କ ପରିବାର ବୃକ୍ଷ ଆରମ୍ଭ କିମ୍ବା ଯୋଗ ଦିଅନ୍ତୁ।';

  @override
  String get emailLabel => 'ଇମେଲ୍';

  @override
  String get passwordLabel => 'ପାସୱାର୍ଡ';

  @override
  String get confirmPasswordLabel => 'ପାସୱାର୍ଡ ନିଶ୍ଚିତ କରନ୍ତୁ';

  @override
  String get showPassword => 'ପାସୱାର୍ଡ ଦେଖାନ୍ତୁ';

  @override
  String get hidePassword => 'ପାସୱାର୍ଡ ଲୁଚାନ୍ତୁ';

  @override
  String get showConfirmPassword => 'ନିଶ୍ଚିତ ପାସୱାର୍ଡ ଦେଖାନ୍ତୁ';

  @override
  String get hideConfirmPassword => 'ନିଶ୍ଚିତ ପାସୱାର୍ଡ ଲୁଚାନ୍ତୁ';

  @override
  String get signInButton => 'ସାଇନ୍ ଇନ୍';

  @override
  String get createAccountButton => 'ଖାତା ତିଆରି କରନ୍ତୁ';

  @override
  String get dontHaveAccount => 'ଖାତା ନାହିଁ କି? ';

  @override
  String get createOneAction => 'ନୂଆ ତିଆରି କରନ୍ତୁ';

  @override
  String get alreadyHaveAccount => 'ଆଗରୁ ଖାତା ଅଛି କି? ';

  @override
  String get invalidEmailError => 'ସଠିକ୍ ଇମେଲ୍ ଠିକଣା ଦିଅନ୍ତୁ।';

  @override
  String get passwordRequiredError => 'ପାସୱାର୍ଡ ଆବଶ୍ୟକ।';

  @override
  String get passwordLengthError => 'ପାସୱାର୍ଡ ଅତି କମରେ 6 ଅକ୍ଷର ହେବା ଉଚିତ।';

  @override
  String get passwordsMismatchError => 'ପାସୱାର୍ଡ ମେଳ ଖାଉନାହିଁ।';

  @override
  String get sessionExpired =>
      'ଆପଣଙ୍କ ସେସନ୍ ସମାପ୍ତ ହୋଇଛି। ପୁଣି ସାଇନ୍ ଇନ୍ କରନ୍ତୁ।';

  @override
  String get serverNotReady => 'ସର୍ଭର୍ ଏବେ ପ୍ରସ୍ତୁତ ନୁହେଁ।';

  @override
  String get familyTreeLogoLabel => 'ପରିବାର ବୃକ୍ଷ ଲୋଗୋ';

  @override
  String get familyIllustrationLabel => 'ପରିବାର ବୃକ୍ଷ ଚିତ୍ର';

  @override
  String get joinRequestsTooltip => 'ଯୋଗଦାନ ଅନୁରୋଧ';

  @override
  String get addRelative => 'ସମ୍ପର୍କୀୟ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get noFamilyMembersYet => 'ଏପର୍ଯ୍ୟନ୍ତ ପରିବାର ସଦସ୍ୟ ନାହାନ୍ତି';

  @override
  String get vanshavaliSubtitle => 'ପିଢ଼ି ଅନୁଯାୟୀ ପାରିବାରିକ ଇତିହାସ';

  @override
  String get familyDetailsTitle => 'ପରିବାର ବିବରଣୀ';

  @override
  String get familyField => 'ପରିବାର';

  @override
  String get familyVanshavali => 'ପାରିବାରିକ ବଂଶାବଳୀ';

  @override
  String get kulSurname => 'କୁଳ / ଉପନାମ';

  @override
  String get gotra => 'ଗୋତ୍ର';

  @override
  String get nativeVillage => 'ମୂଳ ଗ୍ରାମ';

  @override
  String get printSavePdf => 'ପ୍ରିଣ୍ଟ୍ / PDF ସଂରକ୍ଷଣ';

  @override
  String get preparingPdf => 'ପ୍ରସ୍ତୁତ ହେଉଛି…';

  @override
  String get editDetails => 'ବିବରଣୀ ସମ୍ପାଦନ';

  @override
  String get printFailed => 'ବଂଶାବଳୀ ପ୍ରିଣ୍ଟ୍ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get familyMembersTitle => 'ପରିବାର ସଦସ୍ୟ';

  @override
  String get familyMembersSubtitle => 'ଆପଣଙ୍କ ପରିବାରର ସମସ୍ତ ସଦସ୍ୟ';

  @override
  String get searchMembersHint => 'ନାମ, ସମ୍ପର୍କ କିମ୍ବା ସ୍ଥାନ ଦ୍ୱାରା ଖୋଜନ୍ତୁ';

  @override
  String get clearSearch => 'ଖୋଜା ସଫା କରନ୍ତୁ';

  @override
  String get filterMembers => 'ସଦସ୍ୟ ଫିଲ୍ଟର୍ କରନ୍ତୁ';

  @override
  String get showAll => 'ସବୁ ଦେଖାନ୍ତୁ';

  @override
  String get noMatchingMembers => 'କୌଣସି ମେଳ ଖାଉଥିବା ସଦସ୍ୟ ନାହାନ୍ତି।';

  @override
  String get allMembers => 'ସମସ୍ତ ସଦସ୍ୟ';

  @override
  String get generationHeading => 'ପିଢ଼ି';

  @override
  String get genderHeading => 'ଲିଙ୍ଗ';

  @override
  String get relationshipHeading => 'ସମ୍ପର୍କ';

  @override
  String get personNoLongerInTree => 'ଏହି ବ୍ୟକ୍ତି ଆଉ ଆପଣଙ୍କ ବୃକ୍ଷରେ ନାହାନ୍ତି।';

  @override
  String get deletePersonTitle => 'ବ୍ୟକ୍ତିଙ୍କୁ ବିଲୋପ କରିବେ?';

  @override
  String deletePersonBody(String name) {
    return '$name ଙ୍କୁ ବିଲୋପ କରି ସମସ୍ତ ସଂଯୋଗ ହଟାଇବେ କି?';
  }

  @override
  String personDeleted(String name) {
    return '$name ବିଲୋପ ହେଲା।';
  }

  @override
  String get editProfileDetails => 'ପ୍ରୋଫାଇଲ୍ ବିବରଣୀ ସମ୍ପାଦନ';

  @override
  String get quickAddRelative => 'ଶୀଘ୍ର ସମ୍ପର୍କୀୟ ଯୋଡ଼ନ୍ତୁ';

  @override
  String quickAddRelation(String relation) {
    return '$relation ଯୋଡ଼ନ୍ତୁ';
  }

  @override
  String get profileInformation => 'ପ୍ରୋଫାଇଲ୍ ସୂଚନା';

  @override
  String get parents => 'ପିତାମାତା';

  @override
  String get spouses => 'ଜୀବନସାଥୀ';

  @override
  String get children => 'ସନ୍ତାନ';

  @override
  String get siblings => 'ଭାଇଭଉଣୀ';

  @override
  String get readOnlyRecordNote =>
      'କେବଳ ଯିଏ ଏହି ତଥ୍ୟ ଯୋଡ଼ିଛନ୍ତି ବା ଦାବି କରିଛନ୍ତି ସେ ସମ୍ପାଦନ କରିପାରିବେ।';

  @override
  String get born => 'ଜନ୍ମ';

  @override
  String get dateOfBirth => 'ଜନ୍ମ ତାରିଖ';

  @override
  String get birthplace => 'ଜନ୍ମସ୍ଥାନ';

  @override
  String get marriageDate => 'ବିବାହ ତାରିଖ';

  @override
  String get married => 'ବିବାହିତ';

  @override
  String get deathDate => 'ମୃତ୍ୟୁ ତାରିଖ';

  @override
  String get died => 'ମୃତ୍ୟୁ';

  @override
  String get currentPlace => 'ବର୍ତ୍ତମାନ ସ୍ଥାନ';

  @override
  String get livesIn => 'ବାସସ୍ଥାନ';

  @override
  String get maidenName => 'ପିତୃଗୃହ ନାମ';

  @override
  String get parentsVillage => 'ପିତାମାତାଙ୍କ ଗ୍ରାମ';

  @override
  String get spouseCountLabel => 'ଜୀବନସାଥୀ';

  @override
  String get notes => 'ଟିପ୍ପଣୀ';

  @override
  String get son => 'ପୁଅ';

  @override
  String get daughter => 'ଝିଅ';

  @override
  String get child => 'ସନ୍ତାନ';

  @override
  String get brother => 'ଭାଇ';

  @override
  String get sister => 'ଭଉଣୀ';

  @override
  String get sibling => 'ଭାଇ/ଭଉଣୀ';

  @override
  String get spouse => 'ଜୀବନସାଥୀ';

  @override
  String get father => 'ପିତା';

  @override
  String get mother => 'ମାତା';

  @override
  String get relativeDefault => 'ସମ୍ପର୍କୀୟ';

  @override
  String get genderUnspecified => 'ଉଲ୍ଲେଖ ନାହିଁ';

  @override
  String get genderFemale => 'ମହିଳା';

  @override
  String get genderMale => 'ପୁରୁଷ';

  @override
  String get genderOther => 'ଅନ୍ୟ';

  @override
  String get parentBiological => 'ଜୈବିକ';

  @override
  String get parentAdoptive => 'ପୋଷ୍ୟ';

  @override
  String get parentStep => 'ସାବତ';

  @override
  String get addRelativeSubtitle => 'ଆପଣଙ୍କ ପରିବାର ବୃକ୍ଷରେ ସଦସ୍ୟ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get relativeOf => 'କାହାର ସମ୍ପର୍କୀୟ';

  @override
  String get choosePersonError => 'ଜଣେ ବ୍ୟକ୍ତି ବାଛନ୍ତୁ।';

  @override
  String get selectRelationship => 'ସମ୍ପର୍କ ବାଛନ୍ତୁ';

  @override
  String missingParentWarning(String name) {
    return '$name ଙ୍କ ପିତାମାତା ଲିପିବଦ୍ଧ ନାହାନ୍ତି। ଭାଇଭଉଣୀ ଯୋଡ଼ିବା ପୂର୍ବରୁ ପିତା ବା ମାତା ଯୋଡ଼ନ୍ତୁ।';
  }

  @override
  String get thisPerson => 'ଏହି ବ୍ୟକ୍ତି';

  @override
  String get parentLinkType => 'ପିତାମାତା ସଂଯୋଗ ପ୍ରକାର';

  @override
  String get profileDetails => 'ପ୍ରୋଫାଇଲ୍ ବିବରଣୀ';

  @override
  String get linkExistingMember => 'ବୃକ୍ଷରେ ଥିବା ସଦସ୍ୟଙ୍କୁ ସଂଯୁକ୍ତ କରନ୍ତୁ';

  @override
  String get personLabel => 'ବ୍ୟକ୍ତି';

  @override
  String get additionalVanshavaliDetails => 'ଅତିରିକ୍ତ ବଂଶାବଳୀ ବିବରଣୀ';

  @override
  String get relativeSaved => 'ସମ୍ପର୍କୀୟ ସଂରକ୍ଷିତ ହେଲା।';

  @override
  String get possibleDuplicate => 'ସମ୍ଭାବ୍ୟ ନକଲ';

  @override
  String get duplicateExistsMsg =>
      'ଆପଣଙ୍କ ବୃକ୍ଷରେ ଏହି ନାମର ବ୍ୟକ୍ତି ଆଗରୁ ଅଛନ୍ତି।';

  @override
  String get useAction => 'ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get createNewAnyway => 'ତଥାପି ନୂଆ ତିଆରି କରନ୍ତୁ';

  @override
  String get fullNameRequired => 'ପୂର୍ଣ୍ଣ ନାମ *';

  @override
  String get nameRequiredError => 'ନାମ ଆବଶ୍ୟକ।';

  @override
  String clearField(String label) {
    return '$label ସଫା କରନ୍ତୁ';
  }

  @override
  String editPersonTitle(String name) {
    return '$name ସମ୍ପାଦନ';
  }

  @override
  String get changesSaved => 'ପରିବର୍ତ୍ତନ ସଂରକ୍ଷିତ ହେଲା।';

  @override
  String get familyDetailsSaved => 'ପରିବାର ବିବରଣୀ ସଂରକ୍ଷିତ ହେଲା।';

  @override
  String get vanshavaliTitleField => 'ବଂଶାବଳୀ ଶୀର୍ଷକ';

  @override
  String get district => 'ଜିଲ୍ଲା';

  @override
  String get taluka => 'ତାଲୁକା/ତହସିଲ';

  @override
  String get nativeVillageHelper =>
      'ତାଲିକାରୁ ବାଛନ୍ତୁ କିମ୍ବା ଅନ୍ୟ ଗ୍ରାମ ଲେଖନ୍ତୁ';

  @override
  String get joinRequestsTitle => 'ଯୋଗଦାନ ଅନୁରୋଧ';

  @override
  String get noPendingRequests => 'କୌଣସି ବକେୟା ଅନୁରୋଧ ନାହିଁ।';

  @override
  String wantsToJoinTree(String name) {
    return '$name ଭାବେ ଆପଣଙ୍କ ବୃକ୍ଷରେ ଯୋଗ ଦେବାକୁ ଚାହାନ୍ତି';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name ଙ୍କ ତଥ୍ୟ ଦାବି କରିବାକୁ ଚାହାନ୍ତି';
  }

  @override
  String sentOnDate(String date) {
    return '$date ରେ ପଠାଯାଇଛି';
  }

  @override
  String get reject => 'ପ୍ରତ୍ୟାଖ୍ୟାନ';

  @override
  String get approve => 'ଅନୁମୋଦନ';

  @override
  String get requestRejected => 'ଅନୁରୋଧ ପ୍ରତ୍ୟାଖ୍ୟାନ ହେଲା।';

  @override
  String get requestApproved => 'ଅନୁରୋଧ ଅନୁମୋଦିତ ହେଲା।';

  @override
  String get waitingForApproval => 'ଅନୁମୋଦନ ଅପେକ୍ଷାରେ';

  @override
  String get vanshavaliSetup => 'ବଂଶାବଳୀ ସେଟଅପ୍';

  @override
  String get pendingApprovalMessage =>
      'ଆପଣଙ୍କ ଅନୁରୋଧ ପଠାଯାଇଛି। ଅନୁମୋଦନ ନମିଳିବା ପର୍ଯ୍ୟନ୍ତ ସଦସ୍ୟଙ୍କ ନାମ ବା ତଥ୍ୟ ଦେଖାଯିବ ନାହିଁ।';

  @override
  String get checkApprovalStatus => 'ଅନୁମୋଦନ ସ୍ଥିତି ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get aboutYou => 'ଆପଣଙ୍କ ବିଷୟରେ';

  @override
  String get identifyFamilyChain => 'ଆପଣଙ୍କ ପାରିବାରିକ ଶୃଙ୍ଖଳା ଚିହ୍ନଟ କରନ୍ତୁ';

  @override
  String get identifyFamilyChainHint =>
      'ପିତାଙ୍କ ନାମ ବା ଜନ୍ମ ତାରିଖ ଦ୍ୱାରା ଆପଣଙ୍କୁ ଆଗରୁ ଯୋଡ଼ା ଯାଇଥିଲେ ଖୋଜିହେବ।';

  @override
  String get fathersName => 'ପିତାଙ୍କ ନାମ';

  @override
  String get familyOrigin => 'ପାରିବାରିକ ମୂଳ';

  @override
  String get isThisYou => 'ଏହା ଆପଣ କି?';

  @override
  String get matchingRecordsFound =>
      'ବିଦ୍ୟମାନ ବଂଶାବଳୀରେ ମେଳ ଖାଉଥିବା ତଥ୍ୟ ମିଳିଲା। ନିଶ୍ଚିତ କରନ୍ତୁ।';

  @override
  String fatherValue(String name) {
    return 'ପିତା: $name';
  }

  @override
  String kulValue(String kul) {
    return 'କୁଳ: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ଗୋତ୍ର: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ଗ୍ରାମ: $village';
  }

  @override
  String get yesThisIsMe => 'ହଁ, ଏହା ମୁଁ';

  @override
  String get searchByVillage => 'ଗ୍ରାମ ଦ୍ୱାରା ଖୋଜନ୍ତୁ';

  @override
  String get searchVanshavaliByVillage => 'ଗ୍ରାମ ଅନୁଯାୟୀ ବଂଶାବଳୀ ଖୋଜନ୍ତୁ';

  @override
  String get matchingFamilies => 'ମେଳ ଖାଉଥିବା ପରିବାର';

  @override
  String get noMatchingVanshavali =>
      'ଏହି ଗ୍ରାମ କିମ୍ବା ନିକଟରେ କୌଣସି ବଂଶାବଳୀ ମିଳିଲା ନାହିଁ।';

  @override
  String get nearbyFamilies => 'ସଠିକ୍ ମେଳ ନାହିଁ। ନିକଟବର୍ତ୍ତୀ ଗ୍ରାମର ପରିବାର:';

  @override
  String familyNamedKul(String kul) {
    return '$kul ପରିବାର';
  }

  @override
  String generationsCount(int count) {
    return 'ପିଢ଼ି: $count';
  }

  @override
  String get requestToJoin => 'ଯୋଗ ଦେବାକୁ ଅନୁରୋଧ';

  @override
  String get startNewVanshavali => 'ନୂଆ ବଂଶାବଳୀ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get originalNameLabel => 'ମୂଳ ନାମ';

  @override
  String localizedSpellingLabel(String language) {
    return '$language ରେ ବନାନ';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language ବନାନ ସମ୍ପାଦନା କରନ୍ତୁ';
  }

  @override
  String get localizedSpellingHelper =>
      'ସ୍ୱୟଂଚାଳିତ ଲିପ୍ୟନ୍ତରଣ। ପରିବାରର ପସନ୍ଦ ଅନୁଯାୟୀ ବଦଳାନ୍ତୁ।';

  @override
  String get resetToAuto => 'ଅଟୋକୁ ରିସେଟ୍ କରନ୍ତୁ';

  @override
  String get spellingSaved => 'ଆଞ୍ଚଳିକ ବନାନ ସଂରକ୍ଷିତ ହୋଇଛି।';

  @override
  String get choosePdfFormat => 'ବଂଶାବଳୀ PDF ଫର୍ମାଟ୍ ବାଛନ୍ତୁ';

  @override
  String get pdfCardLayout => 'କାର୍ଡ ଲେଆଉଟ୍';

  @override
  String get pdfCardLayoutDesc => 'ପରିବାର ବିବରଣୀ ସହ ପିଢ଼ି କାର୍ଡ';

  @override
  String get pdfLineByLine => 'ଲାଇନ୍-ବାଇ-ଲାଇନ୍';

  @override
  String get pdfLineByLineDesc => 'ପାରମ୍ପରିକ ପିଢ଼ି ତାଲିକା';

  @override
  String get pdfLetterhead => 'ଲେଟରହେଡ୍';

  @override
  String get pdfLetterheadDesc => 'ଆନୁଷ୍ଠାନିକ ପରିବାର ଐତିହ୍ୟ ଶୀର୍ଷକ';

  @override
  String get pdfTreeDiagram => 'ବୃକ୍ଷ ଚିତ୍ର';

  @override
  String get pdfTreeDiagramDesc => 'ଦୃଶ୍ୟମାନ ପୂର୍ବପୁରୁଷ ବଂଶାବଳୀ';

  @override
  String get previewPrintSavePdf => 'ପୂର୍ବାବଲୋକନ / ପ୍ରିଣ୍ଟ୍ / ସେଭ୍';

  @override
  String get sharePdf => 'PDF ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get printSaveVanshavaliTitle => 'ପ୍ରିଣ୍ଟ୍ / ସେଭ୍ ବଂଶାବଳୀ';

  @override
  String get choosePrintFormat => 'ପ୍ରିଣ୍ଟ୍ ଫର୍ମାଟ୍ ବାଛନ୍ତୁ';

  @override
  String get choosePrintFormatSubtitle =>
      'ଆପଣଙ୍କ ବଂଶାବଳୀ କିପରି ପ୍ରସ୍ତୁତ କରିବେ ବାଛନ୍ତୁ।';

  @override
  String get printOptionsTitle => 'ପ୍ରିଣ୍ଟ୍ ବିକଳ୍ପ';

  @override
  String get colorModeColor => 'ରଙ୍ଗୀନ';

  @override
  String get colorModeBlackAndWhite => 'କଳା ଓ ଧଳା';

  @override
  String get colorModeGrayscale => 'ଗ୍ରେସ୍କେଲ୍';

  @override
  String get pdfCardPortraitTitle => 'କାର୍ଡ ଲେଆଉଟ୍ (ପୋର୍ଟ୍ରେଟ୍)';

  @override
  String get previewButton => 'ପୂର୍ବାବଲୋକନ';

  @override
  String get generatePdfButton => 'PDF ତିଆରି କରନ୍ତୁ';

  @override
  String get savePdfAction => 'PDF ସେଭ୍';

  @override
  String get printAction => 'ପ୍ରିଣ୍ଟ୍';

  @override
  String get shareAction => 'ସେୟାର୍';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path ରେ ସେଭ୍ ହୋଇଛି';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'ପୃଷ୍ଠା $page / $total';
  }

  @override
  String get serialNoShort => 'କ୍ରମ';

  @override
  String get tableRelationCol => 'ସମ୍ପର୍କ';

  @override
  String get occupationLabel => 'ବୃତ୍ତି';

  @override
  String get uploadPhoto => 'ଫଟୋ ଅପଲୋଡ୍ କରନ୍ତୁ';

  @override
  String get chooseFromGalleryOrCamera => 'ଗ୍ୟାଲେରୀ କିମ୍ବା କ୍ୟାମେରାରୁ ବାଛନ୍ତୁ';

  @override
  String get camera => 'କ୍ୟାମେରା';

  @override
  String get gallery => 'ଗ୍ୟାଲେରୀ';

  @override
  String get changePhoto => 'ଫଟୋ ବଦଳାନ୍ତୁ';

  @override
  String get removePhoto => 'ଫଟୋ ହଟାନ୍ତୁ';

  @override
  String get removePhotoTitle => 'ଫଟୋ ହଟାଇବେ?';

  @override
  String get removePhotoBody => 'ଏହା ଅପଲୋଡ୍ ହୋଇଥିବା ଫଟୋ ହଟାଇ ଆଦ୍ୟାକ୍ଷର ଦେଖାଇବ।';

  @override
  String get photoUpdated => 'ଫଟୋ ଅପଡେଟ୍ ହେଲା।';

  @override
  String get photoRemoved => 'ଫଟୋ ହଟାଗଲା।';

  @override
  String get photoUploadFailed =>
      'ଫଟୋ ଅପଲୋଡ୍ ବିଫଳ ହେଲା। ସଦସ୍ୟଙ୍କ ବିବରଣୀ ସଂରକ୍ଷିତ ଅଛି—ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get retryPhotoUpload => 'ପୁଣି ଅପଲୋଡ୍ କରନ୍ତୁ';

  @override
  String get cropPhoto => 'ଫଟୋ କ୍ରପ୍ କରନ୍ତୁ';

  @override
  String get saveMember => 'ସଦସ୍ୟ ସଂରକ୍ଷଣ କରନ୍ତୁ';

  @override
  String get personalDetails => 'ବ୍ୟକ୍ତିଗତ ବିବରଣୀ';

  @override
  String get relationshipDetails => 'ସମ୍ପର୍କ ବିବରଣୀ';

  @override
  String get photoPickFailed => 'ବଛାଯାଇଥିବା ଛବି ଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ।';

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
