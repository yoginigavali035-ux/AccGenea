// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'റൂട്ട്സ് & ബ്രാഞ്ചസ്';

  @override
  String get familyTree => 'കുടുംബ വൃക്ഷം';

  @override
  String get vanshavali => 'വംശാവലി';

  @override
  String get treeTab => 'വൃക്ഷം';

  @override
  String get listTab => 'പട്ടിക';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String get saveChanges => 'മാറ്റങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get saveDetails => 'വിവരങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get saving => 'സേവ് ചെയ്യുന്നു...';

  @override
  String get delete => 'നീക്കം ചെയ്യുക';

  @override
  String get edit => 'തിരുത്തുക';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get tryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get refresh => 'പുതുക്കുക';

  @override
  String get back => 'പിന്നിലേക്ക്';

  @override
  String get search => 'തിരയുക';

  @override
  String get continueLabel => 'തുടരുക';

  @override
  String get unknown => 'അറിയില്ല';

  @override
  String get none => 'ഒന്നുമില്ല';

  @override
  String get noneRecorded => 'വിവരങ്ങളൊന്നും രേഖപ്പെടുത്തിയിട്ടില്ല.';

  @override
  String get notSelected => 'തിരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get youBadge => 'നിങ്ങൾ';

  @override
  String get unlinked => 'ബന്ധിപ്പിക്കാത്തത്';

  @override
  String get unlinkedMembers => 'ബന്ധിപ്പിക്കാത്ത അംഗങ്ങൾ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അംഗങ്ങൾ',
      one: '1 അംഗം',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total ൽ $shown അംഗങ്ങൾ';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അംഗങ്ങളെ കാണിക്കുക',
      one: '1 അംഗത്തെ കാണിക്കുക',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'തലമുറ $n';
  }

  @override
  String genShort(int n) {
    return 'തലമുറ $n';
  }

  @override
  String allCount(int count) {
    return 'എല്ലാം ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'തലമുറ $n ($count)';
  }

  @override
  String get generationOldest => 'തലമുറ 1 — അറിയപ്പെടുന്ന പൂർവ്വികർ';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count കുട്ടികൾ',
      one: '1 കുട്ടി',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names എന്നിവരുടെ മക്കൾ';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents എന്നിവരുടെ $count കുട്ടികൾ',
      one: '$parents എന്നിവരുടെ 1 കുട്ടി',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'മാതാപിതാക്കളെ രേഖപ്പെടുത്തിയിട്ടില്ല';

  @override
  String parentsLabel(String names) {
    return 'മാതാപിതാക്കൾ: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'പങ്കാളി: $names';
  }

  @override
  String get marriedTo => 'വിവാഹിതർ';

  @override
  String get accountAndOptions => 'അക്കൗണ്ടും ഓപ്ഷനുകളും';

  @override
  String get myProfile => 'എന്റെ പ്രൊഫൈൽ';

  @override
  String get editFamilyDetails => 'കുടുംബ വിവരങ്ങൾ തിരുത്തുക';

  @override
  String get language => 'ഭാഷ';

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get signOutConfirmTitle => 'സൈൻ ഔട്ട് ചെയ്യണോ?';

  @override
  String get signOutConfirmBody =>
      'നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് സൈൻ ഔട്ട് ചെയ്യണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get chooseLanguage => 'ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get selectPreferredLanguage =>
      'നിങ്ങൾക്ക് ഇഷ്ടമുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക.';

  @override
  String get searchLanguageHint => 'ഭാഷ തിരയുക';

  @override
  String get noMatchingLanguages => 'പൊരുത്തമുള്ള ഭാഷകൾ കണ്ടെത്തിയില്ല.';

  @override
  String get applyLanguage => 'ഭാഷ പ്രയോഗിക്കുക';

  @override
  String languageApplied(String language) {
    return 'ഭാഷ $language ആയി മാറ്റി.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'തിരികെ സ്വാഗതം';

  @override
  String get createAccountTitle => 'അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get signInSubtitle =>
      'നിങ്ങളുടെ സ്വകാര്യ കുടുംബ വൃക്ഷം കാണാൻ സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get registerSubtitle =>
      'നിമിഷങ്ങൾക്കുള്ളിൽ നിങ്ങളുടെ കുടുംബ വൃക്ഷം തുടങ്ങുകയോ ചേരുകയോ ചെയ്യുക.';

  @override
  String get emailLabel => 'ഇമെയിൽ';

  @override
  String get passwordLabel => 'പാസ്‌വേഡ്';

  @override
  String get confirmPasswordLabel => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get showPassword => 'പാസ്‌വേഡ് കാണിക്കുക';

  @override
  String get hidePassword => 'പാസ്‌വേഡ് മറയ്ക്കുക';

  @override
  String get showConfirmPassword => 'സ്ഥിരീകരണ പാസ്‌വേഡ് കാണിക്കുക';

  @override
  String get hideConfirmPassword => 'സ്ഥിരീകരണ പാസ്‌വേഡ് മറയ്ക്കുക';

  @override
  String get signInButton => 'സൈൻ ഇൻ';

  @override
  String get createAccountButton => 'അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get dontHaveAccount => 'അക്കൗണ്ട് ഇല്ലേ? ';

  @override
  String get createOneAction => 'പുതിയത് സൃഷ്ടിക്കുക';

  @override
  String get alreadyHaveAccount => 'ഇതിനകം അക്കൗണ്ട് ഉണ്ടോ? ';

  @override
  String get invalidEmailError => 'സാധുവായ ഇമെയിൽ വിലാസം നൽകുക.';

  @override
  String get passwordRequiredError => 'പാസ്‌വേഡ് ആവശ്യമാണ്.';

  @override
  String get passwordLengthError =>
      'പാസ്‌വേഡിൽ കുറഞ്ഞത് 6 അക്ഷരങ്ങളെങ്കിലും വേണം.';

  @override
  String get passwordsMismatchError => 'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല.';

  @override
  String get sessionExpired =>
      'നിങ്ങളുടെ സെഷൻ അവസാനിച്ചു. ദയവായി വീണ്ടും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get serverNotReady => 'സെർവർ ഇതുവരെ തയ്യാറായിട്ടില്ല.';

  @override
  String get familyTreeLogoLabel => 'കുടുംബ വൃക്ഷ ലോഗോ';

  @override
  String get familyIllustrationLabel => 'കുടുംബ വൃക്ഷ ചിത്രം';

  @override
  String get joinRequestsTooltip => 'ചേരാനുള്ള അഭ്യർത്ഥനകൾ';

  @override
  String get addRelative => 'ബന്ധുവിനെ ചേർക്കുക';

  @override
  String get noFamilyMembersYet => 'ഇതുവരെ കുടുംബാംഗങ്ങളില്ല';

  @override
  String get vanshavaliSubtitle => 'തലമുറ തിരിച്ചുള്ള കുടുംബ ചരിത്രം';

  @override
  String get familyDetailsTitle => 'കുടുംബ വിവരങ്ങൾ';

  @override
  String get familyField => 'കുടുംബം';

  @override
  String get familyVanshavali => 'കുടുംബ വംശാവലി';

  @override
  String get kulSurname => 'കുലം / കുടുംബപ്പേര്';

  @override
  String get gotra => 'ഗോത്രം';

  @override
  String get nativeVillage => 'സ്വന്തം ഗ്രാമം';

  @override
  String get printSavePdf => 'പ്രിന്റ് / PDF സേവ്';

  @override
  String get preparingPdf => 'തയ്യാറാക്കുന്നു…';

  @override
  String get editDetails => 'വിവരങ്ങൾ തിരുത്തുക';

  @override
  String get printFailed => 'വംശാവലി പ്രിന്റ് ചെയ്യാൻ കഴിഞ്ഞില്ല.';

  @override
  String get familyMembersTitle => 'കുടുംബാംഗങ്ങൾ';

  @override
  String get familyMembersSubtitle => 'നിങ്ങളുടെ കുടുംബത്തിലെ എല്ലാ അംഗങ്ങളും';

  @override
  String get searchMembersHint => 'പേര്, ബന്ധം അല്ലെങ്കിൽ സ്ഥലം തിരയുക';

  @override
  String get clearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String get filterMembers => 'അംഗങ്ങളെ ഫിൽട്ടർ ചെയ്യുക';

  @override
  String get showAll => 'എല്ലാം കാണിക്കുക';

  @override
  String get noMatchingMembers => 'പൊരുത്തമുള്ള അംഗങ്ങളില്ല.';

  @override
  String get allMembers => 'എല്ലാ അംഗങ്ങളും';

  @override
  String get generationHeading => 'തലമുറ';

  @override
  String get genderHeading => 'ലിംഗം';

  @override
  String get relationshipHeading => 'ബന്ധം';

  @override
  String get personNoLongerInTree =>
      'ഈ വ്യക്തി ഇപ്പോൾ നിങ്ങളുടെ വൃക്ഷത്തിൽ ഇല്ല.';

  @override
  String get deletePersonTitle => 'വ്യക്തിയെ നീക്കം ചെയ്യണോ?';

  @override
  String deletePersonBody(String name) {
    return '$name എന്നയാളെയും എല്ലാ ബന്ധങ്ങളും നീക്കം ചെയ്യണോ?';
  }

  @override
  String personDeleted(String name) {
    return '$name നീക്കം ചെയ്തു.';
  }

  @override
  String get editProfileDetails => 'പ്രൊഫൈൽ വിവരങ്ങൾ തിരുത്തുക';

  @override
  String get quickAddRelative => 'വേഗത്തിൽ ബന്ധുവിനെ ചേർക്കുക';

  @override
  String quickAddRelation(String relation) {
    return '$relation ചേർക്കുക';
  }

  @override
  String get profileInformation => 'പ്രൊഫൈൽ വിവരം';

  @override
  String get parents => 'മാതാപിതാക്കൾ';

  @override
  String get spouses => 'പങ്കാളികൾ';

  @override
  String get children => 'മക്കൾ';

  @override
  String get siblings => 'സഹോദരങ്ങൾ';

  @override
  String get readOnlyRecordNote =>
      'ഈ രേഖ ചേർത്ത അല്ലെങ്കിൽ അവകാശപ്പെട്ട അംഗത്തിന് മാത്രമേ ഇത് തിരുത്താൻ കഴിയൂ.';

  @override
  String get born => 'ജനനം';

  @override
  String get dateOfBirth => 'ജനനത്തീയതി';

  @override
  String get birthplace => 'ജന്മസ്ഥലം';

  @override
  String get marriageDate => 'വിവാഹത്തീയതി';

  @override
  String get married => 'വിവാഹം';

  @override
  String get deathDate => 'മരണത്തീയതി';

  @override
  String get died => 'മരണം';

  @override
  String get currentPlace => 'നിലവിലെ സ്ഥലം';

  @override
  String get livesIn => 'താമസം';

  @override
  String get maidenName => 'പൂർവ്വനാമം';

  @override
  String get parentsVillage => 'മാതാപിതാക്കളുടെ ഗ്രാമം';

  @override
  String get spouseCountLabel => 'പങ്കാളി';

  @override
  String get notes => 'കുറിപ്പുകൾ';

  @override
  String get son => 'മകൻ';

  @override
  String get daughter => 'മകൾ';

  @override
  String get child => 'കുട്ടി';

  @override
  String get brother => 'സഹോദരൻ';

  @override
  String get sister => 'സഹോദരി';

  @override
  String get sibling => 'സഹോദരൻ/സഹോദരി';

  @override
  String get spouse => 'പങ്കാളി';

  @override
  String get father => 'പിതാവ്';

  @override
  String get mother => 'മാതാവ്';

  @override
  String get relativeDefault => 'ബന്ധു';

  @override
  String get genderUnspecified => 'വ്യക്തമാക്കിയിട്ടില്ല';

  @override
  String get genderFemale => 'സ്ത്രീ';

  @override
  String get genderMale => 'പുരുഷൻ';

  @override
  String get genderOther => 'മറ്റുള്ളവ';

  @override
  String get parentBiological => 'ജൈവിക';

  @override
  String get parentAdoptive => 'ദത്തെടുത്ത';

  @override
  String get parentStep => 'രണ്ടാനച്ഛൻ/അമ്മ';

  @override
  String get addRelativeSubtitle =>
      'നിങ്ങളുടെ കുടുംബ വൃക്ഷത്തിലേക്ക് അംഗത്തെ ചേർക്കുക';

  @override
  String get relativeOf => 'ആരുടെ ബന്ധു';

  @override
  String get choosePersonError => 'ഒരു വ്യക്തിയെ തിരഞ്ഞെടുക്കുക.';

  @override
  String get selectRelationship => 'ബന്ധം തിരഞ്ഞെടുക്കുക';

  @override
  String missingParentWarning(String name) {
    return '$name എന്നയാൾക്ക് മാതാപിതാക്കളെ ചേർത്തിട്ടില്ല. സഹോദരങ്ങളെ ചേർക്കുന്നതിനു മുമ്പ് പിതാവിനെയോ മാതാവിനെയോ ചേർക്കുക.';
  }

  @override
  String get thisPerson => 'ഈ വ്യക്തി';

  @override
  String get parentLinkType => 'മാതാപിതാക്കളുടെ ബന്ധ തരം';

  @override
  String get profileDetails => 'പ്രൊഫൈൽ വിവരങ്ങൾ';

  @override
  String get linkExistingMember => 'വൃക്ഷത്തിൽ നിലവിലുള്ള ഒരാളെ ബന്ധിപ്പിക്കുക';

  @override
  String get personLabel => 'വ്യക്തി';

  @override
  String get additionalVanshavaliDetails => 'അധിക വംശാവലി വിവരങ്ങൾ';

  @override
  String get relativeSaved => 'ബന്ധുവിനെ സേവ് ചെയ്തു.';

  @override
  String get possibleDuplicate => 'ആവർത്തന സാധ്യത';

  @override
  String get duplicateExistsMsg =>
      'നിങ്ങളുടെ വൃക്ഷത്തിൽ ഈ പേരിൽ ഒരാൾ ഇതിനകം ഉണ്ട്.';

  @override
  String get useAction => 'ഉപയോഗിക്കുക';

  @override
  String get createNewAnyway => 'എന്തായാലും പുതിയത് സൃഷ്ടിക്കുക';

  @override
  String get fullNameRequired => 'മുഴുവൻ പേര് *';

  @override
  String get nameRequiredError => 'പേര് ആവശ്യമാണ്.';

  @override
  String clearField(String label) {
    return '$label മായ്ക്കുക';
  }

  @override
  String editPersonTitle(String name) {
    return '$name തിരുത്തുക';
  }

  @override
  String get changesSaved => 'മാറ്റങ്ങൾ സേവ് ചെയ്തു.';

  @override
  String get familyDetailsSaved => 'കുടുംബ വിവരങ്ങൾ സേവ് ചെയ്തു.';

  @override
  String get vanshavaliTitleField => 'വംശാവലി ശീർഷകം';

  @override
  String get district => 'ജില്ല';

  @override
  String get taluka => 'താലൂക്ക്';

  @override
  String get nativeVillageHelper =>
      'പട്ടികയിൽ നിന്ന് തിരഞ്ഞെടുക്കുക അല്ലെങ്കിൽ ഗ്രാമം ടൈപ്പ് ചെയ്യുക';

  @override
  String get joinRequestsTitle => 'ചേരാനുള്ള അഭ്യർത്ഥനകൾ';

  @override
  String get noPendingRequests => 'അഭ്യർത്ഥനകളൊന്നും ബാക്കിയില്ല.';

  @override
  String wantsToJoinTree(String name) {
    return '$name ആയി നിങ്ങളുടെ വൃക്ഷത്തിൽ ചേരാൻ ആഗ്രഹിക്കുന്നു';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name എന്നയാളുടെ രേഖ അവകാശപ്പെടാൻ ആഗ്രഹിക്കുന്നു';
  }

  @override
  String sentOnDate(String date) {
    return '$date ന് അയച്ചു';
  }

  @override
  String get reject => 'നിരസിക്കുക';

  @override
  String get approve => 'അംഗീകരിക്കുക';

  @override
  String get requestRejected => 'അഭ്യർത്ഥന നിരസിച്ചു.';

  @override
  String get requestApproved => 'അഭ്യർത്ഥന അംഗീകരിച്ചു.';

  @override
  String get waitingForApproval => 'അംഗീകാരത്തിനായി കാത്തിരിക്കുന്നു';

  @override
  String get vanshavaliSetup => 'വംശാവലി ക്രമീകരണം';

  @override
  String get pendingApprovalMessage =>
      'നിങ്ങളുടെ അഭ്യർത്ഥന അയച്ചിട്ടുണ്ട്. അംഗീകാരം ലഭിക്കുന്നതുവരെ അംഗങ്ങളുടെ പേരുകളോ വിവരങ്ങളോ കാണില്ല.';

  @override
  String get checkApprovalStatus => 'അംഗീകാര നില പരിശോധിക്കുക';

  @override
  String get aboutYou => 'നിങ്ങളെക്കുറിച്ച്';

  @override
  String get identifyFamilyChain => 'നിങ്ങളുടെ കുടുംബ ശൃംഖല കണ്ടെത്തുക';

  @override
  String get identifyFamilyChainHint =>
      'പിതാവിന്റെ പേരോ ജനനത്തീയതിയോ നൽകിയാൽ നിങ്ങളെ ഇതിനകം ചേർത്തിട്ടുണ്ടെങ്കിൽ കണ്ടെത്താനാകും.';

  @override
  String get fathersName => 'പിതാവിന്റെ പേര്';

  @override
  String get familyOrigin => 'കുടുംബ വേര്';

  @override
  String get isThisYou => 'ഇത് നിങ്ങളാണോ?';

  @override
  String get matchingRecordsFound =>
      'സമാനമായ രേഖകൾ കണ്ടെത്തി. അഭ്യർത്ഥന അയയ്ക്കാൻ സ്ഥിരീകരിക്കുക.';

  @override
  String fatherValue(String name) {
    return 'പിതാവ്: $name';
  }

  @override
  String kulValue(String kul) {
    return 'കുലം: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'ഗോത്രം: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'ഗ്രാമം: $village';
  }

  @override
  String get yesThisIsMe => 'അതെ, ഇത് ഞാനാണ്';

  @override
  String get searchByVillage => 'ഗ്രാമം വഴി തിരയുക';

  @override
  String get searchVanshavaliByVillage => 'ഗ്രാമം പ്രകാരം വംശാവലി തിരയുക';

  @override
  String get matchingFamilies => 'പൊരുത്തമുള്ള കുടുംബങ്ങൾ';

  @override
  String get noMatchingVanshavali =>
      'ഈ ഗ്രാമത്തിലോ അടുത്തോ വംശാവലി കണ്ടെത്തിയില്ല.';

  @override
  String get nearbyFamilies =>
      'കൃത്യമായ പൊരുത്തമില്ല. സമീപ ഗ്രാമങ്ങളിലെ കുടുംബങ്ങൾ:';

  @override
  String familyNamedKul(String kul) {
    return '$kul കുടുംബം';
  }

  @override
  String generationsCount(int count) {
    return 'തലമുറകൾ: $count';
  }

  @override
  String get requestToJoin => 'ചേരാൻ അഭ്യർത്ഥിക്കുക';

  @override
  String get startNewVanshavali => 'പുതിയ വംശാവലി തുടങ്ങുക';

  @override
  String get originalNameLabel => 'യഥാർത്ഥ പേര്';

  @override
  String localizedSpellingLabel(String language) {
    return '$language അക്ഷരവിന്യാസം';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language അക്ഷരവിന്യാസം തിരുത്തുക';
  }

  @override
  String get localizedSpellingHelper =>
      'സ്വയമേവ ലിപ്യന്തരണം ചെയ്തത്. ആവശ്യമെങ്കിൽ അക്ഷരവിന്യാസം മാറ്റാം.';

  @override
  String get resetToAuto => 'ഓട്ടോയിലേക്ക് റീസെറ്റ് ചെയ്യുക';

  @override
  String get spellingSaved => 'പ്രാദേശിക അക്ഷരവിന്യാസം സേവ് ചെയ്തു.';

  @override
  String get choosePdfFormat => 'വംശാവലി PDF ഫോർമാറ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get pdfCardLayout => 'കാർഡ് ലേഔട്ട്';

  @override
  String get pdfCardLayoutDesc => 'കുടുംബ വിവരങ്ങളോടെ തലമുറ കാർഡുകൾ';

  @override
  String get pdfLineByLine => 'വരി-വരിയായി';

  @override
  String get pdfLineByLineDesc => 'പരമ്പരാഗത കാലക്രമ തലമുറ പട്ടിക';

  @override
  String get pdfLetterhead => 'ലെറ്റർഹെഡ്';

  @override
  String get pdfLetterheadDesc => 'ഔപചാരിക കുടുംബ പാരമ്പര്യ ശീർഷകം';

  @override
  String get pdfTreeDiagram => 'വൃക്ഷ രേഖാചിത്രം';

  @override
  String get pdfTreeDiagramDesc => 'ദൃശ്യ പൂർവ്വിക ശ്രേണി ചിത്രം';

  @override
  String get previewPrintSavePdf => 'പ്രിവ്യൂ / പ്രിന്റ് / സേവ്';

  @override
  String get sharePdf => 'PDF പങ്കിടുക';

  @override
  String get printSaveVanshavaliTitle => 'പ്രിന്റ് / സേവ് വംശാവലി';

  @override
  String get choosePrintFormat => 'പ്രിന്റ് ഫോർമാറ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get choosePrintFormatSubtitle =>
      'നിങ്ങളുടെ വംശാവലി എങ്ങനെ തയ്യാറാക്കണമെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get printOptionsTitle => 'പ്രിന്റ് ഓപ്ഷനുകൾ';

  @override
  String get colorModeColor => 'കളർ';

  @override
  String get colorModeBlackAndWhite => 'ബ്ലാക്ക് & വൈറ്റ്';

  @override
  String get colorModeGrayscale => 'ഗ്രേസ്കെയിൽ';

  @override
  String get pdfCardPortraitTitle => 'കാർഡ് ലേഔട്ട് (പോർട്രെയ്റ്റ്)';

  @override
  String get previewButton => 'പ്രിവ്യൂ';

  @override
  String get generatePdfButton => 'PDF സൃഷ്ടിക്കുക';

  @override
  String get savePdfAction => 'PDF സേവ്';

  @override
  String get printAction => 'പ്രിന്റ്';

  @override
  String get shareAction => 'പങ്കിടുക';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path എന്നതിൽ സേവ് ചെയ്തു';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'പേജ് $page / $total';
  }

  @override
  String get serialNoShort => 'ക്രമ.';

  @override
  String get tableRelationCol => 'ബന്ധം';

  @override
  String get occupationLabel => 'തൊഴിൽ';

  @override
  String get uploadPhoto => 'ഫോട്ടോ അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get chooseFromGalleryOrCamera =>
      'ഗാലറിയിൽ നിന്നോ ക്യാമറയിൽ നിന്നോ തിരഞ്ഞെടുക്കുക';

  @override
  String get camera => 'ക്യാമറ';

  @override
  String get gallery => 'ഗാലറി';

  @override
  String get changePhoto => 'ഫോട്ടോ മാറ്റുക';

  @override
  String get removePhoto => 'ഫോട്ടോ നീക്കം ചെയ്യുക';

  @override
  String get removePhotoTitle => 'ഫോട്ടോ നീക്കം ചെയ്യണോ?';

  @override
  String get removePhotoBody =>
      'അപ്‌ലോഡ് ചെയ്ത ഫോട്ടോ നീക്കം ചെയ്ത് ഇനിഷ്യലുകൾ കാണിക്കും.';

  @override
  String get photoUpdated => 'ഫോട്ടോ അപ്‌ഡേറ്റ് ചെയ്തു.';

  @override
  String get photoRemoved => 'ഫോട്ടോ നീക്കം ചെയ്തു.';

  @override
  String get photoUploadFailed =>
      'ഫോട്ടോ അപ്‌ലോഡ് പരാജയപ്പെട്ടു. അംഗത്തിന്റെ വിവരങ്ങൾ സേവ് ചെയ്തിട്ടുണ്ട്—വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get retryPhotoUpload => 'വീണ്ടും അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get cropPhoto => 'ഫോട്ടോ ക്രോപ്പ് ചെയ്യുക';

  @override
  String get saveMember => 'അംഗത്തെ സേവ് ചെയ്യുക';

  @override
  String get personalDetails => 'വ്യക്തിഗത വിവരങ്ങൾ';

  @override
  String get relationshipDetails => 'ബന്ധ വിവരങ്ങൾ';

  @override
  String get photoPickFailed => 'തിരഞ്ഞെടുത്ത ചിത്രം ലോഡ് ചെയ്യാനായില്ല.';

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
