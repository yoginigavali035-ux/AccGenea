// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'రూట్స్ & బ్రాంచెస్';

  @override
  String get familyTree => 'కుటుంబ వృక్షం';

  @override
  String get vanshavali => 'వంశావళి';

  @override
  String get treeTab => 'వృక్షం';

  @override
  String get listTab => 'జాబితా';

  @override
  String get cancel => 'రద్దు';

  @override
  String get close => 'మూసివేయి';

  @override
  String get save => 'సేవ్ చేయి';

  @override
  String get saveChanges => 'మార్పులు సేవ్ చేయి';

  @override
  String get saveDetails => 'వివరాలు సేవ్ చేయి';

  @override
  String get saving => 'సేవ్ అవుతోంది...';

  @override
  String get delete => 'తొలగించు';

  @override
  String get edit => 'సవరించు';

  @override
  String get retry => 'మళ్లీ ప్రయత్నించు';

  @override
  String get tryAgain => 'మరోసారి ప్రయత్నించండి';

  @override
  String get refresh => 'రిఫ్రెష్';

  @override
  String get back => 'వెనుకకు';

  @override
  String get search => 'వెతుకు';

  @override
  String get continueLabel => 'కొనసాగించు';

  @override
  String get unknown => 'తెలియదు';

  @override
  String get none => 'ఏమీ లేదు';

  @override
  String get noneRecorded => 'వివరాలు నమోదు కాలేదు.';

  @override
  String get notSelected => 'ఎంచుకోలేదు';

  @override
  String get youBadge => 'మీరు';

  @override
  String get unlinked => 'జతచేయని';

  @override
  String get unlinkedMembers => 'జతచేయని సభ్యులు';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సభ్యులు',
      one: '1 సభ్యుడు',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$total లో $shown సభ్యులు';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సభ్యులను చూపు',
      one: '1 సభ్యుడిని చూపు',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'తరం $n';
  }

  @override
  String genShort(int n) {
    return 'తరం $n';
  }

  @override
  String allCount(int count) {
    return 'అన్నీ ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'తరం $n ($count)';
  }

  @override
  String get generationOldest => 'తరం 1 — తెలిసిన అత్యంత పురాతన పూర్వీకులు';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సంతానం',
      one: '1 సంతానం',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return '$names సంతానం';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$parents యొక్క $count సంతానం',
      one: '$parents యొక్క 1 సంతానం',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'తల్లిదండ్రులు నమోదు కాలేదు';

  @override
  String parentsLabel(String names) {
    return 'తల్లిదండ్రులు: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'జీవిత భాగస్వామి: $names';
  }

  @override
  String get marriedTo => 'వివాహితులు';

  @override
  String get accountAndOptions => 'ఖాతా మరియు ఎంపికలు';

  @override
  String get myProfile => 'నా ప్రొఫైల్';

  @override
  String get editFamilyDetails => 'కుటుంబ వివరాలు సవరించు';

  @override
  String get language => 'భాష';

  @override
  String get signOut => 'సైన్ అవుట్';

  @override
  String get signOutConfirmTitle => 'సైన్ అవుట్ చేయాలా?';

  @override
  String get signOutConfirmBody =>
      'మీరు నిజంగా మీ ఖాతా నుండి సైన్ అవుట్ చేయాలనుకుంటున్నారా?';

  @override
  String get chooseLanguage => 'భాషను ఎంచుకోండి';

  @override
  String get selectPreferredLanguage => 'మీకు ఇష్టమైన భాషను ఎంచుకోండి.';

  @override
  String get searchLanguageHint => 'భాషను వెతకండి';

  @override
  String get noMatchingLanguages => 'సరిపోలే భాష కనుగొనబడలేదు.';

  @override
  String get applyLanguage => 'భాషను వర్తింపజేయి';

  @override
  String languageApplied(String language) {
    return 'భాష $language కి మార్చబడింది.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'తిరిగి స్వాగతం';

  @override
  String get createAccountTitle => 'ఖాతా సృష్టించు';

  @override
  String get signInSubtitle =>
      'మీ ప్రైవేట్ కుటుంబ వృక్షాన్ని చూడటానికి సైన్ ఇన్ చేయండి.';

  @override
  String get registerSubtitle =>
      'క్షణాలలో మీ కుటుంబ వృక్షాన్ని ప్రారంభించండి లేదా చేరండి.';

  @override
  String get emailLabel => 'ఇమెయిల్';

  @override
  String get passwordLabel => 'పాస్‌వర్డ్';

  @override
  String get confirmPasswordLabel => 'పాస్‌వర్డ్ నిర్ధారించండి';

  @override
  String get showPassword => 'పాస్‌వర్డ్ చూపు';

  @override
  String get hidePassword => 'పాస్‌వర్డ్ దాచు';

  @override
  String get showConfirmPassword => 'నిర్ధారణ పాస్‌వర్డ్ చూపు';

  @override
  String get hideConfirmPassword => 'నిర్ధారణ పాస్‌వర్డ్ దాచు';

  @override
  String get signInButton => 'సైన్ ఇన్';

  @override
  String get createAccountButton => 'ఖాతా సృష్టించు';

  @override
  String get dontHaveAccount => 'ఖాతా లేదా? ';

  @override
  String get createOneAction => 'కొత్తది సృష్టించు';

  @override
  String get alreadyHaveAccount => 'ఇప్పటికే ఖాతా ఉందా? ';

  @override
  String get invalidEmailError => 'సరైన ఇమెయిల్ చిరునామాను నమోదు చేయండి.';

  @override
  String get passwordRequiredError => 'పాస్‌వర్డ్ అవసరం.';

  @override
  String get passwordLengthError => 'పాస్‌వర్డ్ కనీసం 6 అక్షరాలు ఉండాలి.';

  @override
  String get passwordsMismatchError => 'పాస్‌వర్డ్‌లు సరిపోలలేదు.';

  @override
  String get sessionExpired =>
      'మీ సెషన్ ముగిసింది. దయచేసి మళ్లీ సైన్ ఇన్ చేయండి.';

  @override
  String get serverNotReady => 'సర్వర్ ఇంకా సిద్ధంగా లేదు.';

  @override
  String get familyTreeLogoLabel => 'కుటుంబ వృక్షం లోగో';

  @override
  String get familyIllustrationLabel => 'కుటుంబ వృక్షం చిత్రం';

  @override
  String get joinRequestsTooltip => 'చేరిక అభ్యర్థనలు';

  @override
  String get addRelative => 'బంధువును జోడించు';

  @override
  String get noFamilyMembersYet => 'ఇంకా కుటుంబ సభ్యులు లేరు';

  @override
  String get vanshavaliSubtitle => 'తరాల వారీగా కుటుంబ చరిత్ర';

  @override
  String get familyDetailsTitle => 'కుటుంబ వివరాలు';

  @override
  String get familyField => 'కుటుంబం';

  @override
  String get familyVanshavali => 'కుటుంబ వంశావళి';

  @override
  String get kulSurname => 'కులం / ఇంటిపేరు';

  @override
  String get gotra => 'గోత్రం';

  @override
  String get nativeVillage => 'స్వగ్రామం';

  @override
  String get printSavePdf => 'ప్రింట్ / PDF సేవ్';

  @override
  String get preparingPdf => 'సిద్ధమవుతోంది…';

  @override
  String get editDetails => 'వివరాలు సవరించు';

  @override
  String get printFailed => 'వంశావళిని ప్రింట్ చేయలేకపోయాము.';

  @override
  String get familyMembersTitle => 'కుటుంబ సభ్యులు';

  @override
  String get familyMembersSubtitle => 'మీ కుటుంబంలోని అందరు సభ్యులు';

  @override
  String get searchMembersHint => 'పేరు, బంధం లేదా ప్రదేశంతో వెతకండి';

  @override
  String get clearSearch => 'శోధన క్లియర్ చేయి';

  @override
  String get filterMembers => 'సభ్యులను ఫిల్టర్ చేయి';

  @override
  String get showAll => 'అన్నీ చూపు';

  @override
  String get noMatchingMembers => 'సరిపోలే కుటుంబ సభ్యులు లేరు.';

  @override
  String get allMembers => 'అందరు సభ్యులు';

  @override
  String get generationHeading => 'తరం';

  @override
  String get genderHeading => 'లింగం';

  @override
  String get relationshipHeading => 'బంధం';

  @override
  String get personNoLongerInTree => 'ఈ వ్యక్తి ఇక మీ వృక్షంలో లేరు.';

  @override
  String get deletePersonTitle => 'వ్యక్తిని తొలగించాలా?';

  @override
  String deletePersonBody(String name) {
    return '$name ను తొలగించి అన్ని లింక్‌లను తీసివేయాలా?';
  }

  @override
  String personDeleted(String name) {
    return '$name తొలగించబడింది.';
  }

  @override
  String get editProfileDetails => 'ప్రొఫైల్ వివరాలు సవరించు';

  @override
  String get quickAddRelative => 'త్వరితగతిన బంధువును జోడించు';

  @override
  String quickAddRelation(String relation) {
    return '$relation జోడించు';
  }

  @override
  String get profileInformation => 'ప్రొఫైల్ సమాచారం';

  @override
  String get parents => 'తల్లిదండ్రులు';

  @override
  String get spouses => 'జీవిత భాగస్వామి';

  @override
  String get children => 'సంతానం';

  @override
  String get siblings => 'తోబుట్టువులు';

  @override
  String get readOnlyRecordNote =>
      'ఈ రికార్డును జోడించిన లేదా క్లెయిమ్ చేసిన సభ్యుడు మాత్రమే దీన్ని సవరించగలరు.';

  @override
  String get born => 'జననం';

  @override
  String get dateOfBirth => 'పుట్టిన తేదీ';

  @override
  String get birthplace => 'జన్మస్థలం';

  @override
  String get marriageDate => 'వివాహ తేదీ';

  @override
  String get married => 'వివాహం';

  @override
  String get deathDate => 'మరణ తేదీ';

  @override
  String get died => 'మరణం';

  @override
  String get currentPlace => 'ప్రస్తుత నివాసం';

  @override
  String get livesIn => 'నివాసం';

  @override
  String get maidenName => 'పుట్టింటి పేరు';

  @override
  String get parentsVillage => 'తల్లిదండ్రుల గ్రామం';

  @override
  String get spouseCountLabel => 'జీవిత భాగస్వామి';

  @override
  String get notes => 'గమనికలు';

  @override
  String get son => 'కొడుకు';

  @override
  String get daughter => 'కూతురు';

  @override
  String get child => 'సంతానం';

  @override
  String get brother => 'సోదరుడు';

  @override
  String get sister => 'సోదరి';

  @override
  String get sibling => 'తోబుట్టువు';

  @override
  String get spouse => 'జీవిత భాగస్వామి';

  @override
  String get father => 'తండ్రి';

  @override
  String get mother => 'తల్లి';

  @override
  String get relativeDefault => 'బంధువు';

  @override
  String get genderUnspecified => 'పేర్కొనలేదు';

  @override
  String get genderFemale => 'స్త్రీ';

  @override
  String get genderMale => 'పురుషుడు';

  @override
  String get genderOther => 'ఇతర';

  @override
  String get parentBiological => 'జన్మతః';

  @override
  String get parentAdoptive => 'దత్తత';

  @override
  String get parentStep => 'సవతి';

  @override
  String get addRelativeSubtitle => 'మీ కుటుంబ వృక్షంలో సభ్యుడిని కలపండి';

  @override
  String get relativeOf => 'ఎవరి బంధువు';

  @override
  String get choosePersonError => 'ఒక వ్యక్తిని ఎంచుకోండి.';

  @override
  String get selectRelationship => 'బంధాన్ని ఎంచుకోండి';

  @override
  String missingParentWarning(String name) {
    return '$name తల్లిదండ్రులు నమోదు కాలేదు. తోబుట్టువులను జోడించే ముందు తండ్రి లేదా తల్లిని జోడించండి.';
  }

  @override
  String get thisPerson => 'ఈ వ్యక్తి';

  @override
  String get parentLinkType => 'తల్లిదండ్రుల సంబంధ రకం';

  @override
  String get profileDetails => 'ప్రొఫైల్ వివరాలు';

  @override
  String get linkExistingMember =>
      'వృక్షంలో ఇప్పటికే ఉన్న సభ్యుడిని లింక్ చేయి';

  @override
  String get personLabel => 'వ్యక్తి';

  @override
  String get additionalVanshavaliDetails => 'అదనపు వంశావళి వివరాలు';

  @override
  String get relativeSaved => 'బంధువు సేవ్ చేయబడింది.';

  @override
  String get possibleDuplicate => 'సమాన పేరు ఉండే అవకాశం';

  @override
  String get duplicateExistsMsg =>
      'మీ వృక్షంలో ఈ పేరుతో ఇప్పటికే ఒకరు ఉన్నారు.';

  @override
  String get useAction => 'ఉపయోగించు';

  @override
  String get createNewAnyway => 'అయినా కొత్తది సృష్టించు';

  @override
  String get fullNameRequired => 'పూర్తి పేరు *';

  @override
  String get nameRequiredError => 'పేరు అవసరం.';

  @override
  String clearField(String label) {
    return '$label క్లియర్ చేయి';
  }

  @override
  String editPersonTitle(String name) {
    return '$name సవరించు';
  }

  @override
  String get changesSaved => 'మార్పులు సేవ్ చేయబడ్డాయి.';

  @override
  String get familyDetailsSaved => 'కుటుంబ వివరాలు సేవ్ చేయబడ్డాయి.';

  @override
  String get vanshavaliTitleField => 'వంశావళి శీర్షిక';

  @override
  String get district => 'జిల్లా';

  @override
  String get taluka => 'తాలూకా/మండలం';

  @override
  String get nativeVillageHelper =>
      'జాబితా నుండి ఎంచుకోండి లేదా గ్రామాన్ని టైప్ చేయండి';

  @override
  String get joinRequestsTitle => 'చేరిక అభ్యర్థనలు';

  @override
  String get noPendingRequests => 'పెండింగ్ అభ్యర్థనలు లేవు.';

  @override
  String wantsToJoinTree(String name) {
    return '$name గా మీ వృక్షంలో చేరాలనుకుంటున్నారు';
  }

  @override
  String wantsToClaimRecord(String name) {
    return '$name రికార్డును క్లెయిమ్ చేయాలనుకుంటున్నారు';
  }

  @override
  String sentOnDate(String date) {
    return '$date న పంపబడింది';
  }

  @override
  String get reject => 'తిరస్కరించు';

  @override
  String get approve => 'ఆమోదించు';

  @override
  String get requestRejected => 'అభ్యర్థన తిరస్కరించబడింది.';

  @override
  String get requestApproved => 'అభ్యర్థన ఆమోదించబడింది.';

  @override
  String get waitingForApproval => 'ఆమోదం కోసం వేచి ఉంది';

  @override
  String get vanshavaliSetup => 'వంశావళి సెటప్';

  @override
  String get pendingApprovalMessage =>
      'మీ చేరిక అభ్యర్థన పంపబడింది. ఆమోదం పొందే వరకు సభ్యుల పేర్లు లేదా వృక్షం డేటా కనిపించవు.';

  @override
  String get checkApprovalStatus => 'ఆమోద స్థితిని తనిఖీ చేయి';

  @override
  String get aboutYou => 'మీ గురించి';

  @override
  String get identifyFamilyChain => 'మీ కుటుంబ శ్రేణిని గుర్తించండి';

  @override
  String get identifyFamilyChainHint =>
      'తండ్రి పేరు లేదా పుట్టిన తేదీతో కుటుంబ సభ్యులు మిమ్మల్ని ముందే చేర్చి ఉంటే కనుగొనవచ్చు.';

  @override
  String get fathersName => 'తండ్రి పేరు';

  @override
  String get familyOrigin => 'కుటుంబ మూలం';

  @override
  String get isThisYou => 'ఇది మీరేనా?';

  @override
  String get matchingRecordsFound =>
      'సరిపోలే రికార్డులు కనుగొనబడ్డాయి. అభ్యర్థన పంపడానికి నిర్ధారించండి.';

  @override
  String fatherValue(String name) {
    return 'తండ్రి: $name';
  }

  @override
  String kulValue(String kul) {
    return 'కులం: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'గోత్రం: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'గ్రామం: $village';
  }

  @override
  String get yesThisIsMe => 'అవును, ఇది నేనే';

  @override
  String get searchByVillage => 'గ్రామం ద్వారా వెతుకు';

  @override
  String get searchVanshavaliByVillage => 'గ్రామం ప్రకారం వంశావళిని వెతుకు';

  @override
  String get matchingFamilies => 'సరిపోలే కుటుంబాలు';

  @override
  String get noMatchingVanshavali =>
      'ఈ గ్రామంలో లేదా సమీపంలో వంశావళి కనుగొనబడలేదు.';

  @override
  String get nearbyFamilies =>
      'ఖచ్చితమైన సరిపోలిక లేదు. సమీప గ్రామాల కుటుంబాలు:';

  @override
  String familyNamedKul(String kul) {
    return '$kul కుటుంబం';
  }

  @override
  String generationsCount(int count) {
    return 'తరాలు: $count';
  }

  @override
  String get requestToJoin => 'చేరడానికి అభ్యర్థించు';

  @override
  String get startNewVanshavali => 'కొత్త వంశావళిని ప్రారంభించు';

  @override
  String get originalNameLabel => 'అసలు పేరు';

  @override
  String localizedSpellingLabel(String language) {
    return '$language లో స్పెల్లింగ్';
  }

  @override
  String editLocalizedSpelling(String language) {
    return '$language స్పెల్లింగ్ సవరించండి';
  }

  @override
  String get localizedSpellingHelper =>
      'స్వయంచాలకంగా లిప్యంతరీకరించబడింది. మీ కుటుంబం వేరే స్పెల్లింగ్ ఉపయోగిస్తే మార్చండి.';

  @override
  String get resetToAuto => 'ఆటోకి రీసెట్ చేయండి';

  @override
  String get spellingSaved => 'ప్రాంతీయ స్పెల్లింగ్ సేవ్ చేయబడింది.';

  @override
  String get choosePdfFormat => 'వంశావళి PDF ఫార్మాట్‌ను ఎంచుకోండి';

  @override
  String get pdfCardLayout => 'కార్డ్ లేఅవుట్';

  @override
  String get pdfCardLayoutDesc => 'కుటుంబ వివరాలతో తరాల కార్డులు';

  @override
  String get pdfLineByLine => 'లైన్-బై-లైన్';

  @override
  String get pdfLineByLineDesc => 'సంప్రదాయ కాలక్రమ తరాల జాబితా';

  @override
  String get pdfLetterhead => 'లెటర్‌హెడ్';

  @override
  String get pdfLetterheadDesc => 'అధికారిక కుటుంబ వారసత్వ శీర్షిక';

  @override
  String get pdfTreeDiagram => 'వృక్ష రేఖాచిత్రం';

  @override
  String get pdfTreeDiagramDesc => 'దృశ్య పూర్వీకుల వంశవృక్ష చిత్రం';

  @override
  String get previewPrintSavePdf => 'ప్రివ్యూ / ప్రింట్ / సేవ్';

  @override
  String get sharePdf => 'PDF షేర్ చేయండి';

  @override
  String get printSaveVanshavaliTitle => 'ప్రింట్ / సేవ్ వంశావళి';

  @override
  String get choosePrintFormat => 'ప్రింట్ ఫార్మాట్ ఎంచుకోండి';

  @override
  String get choosePrintFormatSubtitle =>
      'మీ వంశావళిని ఎలా రూపొందించాలో ఎంచుకోండి.';

  @override
  String get printOptionsTitle => 'ప్రింట్ ఎంపికలు';

  @override
  String get colorModeColor => 'రంగు';

  @override
  String get colorModeBlackAndWhite => 'బ్లాక్ & వైట్';

  @override
  String get colorModeGrayscale => 'గ్రేస్కేల్';

  @override
  String get pdfCardPortraitTitle => 'కార్డ్ లేఅవుట్ (పోర్ట్రెయిట్)';

  @override
  String get previewButton => 'ప్రివ్యూ';

  @override
  String get generatePdfButton => 'PDF రూపొందించు';

  @override
  String get savePdfAction => 'PDF సేవ్';

  @override
  String get printAction => 'ప్రింట్';

  @override
  String get shareAction => 'షేర్';

  @override
  String pdfSavedTo(String path) {
    return 'PDF $path లో సేవ్ చేయబడింది';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'పేజీ $page / $total';
  }

  @override
  String get serialNoShort => 'క్ర.సం.';

  @override
  String get tableRelationCol => 'సంబంధం';

  @override
  String get occupationLabel => 'వృత్తి';

  @override
  String get uploadPhoto => 'ఫోటో అప్‌లోడ్ చేయండి';

  @override
  String get chooseFromGalleryOrCamera => 'గ్యాలరీ లేదా కెమెరా నుండి ఎంచుకోండి';

  @override
  String get camera => 'కెమెరా';

  @override
  String get gallery => 'గ్యాలరీ';

  @override
  String get changePhoto => 'ఫోటో మార్చండి';

  @override
  String get removePhoto => 'ఫోటో తొలగించండి';

  @override
  String get removePhotoTitle => 'ఫోటో తొలగించాలా?';

  @override
  String get removePhotoBody =>
      'అప్‌లోడ్ చేసిన ఫోటో తొలగించబడి అక్షరాలు కనిపిస్తాయి.';

  @override
  String get photoUpdated => 'ఫోటో అప్‌డేట్ చేయబడింది.';

  @override
  String get photoRemoved => 'ఫోటో తొలగించబడింది.';

  @override
  String get photoUploadFailed =>
      'ఫోటో అప్‌లోడ్ విఫలమైంది. సభ్యుడి వివరాలు సేవ్ చేయబడ్డాయి—మళ్ళీ ప్రయత్నించండి.';

  @override
  String get retryPhotoUpload => 'మళ్ళీ అప్‌లోడ్ చేయండి';

  @override
  String get cropPhoto => 'ఫోటో కత్తిరించండి';

  @override
  String get saveMember => 'సభ్యుడిని సేవ్ చేయండి';

  @override
  String get personalDetails => 'వ్యక్తిగత వివరాలు';

  @override
  String get relationshipDetails => 'సంబంధ వివరాలు';

  @override
  String get photoPickFailed => 'ఎంచుకున్న చిత్రాన్ని లోడ్ చేయలేకపోయాము.';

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
