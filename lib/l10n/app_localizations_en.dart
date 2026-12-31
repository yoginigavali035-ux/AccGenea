// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'VanshVaat';

  @override
  String get productIdentity => 'Roots & Branches';

  @override
  String get familyTree => 'Family Tree';

  @override
  String get vanshavali => 'Vanshavali';

  @override
  String get treeTab => 'Tree';

  @override
  String get listTab => 'List';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get saveDetails => 'Save details';

  @override
  String get saving => 'Saving...';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get retry => 'Retry';

  @override
  String get tryAgain => 'Try again';

  @override
  String get refresh => 'Refresh';

  @override
  String get back => 'Back';

  @override
  String get search => 'Search';

  @override
  String get continueLabel => 'Continue';

  @override
  String get unknown => 'Unknown';

  @override
  String get none => 'None';

  @override
  String get noneRecorded => 'None recorded.';

  @override
  String get notSelected => 'Not selected';

  @override
  String get youBadge => 'You';

  @override
  String get unlinked => 'Unlinked';

  @override
  String get unlinkedMembers => 'Unlinked members';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Members',
      one: '1 Member',
    );
    return '$_temp0';
  }

  @override
  String membersFilteredCount(int shown, int total) {
    return '$shown of $total members';
  }

  @override
  String showCountMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count members',
      one: 'Show 1 member',
    );
    return '$_temp0';
  }

  @override
  String generationN(int n) {
    return 'Generation $n';
  }

  @override
  String genShort(int n) {
    return 'Gen $n';
  }

  @override
  String allCount(int count) {
    return 'All ($count)';
  }

  @override
  String genCount(int n, int count) {
    return 'Gen $n ($count)';
  }

  @override
  String get generationOldest => 'Generation 1 — Oldest known ancestors';

  @override
  String childCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count children',
      one: '1 child',
    );
    return '$_temp0';
  }

  @override
  String childrenOfNames(String names) {
    return 'Children of $names';
  }

  @override
  String childOfParents(int count, String parents) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count children of $parents',
      one: '1 child of $parents',
    );
    return '$_temp0';
  }

  @override
  String get parentsNotRecorded => 'Parents not recorded';

  @override
  String parentsLabel(String names) {
    return 'Parents: $names';
  }

  @override
  String spouseLabel(String names) {
    return 'Spouse: $names';
  }

  @override
  String get marriedTo => 'Married to';

  @override
  String get accountAndOptions => 'Account and options';

  @override
  String get myProfile => 'My Profile';

  @override
  String get editFamilyDetails => 'Edit Family Details';

  @override
  String get language => 'Language';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutConfirmTitle => 'Sign Out?';

  @override
  String get signOutConfirmBody =>
      'Are you sure you want to sign out of your account?';

  @override
  String get chooseLanguage => 'Choose Language';

  @override
  String get selectPreferredLanguage => 'Select your preferred language.';

  @override
  String get searchLanguageHint => 'Search language';

  @override
  String get noMatchingLanguages => 'No matching languages found.';

  @override
  String get applyLanguage => 'Apply Language';

  @override
  String languageApplied(String language) {
    return 'Language updated to $language.';
  }

  @override
  String get rtlBadge => 'RTL';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get createAccountTitle => 'Create Account';

  @override
  String get signInSubtitle =>
      'Sign in with your Email or WhatsApp number, password, and OTP.';

  @override
  String get registerSubtitle => 'Start or join your family tree in seconds.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get showConfirmPassword => 'Show confirm password';

  @override
  String get hideConfirmPassword => 'Hide confirm password';

  @override
  String get signInButton => 'Sign In';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get createOneAction => 'Create one';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get invalidEmailError => 'Enter a valid email address.';

  @override
  String get passwordRequiredError => 'Password is required.';

  @override
  String get passwordLengthError => 'Password must be at least 6 characters.';

  @override
  String get passwordsMismatchError => 'Passwords do not match.';

  @override
  String get sessionExpired =>
      'Your session has expired. Please sign in again.';

  @override
  String get serverNotReady => 'The server is not ready yet.';

  @override
  String get familyTreeLogoLabel => 'Family tree logo';

  @override
  String get familyIllustrationLabel => 'Family tree illustration';

  @override
  String get joinRequestsTooltip => 'Join requests';

  @override
  String get addRelative => 'Add Relative';

  @override
  String get noFamilyMembersYet => 'No family members yet';

  @override
  String get vanshavaliSubtitle => 'Generation-wise Family History';

  @override
  String get familyDetailsTitle => 'Family details';

  @override
  String get familyField => 'Family';

  @override
  String get familyVanshavali => 'Family Vanshavali';

  @override
  String get kulSurname => 'Kul / Surname';

  @override
  String get gotra => 'Gotra';

  @override
  String get nativeVillage => 'Native village';

  @override
  String get printSavePdf => 'Print / Save PDF';

  @override
  String get preparingPdf => 'Preparing…';

  @override
  String get editDetails => 'Edit details';

  @override
  String get printFailed => 'The Vanshavali could not be printed.';

  @override
  String get familyMembersTitle => 'Family Members';

  @override
  String get familyMembersSubtitle => 'All members in your family';

  @override
  String get searchMembersHint => 'Search by name, relation or place';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filterMembers => 'Filter members';

  @override
  String get showAll => 'Show all';

  @override
  String get noMatchingMembers => 'No matching family members.';

  @override
  String get allMembers => 'All Members';

  @override
  String get generationHeading => 'Generation';

  @override
  String get genderHeading => 'Gender';

  @override
  String get relationshipHeading => 'Relationship';

  @override
  String get personNoLongerInTree => 'This person is no longer in your tree.';

  @override
  String get deletePersonTitle => 'Delete person?';

  @override
  String deletePersonBody(String name) {
    return 'Delete $name and remove all links to them?';
  }

  @override
  String personDeleted(String name) {
    return '$name was deleted.';
  }

  @override
  String get editProfileDetails => 'Edit Profile Details';

  @override
  String get quickAddRelative => 'Quick Add Relative';

  @override
  String quickAddRelation(String relation) {
    return 'Add $relation';
  }

  @override
  String get profileInformation => 'Profile Information';

  @override
  String get parents => 'Parents';

  @override
  String get spouses => 'Spouses';

  @override
  String get children => 'Children';

  @override
  String get siblings => 'Siblings';

  @override
  String get readOnlyRecordNote =>
      'Only the member who added or claimed this record can edit it.';

  @override
  String get born => 'Born';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get birthplace => 'Birthplace';

  @override
  String get marriageDate => 'Marriage date';

  @override
  String get married => 'Married';

  @override
  String get deathDate => 'Death date';

  @override
  String get died => 'Died';

  @override
  String get currentPlace => 'Current place';

  @override
  String get livesIn => 'Lives in';

  @override
  String get maidenName => 'Maiden name';

  @override
  String get parentsVillage => 'Parents\' village';

  @override
  String get spouseCountLabel => 'Spouse(s)';

  @override
  String get notes => 'Notes';

  @override
  String get son => 'Son';

  @override
  String get daughter => 'Daughter';

  @override
  String get child => 'Child';

  @override
  String get brother => 'Brother';

  @override
  String get sister => 'Sister';

  @override
  String get sibling => 'Sibling';

  @override
  String get spouse => 'Spouse';

  @override
  String get father => 'Father';

  @override
  String get mother => 'Mother';

  @override
  String get relativeDefault => 'Relative';

  @override
  String get genderUnspecified => 'Unspecified';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderMale => 'Male';

  @override
  String get genderOther => 'Other';

  @override
  String get parentBiological => 'Biological';

  @override
  String get parentAdoptive => 'Adoptive';

  @override
  String get parentStep => 'Step';

  @override
  String get addRelativeSubtitle => 'Connect a family member to your tree';

  @override
  String get relativeOf => 'Relative of';

  @override
  String get choosePersonError => 'Choose a person.';

  @override
  String get selectRelationship => 'Select relationship';

  @override
  String missingParentWarning(String name) {
    return '$name has no parent recorded yet. Add a father or mother first so siblings share a parent link.';
  }

  @override
  String get thisPerson => 'This person';

  @override
  String get parentLinkType => 'Parent link type';

  @override
  String get profileDetails => 'Profile Details';

  @override
  String get linkExistingMember => 'Link someone already in the tree';

  @override
  String get personLabel => 'Person';

  @override
  String get additionalVanshavaliDetails => 'Additional Vanshavali details';

  @override
  String get relativeSaved => 'Relative saved.';

  @override
  String get possibleDuplicate => 'Possible duplicate';

  @override
  String get duplicateExistsMsg =>
      'Your tree already has someone with this name.';

  @override
  String get useAction => 'Use';

  @override
  String get createNewAnyway => 'Create new anyway';

  @override
  String get fullNameRequired => 'Full name *';

  @override
  String get nameRequiredError => 'Name is required.';

  @override
  String clearField(String label) {
    return 'Clear $label';
  }

  @override
  String editPersonTitle(String name) {
    return 'Edit $name';
  }

  @override
  String get changesSaved => 'Changes saved.';

  @override
  String get familyDetailsSaved => 'Family details saved.';

  @override
  String get vanshavaliTitleField => 'Vanshavali title';

  @override
  String get district => 'District';

  @override
  String get taluka => 'Taluka';

  @override
  String get nativeVillageHelper =>
      'Pick from the list or type another village';

  @override
  String get joinRequestsTitle => 'Join requests';

  @override
  String get noPendingRequests => 'No pending requests.';

  @override
  String wantsToJoinTree(String name) {
    return 'Wants to join your tree as $name';
  }

  @override
  String wantsToClaimRecord(String name) {
    return 'Wants to claim the record of $name';
  }

  @override
  String sentOnDate(String date) {
    return 'Sent $date';
  }

  @override
  String get reject => 'Reject';

  @override
  String get approve => 'Approve';

  @override
  String get requestRejected => 'Request rejected.';

  @override
  String get requestApproved => 'Request approved.';

  @override
  String get waitingForApproval => 'Waiting for approval';

  @override
  String get vanshavaliSetup => 'Vanshavali setup';

  @override
  String get pendingApprovalMessage =>
      'Your request to join the shared Vanshavali has been sent. No member names or tree data are visible until it is approved.';

  @override
  String get checkApprovalStatus => 'Check approval status';

  @override
  String get aboutYou => 'About you';

  @override
  String get identifyFamilyChain => 'Identify your family chain';

  @override
  String get identifyFamilyChainHint =>
      'Your father\'s name or your date of birth lets us find you if a family member has already added you.';

  @override
  String get fathersName => 'Father\'s name';

  @override
  String get familyOrigin => 'Family origin';

  @override
  String get isThisYou => 'Is this you?';

  @override
  String get matchingRecordsFound =>
      'We found matching records in an existing Vanshavali. Confirm to send a join request.';

  @override
  String fatherValue(String name) {
    return 'Father: $name';
  }

  @override
  String kulValue(String kul) {
    return 'Kul: $kul';
  }

  @override
  String gotraValue(String gotra) {
    return 'Gotra: $gotra';
  }

  @override
  String villageValue(String village) {
    return 'Village: $village';
  }

  @override
  String get yesThisIsMe => 'Yes, this is me';

  @override
  String get searchByVillage => 'Search by village';

  @override
  String get searchVanshavaliByVillage => 'Search Vanshavali by village';

  @override
  String get matchingFamilies => 'Matching families';

  @override
  String get noMatchingVanshavali =>
      'No matching Vanshavali found in this village or nearby.';

  @override
  String get nearbyFamilies => 'No exact match. Families in nearby villages:';

  @override
  String familyNamedKul(String kul) {
    return '$kul family';
  }

  @override
  String generationsCount(int count) {
    return 'Generations: $count';
  }

  @override
  String get requestToJoin => 'Request to join';

  @override
  String get startNewVanshavali => 'Start a new Vanshavali';

  @override
  String get originalNameLabel => 'Original name';

  @override
  String localizedSpellingLabel(String language) {
    return 'Spelling in $language';
  }

  @override
  String editLocalizedSpelling(String language) {
    return 'Edit spelling in $language';
  }

  @override
  String get localizedSpellingHelper =>
      'Auto-transliterated. Edit if your family prefers a different spelling.';

  @override
  String get resetToAuto => 'Reset to auto';

  @override
  String get spellingSaved => 'Regional spelling saved.';

  @override
  String get choosePdfFormat => 'Choose Vanshavali PDF Format';

  @override
  String get pdfCardLayout => 'Card Layout';

  @override
  String get pdfCardLayoutDesc => 'Generation cards with family details';

  @override
  String get pdfLineByLine => 'Line-by-Line';

  @override
  String get pdfLineByLineDesc => 'Classic chronological generation list';

  @override
  String get pdfLetterhead => 'Letterhead';

  @override
  String get pdfLetterheadDesc => 'Formal family heritage record header';

  @override
  String get pdfTreeDiagram => 'Tree Diagram';

  @override
  String get pdfTreeDiagramDesc => 'Visual ancestor hierarchy diagram';

  @override
  String get previewPrintSavePdf => 'Preview / Print / Save';

  @override
  String get sharePdf => 'Share PDF';

  @override
  String get printSaveVanshavaliTitle => 'Print / Save Vanshavali';

  @override
  String get choosePrintFormat => 'Choose Print Format';

  @override
  String get choosePrintFormatSubtitle =>
      'Choose how you want to generate your Vanshavali.';

  @override
  String get printOptionsTitle => 'Print Options';

  @override
  String get colorModeColor => 'Color';

  @override
  String get colorModeBlackAndWhite => 'Black & White';

  @override
  String get colorModeGrayscale => 'Grayscale';

  @override
  String get pdfCardPortraitTitle => 'Card Layout (Portrait)';

  @override
  String get previewButton => 'Preview';

  @override
  String get generatePdfButton => 'Generate PDF';

  @override
  String get savePdfAction => 'Save PDF';

  @override
  String get printAction => 'Print';

  @override
  String get shareAction => 'Share';

  @override
  String pdfSavedTo(String path) {
    return 'PDF saved to $path';
  }

  @override
  String pageOfTotal(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get serialNoShort => 'Sr. No.';

  @override
  String get tableRelationCol => 'Relation';

  @override
  String get occupationLabel => 'Occupation';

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
