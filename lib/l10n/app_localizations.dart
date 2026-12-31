import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_as.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_brx.dart';
import 'app_localizations_doi.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_kok.dart';
import 'app_localizations_ks.dart';
import 'app_localizations_mai.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mni.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_sa.dart';
import 'app_localizations_sat.dart';
import 'app_localizations_sd.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('as'),
    Locale('bn'),
    Locale('brx'),
    Locale('doi'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('kok'),
    Locale('ks'),
    Locale('mai'),
    Locale('ml'),
    Locale('mni'),
    Locale('mr'),
    Locale('ne'),
    Locale('or'),
    Locale('pa'),
    Locale('sa'),
    Locale('sat'),
    Locale('sd'),
    Locale('ta'),
    Locale('te'),
    Locale('ur'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'VanshVaat'**
  String get appName;

  /// No description provided for @productIdentity.
  ///
  /// In en, this message translates to:
  /// **'Roots & Branches'**
  String get productIdentity;

  /// No description provided for @familyTree.
  ///
  /// In en, this message translates to:
  /// **'Family Tree'**
  String get familyTree;

  /// No description provided for @vanshavali.
  ///
  /// In en, this message translates to:
  /// **'Vanshavali'**
  String get vanshavali;

  /// No description provided for @treeTab.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get treeTab;

  /// No description provided for @listTab.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get listTab;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save details'**
  String get saveDetails;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @noneRecorded.
  ///
  /// In en, this message translates to:
  /// **'None recorded.'**
  String get noneRecorded;

  /// No description provided for @notSelected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get notSelected;

  /// No description provided for @youBadge.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youBadge;

  /// No description provided for @unlinked.
  ///
  /// In en, this message translates to:
  /// **'Unlinked'**
  String get unlinked;

  /// No description provided for @unlinkedMembers.
  ///
  /// In en, this message translates to:
  /// **'Unlinked members'**
  String get unlinkedMembers;

  /// No description provided for @memberCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Member} other{{count} Members}}'**
  String memberCount(int count);

  /// No description provided for @membersFilteredCount.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total} members'**
  String membersFilteredCount(int shown, int total);

  /// No description provided for @showCountMembers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 member} other{Show {count} members}}'**
  String showCountMembers(int count);

  /// No description provided for @generationN.
  ///
  /// In en, this message translates to:
  /// **'Generation {n}'**
  String generationN(int n);

  /// No description provided for @genShort.
  ///
  /// In en, this message translates to:
  /// **'Gen {n}'**
  String genShort(int n);

  /// No description provided for @allCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String allCount(int count);

  /// No description provided for @genCount.
  ///
  /// In en, this message translates to:
  /// **'Gen {n} ({count})'**
  String genCount(int n, int count);

  /// No description provided for @generationOldest.
  ///
  /// In en, this message translates to:
  /// **'Generation 1 — Oldest known ancestors'**
  String get generationOldest;

  /// No description provided for @childCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 child} other{{count} children}}'**
  String childCount(int count);

  /// No description provided for @childrenOfNames.
  ///
  /// In en, this message translates to:
  /// **'Children of {names}'**
  String childrenOfNames(String names);

  /// No description provided for @childOfParents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 child of {parents}} other{{count} children of {parents}}}'**
  String childOfParents(int count, String parents);

  /// No description provided for @parentsNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Parents not recorded'**
  String get parentsNotRecorded;

  /// No description provided for @parentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Parents: {names}'**
  String parentsLabel(String names);

  /// No description provided for @spouseLabel.
  ///
  /// In en, this message translates to:
  /// **'Spouse: {names}'**
  String spouseLabel(String names);

  /// No description provided for @marriedTo.
  ///
  /// In en, this message translates to:
  /// **'Married to'**
  String get marriedTo;

  /// No description provided for @accountAndOptions.
  ///
  /// In en, this message translates to:
  /// **'Account and options'**
  String get accountAndOptions;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @editFamilyDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Family Details'**
  String get editFamilyDetails;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign Out?'**
  String get signOutConfirmTitle;

  /// No description provided for @signOutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out of your account?'**
  String get signOutConfirmBody;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get chooseLanguage;

  /// No description provided for @selectPreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language.'**
  String get selectPreferredLanguage;

  /// No description provided for @searchLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Search language'**
  String get searchLanguageHint;

  /// No description provided for @noMatchingLanguages.
  ///
  /// In en, this message translates to:
  /// **'No matching languages found.'**
  String get noMatchingLanguages;

  /// No description provided for @applyLanguage.
  ///
  /// In en, this message translates to:
  /// **'Apply Language'**
  String get applyLanguage;

  /// No description provided for @languageApplied.
  ///
  /// In en, this message translates to:
  /// **'Language updated to {language}.'**
  String languageApplied(String language);

  /// No description provided for @rtlBadge.
  ///
  /// In en, this message translates to:
  /// **'RTL'**
  String get rtlBadge;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Email or WhatsApp number, password, and OTP.'**
  String get signInSubtitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start or join your family tree in seconds.'**
  String get registerSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @showConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Show confirm password'**
  String get showConfirmPassword;

  /// No description provided for @hideConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Hide confirm password'**
  String get hideConfirmPassword;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInButton;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get dontHaveAccount;

  /// No description provided for @createOneAction.
  ///
  /// In en, this message translates to:
  /// **'Create one'**
  String get createOneAction;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @invalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmailError;

  /// No description provided for @passwordRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Password is required.'**
  String get passwordRequiredError;

  /// No description provided for @passwordLengthError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordLengthError;

  /// No description provided for @passwordsMismatchError.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsMismatchError;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get sessionExpired;

  /// No description provided for @serverNotReady.
  ///
  /// In en, this message translates to:
  /// **'The server is not ready yet.'**
  String get serverNotReady;

  /// No description provided for @familyTreeLogoLabel.
  ///
  /// In en, this message translates to:
  /// **'Family tree logo'**
  String get familyTreeLogoLabel;

  /// No description provided for @familyIllustrationLabel.
  ///
  /// In en, this message translates to:
  /// **'Family tree illustration'**
  String get familyIllustrationLabel;

  /// No description provided for @joinRequestsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Join requests'**
  String get joinRequestsTooltip;

  /// No description provided for @addRelative.
  ///
  /// In en, this message translates to:
  /// **'Add Relative'**
  String get addRelative;

  /// No description provided for @noFamilyMembersYet.
  ///
  /// In en, this message translates to:
  /// **'No family members yet'**
  String get noFamilyMembersYet;

  /// No description provided for @vanshavaliSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generation-wise Family History'**
  String get vanshavaliSubtitle;

  /// No description provided for @familyDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Family details'**
  String get familyDetailsTitle;

  /// No description provided for @familyField.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get familyField;

  /// No description provided for @familyVanshavali.
  ///
  /// In en, this message translates to:
  /// **'Family Vanshavali'**
  String get familyVanshavali;

  /// No description provided for @kulSurname.
  ///
  /// In en, this message translates to:
  /// **'Kul / Surname'**
  String get kulSurname;

  /// No description provided for @gotra.
  ///
  /// In en, this message translates to:
  /// **'Gotra'**
  String get gotra;

  /// No description provided for @nativeVillage.
  ///
  /// In en, this message translates to:
  /// **'Native village'**
  String get nativeVillage;

  /// No description provided for @printSavePdf.
  ///
  /// In en, this message translates to:
  /// **'Print / Save PDF'**
  String get printSavePdf;

  /// No description provided for @preparingPdf.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get preparingPdf;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit details'**
  String get editDetails;

  /// No description provided for @printFailed.
  ///
  /// In en, this message translates to:
  /// **'The Vanshavali could not be printed.'**
  String get printFailed;

  /// No description provided for @familyMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'Family Members'**
  String get familyMembersTitle;

  /// No description provided for @familyMembersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All members in your family'**
  String get familyMembersSubtitle;

  /// No description provided for @searchMembersHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, relation or place'**
  String get searchMembersHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @filterMembers.
  ///
  /// In en, this message translates to:
  /// **'Filter members'**
  String get filterMembers;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @noMatchingMembers.
  ///
  /// In en, this message translates to:
  /// **'No matching family members.'**
  String get noMatchingMembers;

  /// No description provided for @allMembers.
  ///
  /// In en, this message translates to:
  /// **'All Members'**
  String get allMembers;

  /// No description provided for @generationHeading.
  ///
  /// In en, this message translates to:
  /// **'Generation'**
  String get generationHeading;

  /// No description provided for @genderHeading.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderHeading;

  /// No description provided for @relationshipHeading.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get relationshipHeading;

  /// No description provided for @personNoLongerInTree.
  ///
  /// In en, this message translates to:
  /// **'This person is no longer in your tree.'**
  String get personNoLongerInTree;

  /// No description provided for @deletePersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete person?'**
  String get deletePersonTitle;

  /// No description provided for @deletePersonBody.
  ///
  /// In en, this message translates to:
  /// **'Delete {name} and remove all links to them?'**
  String deletePersonBody(String name);

  /// No description provided for @personDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} was deleted.'**
  String personDeleted(String name);

  /// No description provided for @editProfileDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile Details'**
  String get editProfileDetails;

  /// No description provided for @quickAddRelative.
  ///
  /// In en, this message translates to:
  /// **'Quick Add Relative'**
  String get quickAddRelative;

  /// No description provided for @quickAddRelation.
  ///
  /// In en, this message translates to:
  /// **'Add {relation}'**
  String quickAddRelation(String relation);

  /// No description provided for @profileInformation.
  ///
  /// In en, this message translates to:
  /// **'Profile Information'**
  String get profileInformation;

  /// No description provided for @parents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get parents;

  /// No description provided for @spouses.
  ///
  /// In en, this message translates to:
  /// **'Spouses'**
  String get spouses;

  /// No description provided for @children.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get children;

  /// No description provided for @siblings.
  ///
  /// In en, this message translates to:
  /// **'Siblings'**
  String get siblings;

  /// No description provided for @readOnlyRecordNote.
  ///
  /// In en, this message translates to:
  /// **'Only the member who added or claimed this record can edit it.'**
  String get readOnlyRecordNote;

  /// No description provided for @born.
  ///
  /// In en, this message translates to:
  /// **'Born'**
  String get born;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @birthplace.
  ///
  /// In en, this message translates to:
  /// **'Birthplace'**
  String get birthplace;

  /// No description provided for @marriageDate.
  ///
  /// In en, this message translates to:
  /// **'Marriage date'**
  String get marriageDate;

  /// No description provided for @married.
  ///
  /// In en, this message translates to:
  /// **'Married'**
  String get married;

  /// No description provided for @deathDate.
  ///
  /// In en, this message translates to:
  /// **'Death date'**
  String get deathDate;

  /// No description provided for @died.
  ///
  /// In en, this message translates to:
  /// **'Died'**
  String get died;

  /// No description provided for @currentPlace.
  ///
  /// In en, this message translates to:
  /// **'Current place'**
  String get currentPlace;

  /// No description provided for @livesIn.
  ///
  /// In en, this message translates to:
  /// **'Lives in'**
  String get livesIn;

  /// No description provided for @maidenName.
  ///
  /// In en, this message translates to:
  /// **'Maiden name'**
  String get maidenName;

  /// No description provided for @parentsVillage.
  ///
  /// In en, this message translates to:
  /// **'Parents\' village'**
  String get parentsVillage;

  /// No description provided for @spouseCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Spouse(s)'**
  String get spouseCountLabel;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @son.
  ///
  /// In en, this message translates to:
  /// **'Son'**
  String get son;

  /// No description provided for @daughter.
  ///
  /// In en, this message translates to:
  /// **'Daughter'**
  String get daughter;

  /// No description provided for @child.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get child;

  /// No description provided for @brother.
  ///
  /// In en, this message translates to:
  /// **'Brother'**
  String get brother;

  /// No description provided for @sister.
  ///
  /// In en, this message translates to:
  /// **'Sister'**
  String get sister;

  /// No description provided for @sibling.
  ///
  /// In en, this message translates to:
  /// **'Sibling'**
  String get sibling;

  /// No description provided for @spouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get spouse;

  /// No description provided for @father.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get father;

  /// No description provided for @mother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get mother;

  /// No description provided for @relativeDefault.
  ///
  /// In en, this message translates to:
  /// **'Relative'**
  String get relativeDefault;

  /// No description provided for @genderUnspecified.
  ///
  /// In en, this message translates to:
  /// **'Unspecified'**
  String get genderUnspecified;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @parentBiological.
  ///
  /// In en, this message translates to:
  /// **'Biological'**
  String get parentBiological;

  /// No description provided for @parentAdoptive.
  ///
  /// In en, this message translates to:
  /// **'Adoptive'**
  String get parentAdoptive;

  /// No description provided for @parentStep.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get parentStep;

  /// No description provided for @addRelativeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect a family member to your tree'**
  String get addRelativeSubtitle;

  /// No description provided for @relativeOf.
  ///
  /// In en, this message translates to:
  /// **'Relative of'**
  String get relativeOf;

  /// No description provided for @choosePersonError.
  ///
  /// In en, this message translates to:
  /// **'Choose a person.'**
  String get choosePersonError;

  /// No description provided for @selectRelationship.
  ///
  /// In en, this message translates to:
  /// **'Select relationship'**
  String get selectRelationship;

  /// No description provided for @missingParentWarning.
  ///
  /// In en, this message translates to:
  /// **'{name} has no parent recorded yet. Add a father or mother first so siblings share a parent link.'**
  String missingParentWarning(String name);

  /// No description provided for @thisPerson.
  ///
  /// In en, this message translates to:
  /// **'This person'**
  String get thisPerson;

  /// No description provided for @parentLinkType.
  ///
  /// In en, this message translates to:
  /// **'Parent link type'**
  String get parentLinkType;

  /// No description provided for @profileDetails.
  ///
  /// In en, this message translates to:
  /// **'Profile Details'**
  String get profileDetails;

  /// No description provided for @linkExistingMember.
  ///
  /// In en, this message translates to:
  /// **'Link someone already in the tree'**
  String get linkExistingMember;

  /// No description provided for @personLabel.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get personLabel;

  /// No description provided for @additionalVanshavaliDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional Vanshavali details'**
  String get additionalVanshavaliDetails;

  /// No description provided for @relativeSaved.
  ///
  /// In en, this message translates to:
  /// **'Relative saved.'**
  String get relativeSaved;

  /// No description provided for @possibleDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Possible duplicate'**
  String get possibleDuplicate;

  /// No description provided for @duplicateExistsMsg.
  ///
  /// In en, this message translates to:
  /// **'Your tree already has someone with this name.'**
  String get duplicateExistsMsg;

  /// No description provided for @useAction.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get useAction;

  /// No description provided for @createNewAnyway.
  ///
  /// In en, this message translates to:
  /// **'Create new anyway'**
  String get createNewAnyway;

  /// No description provided for @fullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full name *'**
  String get fullNameRequired;

  /// No description provided for @nameRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Name is required.'**
  String get nameRequiredError;

  /// No description provided for @clearField.
  ///
  /// In en, this message translates to:
  /// **'Clear {label}'**
  String clearField(String label);

  /// No description provided for @editPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit {name}'**
  String editPersonTitle(String name);

  /// No description provided for @changesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved.'**
  String get changesSaved;

  /// No description provided for @familyDetailsSaved.
  ///
  /// In en, this message translates to:
  /// **'Family details saved.'**
  String get familyDetailsSaved;

  /// No description provided for @vanshavaliTitleField.
  ///
  /// In en, this message translates to:
  /// **'Vanshavali title'**
  String get vanshavaliTitleField;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @taluka.
  ///
  /// In en, this message translates to:
  /// **'Taluka'**
  String get taluka;

  /// No description provided for @nativeVillageHelper.
  ///
  /// In en, this message translates to:
  /// **'Pick from the list or type another village'**
  String get nativeVillageHelper;

  /// No description provided for @joinRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Join requests'**
  String get joinRequestsTitle;

  /// No description provided for @noPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending requests.'**
  String get noPendingRequests;

  /// No description provided for @wantsToJoinTree.
  ///
  /// In en, this message translates to:
  /// **'Wants to join your tree as {name}'**
  String wantsToJoinTree(String name);

  /// No description provided for @wantsToClaimRecord.
  ///
  /// In en, this message translates to:
  /// **'Wants to claim the record of {name}'**
  String wantsToClaimRecord(String name);

  /// No description provided for @sentOnDate.
  ///
  /// In en, this message translates to:
  /// **'Sent {date}'**
  String sentOnDate(String date);

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @requestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected.'**
  String get requestRejected;

  /// No description provided for @requestApproved.
  ///
  /// In en, this message translates to:
  /// **'Request approved.'**
  String get requestApproved;

  /// No description provided for @waitingForApproval.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get waitingForApproval;

  /// No description provided for @vanshavaliSetup.
  ///
  /// In en, this message translates to:
  /// **'Vanshavali setup'**
  String get vanshavaliSetup;

  /// No description provided for @pendingApprovalMessage.
  ///
  /// In en, this message translates to:
  /// **'Your request to join the shared Vanshavali has been sent. No member names or tree data are visible until it is approved.'**
  String get pendingApprovalMessage;

  /// No description provided for @checkApprovalStatus.
  ///
  /// In en, this message translates to:
  /// **'Check approval status'**
  String get checkApprovalStatus;

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get aboutYou;

  /// No description provided for @identifyFamilyChain.
  ///
  /// In en, this message translates to:
  /// **'Identify your family chain'**
  String get identifyFamilyChain;

  /// No description provided for @identifyFamilyChainHint.
  ///
  /// In en, this message translates to:
  /// **'Your father\'s name or your date of birth lets us find you if a family member has already added you.'**
  String get identifyFamilyChainHint;

  /// No description provided for @fathersName.
  ///
  /// In en, this message translates to:
  /// **'Father\'s name'**
  String get fathersName;

  /// No description provided for @familyOrigin.
  ///
  /// In en, this message translates to:
  /// **'Family origin'**
  String get familyOrigin;

  /// No description provided for @isThisYou.
  ///
  /// In en, this message translates to:
  /// **'Is this you?'**
  String get isThisYou;

  /// No description provided for @matchingRecordsFound.
  ///
  /// In en, this message translates to:
  /// **'We found matching records in an existing Vanshavali. Confirm to send a join request.'**
  String get matchingRecordsFound;

  /// No description provided for @fatherValue.
  ///
  /// In en, this message translates to:
  /// **'Father: {name}'**
  String fatherValue(String name);

  /// No description provided for @kulValue.
  ///
  /// In en, this message translates to:
  /// **'Kul: {kul}'**
  String kulValue(String kul);

  /// No description provided for @gotraValue.
  ///
  /// In en, this message translates to:
  /// **'Gotra: {gotra}'**
  String gotraValue(String gotra);

  /// No description provided for @villageValue.
  ///
  /// In en, this message translates to:
  /// **'Village: {village}'**
  String villageValue(String village);

  /// No description provided for @yesThisIsMe.
  ///
  /// In en, this message translates to:
  /// **'Yes, this is me'**
  String get yesThisIsMe;

  /// No description provided for @searchByVillage.
  ///
  /// In en, this message translates to:
  /// **'Search by village'**
  String get searchByVillage;

  /// No description provided for @searchVanshavaliByVillage.
  ///
  /// In en, this message translates to:
  /// **'Search Vanshavali by village'**
  String get searchVanshavaliByVillage;

  /// No description provided for @matchingFamilies.
  ///
  /// In en, this message translates to:
  /// **'Matching families'**
  String get matchingFamilies;

  /// No description provided for @noMatchingVanshavali.
  ///
  /// In en, this message translates to:
  /// **'No matching Vanshavali found in this village or nearby.'**
  String get noMatchingVanshavali;

  /// No description provided for @nearbyFamilies.
  ///
  /// In en, this message translates to:
  /// **'No exact match. Families in nearby villages:'**
  String get nearbyFamilies;

  /// No description provided for @familyNamedKul.
  ///
  /// In en, this message translates to:
  /// **'{kul} family'**
  String familyNamedKul(String kul);

  /// No description provided for @generationsCount.
  ///
  /// In en, this message translates to:
  /// **'Generations: {count}'**
  String generationsCount(int count);

  /// No description provided for @requestToJoin.
  ///
  /// In en, this message translates to:
  /// **'Request to join'**
  String get requestToJoin;

  /// No description provided for @startNewVanshavali.
  ///
  /// In en, this message translates to:
  /// **'Start a new Vanshavali'**
  String get startNewVanshavali;

  /// No description provided for @originalNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Original name'**
  String get originalNameLabel;

  /// No description provided for @localizedSpellingLabel.
  ///
  /// In en, this message translates to:
  /// **'Spelling in {language}'**
  String localizedSpellingLabel(String language);

  /// No description provided for @editLocalizedSpelling.
  ///
  /// In en, this message translates to:
  /// **'Edit spelling in {language}'**
  String editLocalizedSpelling(String language);

  /// No description provided for @localizedSpellingHelper.
  ///
  /// In en, this message translates to:
  /// **'Auto-transliterated. Edit if your family prefers a different spelling.'**
  String get localizedSpellingHelper;

  /// No description provided for @resetToAuto.
  ///
  /// In en, this message translates to:
  /// **'Reset to auto'**
  String get resetToAuto;

  /// No description provided for @spellingSaved.
  ///
  /// In en, this message translates to:
  /// **'Regional spelling saved.'**
  String get spellingSaved;

  /// No description provided for @choosePdfFormat.
  ///
  /// In en, this message translates to:
  /// **'Choose Vanshavali PDF Format'**
  String get choosePdfFormat;

  /// No description provided for @pdfCardLayout.
  ///
  /// In en, this message translates to:
  /// **'Card Layout'**
  String get pdfCardLayout;

  /// No description provided for @pdfCardLayoutDesc.
  ///
  /// In en, this message translates to:
  /// **'Generation cards with family details'**
  String get pdfCardLayoutDesc;

  /// No description provided for @pdfLineByLine.
  ///
  /// In en, this message translates to:
  /// **'Line-by-Line'**
  String get pdfLineByLine;

  /// No description provided for @pdfLineByLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Classic chronological generation list'**
  String get pdfLineByLineDesc;

  /// No description provided for @pdfLetterhead.
  ///
  /// In en, this message translates to:
  /// **'Letterhead'**
  String get pdfLetterhead;

  /// No description provided for @pdfLetterheadDesc.
  ///
  /// In en, this message translates to:
  /// **'Formal family heritage record header'**
  String get pdfLetterheadDesc;

  /// No description provided for @pdfTreeDiagram.
  ///
  /// In en, this message translates to:
  /// **'Tree Diagram'**
  String get pdfTreeDiagram;

  /// No description provided for @pdfTreeDiagramDesc.
  ///
  /// In en, this message translates to:
  /// **'Visual ancestor hierarchy diagram'**
  String get pdfTreeDiagramDesc;

  /// No description provided for @previewPrintSavePdf.
  ///
  /// In en, this message translates to:
  /// **'Preview / Print / Save'**
  String get previewPrintSavePdf;

  /// No description provided for @sharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get sharePdf;

  /// No description provided for @printSaveVanshavaliTitle.
  ///
  /// In en, this message translates to:
  /// **'Print / Save Vanshavali'**
  String get printSaveVanshavaliTitle;

  /// No description provided for @choosePrintFormat.
  ///
  /// In en, this message translates to:
  /// **'Choose Print Format'**
  String get choosePrintFormat;

  /// No description provided for @choosePrintFormatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to generate your Vanshavali.'**
  String get choosePrintFormatSubtitle;

  /// No description provided for @printOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Print Options'**
  String get printOptionsTitle;

  /// No description provided for @colorModeColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get colorModeColor;

  /// No description provided for @colorModeBlackAndWhite.
  ///
  /// In en, this message translates to:
  /// **'Black & White'**
  String get colorModeBlackAndWhite;

  /// No description provided for @colorModeGrayscale.
  ///
  /// In en, this message translates to:
  /// **'Grayscale'**
  String get colorModeGrayscale;

  /// No description provided for @pdfCardPortraitTitle.
  ///
  /// In en, this message translates to:
  /// **'Card Layout (Portrait)'**
  String get pdfCardPortraitTitle;

  /// No description provided for @previewButton.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewButton;

  /// No description provided for @generatePdfButton.
  ///
  /// In en, this message translates to:
  /// **'Generate PDF'**
  String get generatePdfButton;

  /// No description provided for @savePdfAction.
  ///
  /// In en, this message translates to:
  /// **'Save PDF'**
  String get savePdfAction;

  /// No description provided for @printAction.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get printAction;

  /// No description provided for @shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAction;

  /// No description provided for @pdfSavedTo.
  ///
  /// In en, this message translates to:
  /// **'PDF saved to {path}'**
  String pdfSavedTo(String path);

  /// No description provided for @pageOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pageOfTotal(int page, int total);

  /// No description provided for @serialNoShort.
  ///
  /// In en, this message translates to:
  /// **'Sr. No.'**
  String get serialNoShort;

  /// No description provided for @tableRelationCol.
  ///
  /// In en, this message translates to:
  /// **'Relation'**
  String get tableRelationCol;

  /// No description provided for @occupationLabel.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get occupationLabel;

  /// No description provided for @uploadPhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Photo'**
  String get uploadPhoto;

  /// No description provided for @chooseFromGalleryOrCamera.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery or Camera'**
  String get chooseFromGalleryOrCamera;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get removePhoto;

  /// No description provided for @removePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove photo?'**
  String get removePhotoTitle;

  /// No description provided for @removePhotoBody.
  ///
  /// In en, this message translates to:
  /// **'This will remove the uploaded photograph and show initials instead.'**
  String get removePhotoBody;

  /// No description provided for @photoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Photo updated.'**
  String get photoUpdated;

  /// No description provided for @photoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Photo removed.'**
  String get photoRemoved;

  /// No description provided for @photoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Photo upload failed. Member details were saved—you can retry uploading the photo.'**
  String get photoUploadFailed;

  /// No description provided for @retryPhotoUpload.
  ///
  /// In en, this message translates to:
  /// **'Retry Photo Upload'**
  String get retryPhotoUpload;

  /// No description provided for @cropPhoto.
  ///
  /// In en, this message translates to:
  /// **'Crop Photo'**
  String get cropPhoto;

  /// No description provided for @saveMember.
  ///
  /// In en, this message translates to:
  /// **'Save Member'**
  String get saveMember;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get personalDetails;

  /// No description provided for @relationshipDetails.
  ///
  /// In en, this message translates to:
  /// **'Relationship Details'**
  String get relationshipDetails;

  /// No description provided for @photoPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the selected image.'**
  String get photoPickFailed;

  /// No description provided for @registerOtpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email with a 6-digit OTP and set your password.'**
  String get registerOtpSubtitle;

  /// No description provided for @fullNameExampleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rohan Rathod'**
  String get fullNameExampleHint;

  /// No description provided for @emailExampleHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailExampleHint;

  /// No description provided for @passwordMinCharsLabel.
  ///
  /// In en, this message translates to:
  /// **'Password (min 6 chars) *'**
  String get passwordMinCharsLabel;

  /// No description provided for @confirmPasswordRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password *'**
  String get confirmPasswordRequiredLabel;

  /// No description provided for @originLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Origin Location'**
  String get originLocationLabel;

  /// No description provided for @outsideIndiaCheckbox.
  ///
  /// In en, this message translates to:
  /// **'Outside India (enter manually)'**
  String get outsideIndiaCheckbox;

  /// No description provided for @stateLabel.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get stateLabel;

  /// No description provided for @regionDivisionLabel.
  ///
  /// In en, this message translates to:
  /// **'Region (Division)'**
  String get regionDivisionLabel;

  /// No description provided for @villageLabel.
  ///
  /// In en, this message translates to:
  /// **'Village'**
  String get villageLabel;

  /// No description provided for @selectParentFirst.
  ///
  /// In en, this message translates to:
  /// **'Select parent first'**
  String get selectParentFirst;

  /// No description provided for @searchStateHint.
  ///
  /// In en, this message translates to:
  /// **'Search state...'**
  String get searchStateHint;

  /// No description provided for @searchRegionHint.
  ///
  /// In en, this message translates to:
  /// **'Search region...'**
  String get searchRegionHint;

  /// No description provided for @searchDistrictHint.
  ///
  /// In en, this message translates to:
  /// **'Search district...'**
  String get searchDistrictHint;

  /// No description provided for @searchTalukaHint.
  ///
  /// In en, this message translates to:
  /// **'Search taluka...'**
  String get searchTalukaHint;

  /// No description provided for @searchVillageHint.
  ///
  /// In en, this message translates to:
  /// **'Search village...'**
  String get searchVillageHint;

  /// No description provided for @countryStateLabel.
  ///
  /// In en, this message translates to:
  /// **'Country / State'**
  String get countryStateLabel;

  /// No description provided for @countryStateHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. UK / California'**
  String get countryStateHint;

  /// No description provided for @regionCountyLabel.
  ///
  /// In en, this message translates to:
  /// **'Region / County'**
  String get regionCountyLabel;

  /// No description provided for @regionCountyHint.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get regionCountyHint;

  /// No description provided for @districtCityLabel.
  ///
  /// In en, this message translates to:
  /// **'District / City'**
  String get districtCityLabel;

  /// No description provided for @districtCityHint.
  ///
  /// In en, this message translates to:
  /// **'City or District'**
  String get districtCityHint;

  /// No description provided for @talukaBoroughLabel.
  ///
  /// In en, this message translates to:
  /// **'Taluka / Borough'**
  String get talukaBoroughLabel;

  /// No description provided for @talukaBoroughHint.
  ///
  /// In en, this message translates to:
  /// **'Taluka / Area'**
  String get talukaBoroughHint;

  /// No description provided for @townVillageLabel.
  ///
  /// In en, this message translates to:
  /// **'Town / Village'**
  String get townVillageLabel;

  /// No description provided for @townVillageHint.
  ///
  /// In en, this message translates to:
  /// **'Town or Village'**
  String get townVillageHint;

  /// No description provided for @similarNamesLabel.
  ///
  /// In en, this message translates to:
  /// **'Similar names'**
  String get similarNamesLabel;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found.'**
  String get noResultsFound;

  /// No description provided for @searchingLocations.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get searchingLocations;

  /// No description provided for @sendVerificationOtp.
  ///
  /// In en, this message translates to:
  /// **'Send Verification OTP'**
  String get sendVerificationOtp;

  /// No description provided for @sendingOtp.
  ///
  /// In en, this message translates to:
  /// **'Sending OTP...'**
  String get sendingOtp;

  /// No description provided for @otpSentNotice.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit OTP sent to {email}. Expires in 5 minutes.'**
  String otpSentNotice(String email);

  /// No description provided for @sixDigitOtpLabel.
  ///
  /// In en, this message translates to:
  /// **'6-Digit OTP'**
  String get sixDigitOtpLabel;

  /// No description provided for @verifyOtpAndCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP & Create Account'**
  String get verifyOtpAndCreateAccount;

  /// No description provided for @verifyingOtp.
  ///
  /// In en, this message translates to:
  /// **'Verifying...'**
  String get verifyingOtp;

  /// No description provided for @editDetailsOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Edit details / email'**
  String get editDetailsOrEmail;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @resendOtpInSeconds.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in {seconds}s'**
  String resendOtpInSeconds(int seconds);

  /// No description provided for @fullNameRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Full name is required.'**
  String get fullNameRequiredError;

  /// No description provided for @invalidOtpError.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit OTP.'**
  String get invalidOtpError;

  /// No description provided for @useLocationValue.
  ///
  /// In en, this message translates to:
  /// **'Use \"{value}\"'**
  String useLocationValue(String value);

  /// No description provided for @contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get contactNumber;

  /// No description provided for @currentAddress.
  ///
  /// In en, this message translates to:
  /// **'Current Address'**
  String get currentAddress;

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get notProvided;

  /// No description provided for @invalidContactNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid contact number (7–15 digits).'**
  String get invalidContactNumberError;

  /// No description provided for @callPersonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callPersonTooltip;

  /// No description provided for @dialerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone dialer on this device.'**
  String get dialerUnavailable;

  /// No description provided for @emailOrWhatsappLabel.
  ///
  /// In en, this message translates to:
  /// **'Email / WhatsApp Number *'**
  String get emailOrWhatsappLabel;

  /// No description provided for @emailOrWhatsappHint.
  ///
  /// In en, this message translates to:
  /// **'email or whatsapp number'**
  String get emailOrWhatsappHint;

  /// No description provided for @invalidContactOrEmailError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid Email or WhatsApp number.'**
  String get invalidContactOrEmailError;

  /// No description provided for @registerContactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your Email or WhatsApp number to receive a 6-digit OTP and set your password.'**
  String get registerContactSubtitle;

  /// No description provided for @loginOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit OTP sent to {target}.'**
  String loginOtpNotice(String target);

  /// No description provided for @verifyOtpAndSignIn.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP & Sign in'**
  String get verifyOtpAndSignIn;

  /// No description provided for @confirmServerSaveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to confirm saved contact details from the server. Please try again.'**
  String get confirmServerSaveError;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @fitAll.
  ///
  /// In en, this message translates to:
  /// **'Fit All'**
  String get fitAll;

  /// No description provided for @centerOnMe.
  ///
  /// In en, this message translates to:
  /// **'Center on Me'**
  String get centerOnMe;

  /// No description provided for @layoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get layoutLabel;

  /// No description provided for @filtersLabel.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersLabel;

  /// No description provided for @treeLayoutHierarchy.
  ///
  /// In en, this message translates to:
  /// **'Family Tree Diagram'**
  String get treeLayoutHierarchy;

  /// No description provided for @treeLayoutHierarchyDesc.
  ///
  /// In en, this message translates to:
  /// **'Interactive generation tree with zoom & branches'**
  String get treeLayoutHierarchyDesc;

  /// No description provided for @treeLayoutBranches.
  ///
  /// In en, this message translates to:
  /// **'Vertical Generation View'**
  String get treeLayoutBranches;

  /// No description provided for @treeLayoutBranchesDesc.
  ///
  /// In en, this message translates to:
  /// **'Stacked generation cards with branch lines'**
  String get treeLayoutBranchesDesc;

  /// No description provided for @chooseTreeLayoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Family Tree Layout'**
  String get chooseTreeLayoutTitle;

  /// No description provided for @chooseTreeLayoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View your family tree in different visual styles.'**
  String get chooseTreeLayoutSubtitle;

  /// No description provided for @layoutClassicTitle.
  ///
  /// In en, this message translates to:
  /// **'Classic Family Tree'**
  String get layoutClassicTitle;

  /// No description provided for @layoutClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'Traditional top-to-bottom view by generations.'**
  String get layoutClassicDesc;

  /// No description provided for @layoutHorizontalTitle.
  ///
  /// In en, this message translates to:
  /// **'Horizontal Family Tree'**
  String get layoutHorizontalTitle;

  /// No description provided for @layoutHorizontalDesc.
  ///
  /// In en, this message translates to:
  /// **'Generations flow from left to right.'**
  String get layoutHorizontalDesc;

  /// No description provided for @layoutRadialTitle.
  ///
  /// In en, this message translates to:
  /// **'Radial Family Tree'**
  String get layoutRadialTitle;

  /// No description provided for @layoutRadialDesc.
  ///
  /// In en, this message translates to:
  /// **'Selected person at the center with relations around.'**
  String get layoutRadialDesc;

  /// No description provided for @layoutCompactTitle.
  ///
  /// In en, this message translates to:
  /// **'Compact Hierarchy'**
  String get layoutCompactTitle;

  /// No description provided for @layoutCompactDesc.
  ///
  /// In en, this message translates to:
  /// **'Space-saving view with smaller cards for large families.'**
  String get layoutCompactDesc;

  /// No description provided for @layoutGenerationCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Generation Card Tree'**
  String get layoutGenerationCardTitle;

  /// No description provided for @layoutGenerationCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Clear, card-based tree with generation-wise members.'**
  String get layoutGenerationCardDesc;

  /// No description provided for @applyLayout.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyLayout;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFilters;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyFilters;

  /// No description provided for @relationshipsHeading.
  ///
  /// In en, this message translates to:
  /// **'Relationships'**
  String get relationshipsHeading;

  /// No description provided for @selfRelationLabel.
  ///
  /// In en, this message translates to:
  /// **'Self'**
  String get selfRelationLabel;

  /// No description provided for @searchFamilyMemberHint.
  ///
  /// In en, this message translates to:
  /// **'Search family member...'**
  String get searchFamilyMemberHint;

  /// No description provided for @searchMembersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchMembersTooltip;

  /// No description provided for @noFamilyMembersFound.
  ///
  /// In en, this message translates to:
  /// **'No family members found'**
  String get noFamilyMembersFound;

  /// No description provided for @allGenerations.
  ///
  /// In en, this message translates to:
  /// **'All Generations'**
  String get allGenerations;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Your VanshVaat account will be deleted permanently and you will be signed out. If you are the only member of your family tree, the tree and all its records are deleted too. If the tree has other members, its records stay in the tree. This cannot be undone.'**
  String get deleteAccountBody;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get accountDeleted;

  /// No description provided for @couldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open {address}'**
  String couldNotOpen(String address);

  /// No description provided for @printPdfButton.
  ///
  /// In en, this message translates to:
  /// **'Print PDF'**
  String get printPdfButton;

  /// No description provided for @editDetailsButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Details'**
  String get editDetailsButton;

  /// No description provided for @downloadPdfButton.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get downloadPdfButton;

  /// No description provided for @pdfShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not share the Vanshavali PDF.'**
  String get pdfShareFailed;

  /// No description provided for @pdfDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not download the Vanshavali PDF.'**
  String get pdfDownloadFailed;

  /// No description provided for @pdfOptionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'PDF format & preview'**
  String get pdfOptionsTooltip;

  /// No description provided for @printOptionsButton.
  ///
  /// In en, this message translates to:
  /// **'Print Options'**
  String get printOptionsButton;

  /// No description provided for @selectPrintOptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Print Option'**
  String get selectPrintOptionTitle;

  /// No description provided for @pdfFormatTreeGraph.
  ///
  /// In en, this message translates to:
  /// **'Family Tree (Graph)'**
  String get pdfFormatTreeGraph;

  /// No description provided for @pdfFormatTreeGraphDesc.
  ///
  /// In en, this message translates to:
  /// **'Visual tree diagram with parent, spouse and generation links.'**
  String get pdfFormatTreeGraphDesc;

  /// No description provided for @pdfFormatMemberList.
  ///
  /// In en, this message translates to:
  /// **'Member List (Detailed)'**
  String get pdfFormatMemberList;

  /// No description provided for @pdfFormatMemberListDesc.
  ///
  /// In en, this message translates to:
  /// **'Structured table with serial no., name, gender, birth and relations.'**
  String get pdfFormatMemberListDesc;

  /// No description provided for @pdfFormatGenerationReport.
  ///
  /// In en, this message translates to:
  /// **'Generation Wise Report'**
  String get pdfFormatGenerationReport;

  /// No description provided for @pdfFormatGenerationReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Separated generation sections with member counts and cards.'**
  String get pdfFormatGenerationReportDesc;

  /// No description provided for @pdfFormatFamilySummary.
  ///
  /// In en, this message translates to:
  /// **'Family Summary (Compact)'**
  String get pdfFormatFamilySummary;

  /// No description provided for @pdfFormatFamilySummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Compact overview of family details, generations and members.'**
  String get pdfFormatFamilySummaryDesc;

  /// No description provided for @pdfFormatCompleteVanshavali.
  ///
  /// In en, this message translates to:
  /// **'Complete Vanshavali (PDF)'**
  String get pdfFormatCompleteVanshavali;

  /// No description provided for @pdfFormatCompleteVanshavaliDesc.
  ///
  /// In en, this message translates to:
  /// **'Full family lineage across all generations and relationships.'**
  String get pdfFormatCompleteVanshavaliDesc;

  /// No description provided for @selectPrintFormatPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a print format and color mode below, then tap Download PDF or Preview & Print.'**
  String get selectPrintFormatPrompt;

  /// No description provided for @previewAndPrintButton.
  ///
  /// In en, this message translates to:
  /// **'Preview & Print'**
  String get previewAndPrintButton;

  /// No description provided for @continueAndSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Continue & Send OTP'**
  String get continueAndSendOtp;

  /// No description provided for @lifeStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Life Status'**
  String get lifeStatusLabel;

  /// No description provided for @aliveLabel.
  ///
  /// In en, this message translates to:
  /// **'Alive'**
  String get aliveLabel;

  /// No description provided for @deceasedLabel.
  ///
  /// In en, this message translates to:
  /// **'Deceased'**
  String get deceasedLabel;

  /// No description provided for @aliveCount.
  ///
  /// In en, this message translates to:
  /// **'Alive ({count})'**
  String aliveCount(int count);

  /// No description provided for @deceasedCount.
  ///
  /// In en, this message translates to:
  /// **'Deceased ({count})'**
  String deceasedCount(int count);

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageLabel;

  /// No description provided for @ageAtDeathLabel.
  ///
  /// In en, this message translates to:
  /// **'Age at death'**
  String get ageAtDeathLabel;

  /// No description provided for @yearsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Year} other{{count} Years}}'**
  String yearsCount(int count);

  /// No description provided for @lastKnownAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Known Address'**
  String get lastKnownAddressLabel;

  /// No description provided for @bornYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Born: {year}'**
  String bornYearLabel(int year);

  /// No description provided for @deathDateBeforeBirthError.
  ///
  /// In en, this message translates to:
  /// **'Death date cannot be earlier than birth date.'**
  String get deathDateBeforeBirthError;

  /// No description provided for @futureDeathDateError.
  ///
  /// In en, this message translates to:
  /// **'Death date cannot be in the future.'**
  String get futureDeathDateError;

  /// No description provided for @deathDateRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Enter a date of death or select Alive.'**
  String get deathDateRequiredError;

  /// No description provided for @viewAndTools.
  ///
  /// In en, this message translates to:
  /// **'View & Tools'**
  String get viewAndTools;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'as',
    'bn',
    'brx',
    'doi',
    'en',
    'gu',
    'hi',
    'kn',
    'kok',
    'ks',
    'mai',
    'ml',
    'mni',
    'mr',
    'ne',
    'or',
    'pa',
    'sa',
    'sat',
    'sd',
    'ta',
    'te',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'as':
      return AppLocalizationsAs();
    case 'bn':
      return AppLocalizationsBn();
    case 'brx':
      return AppLocalizationsBrx();
    case 'doi':
      return AppLocalizationsDoi();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'kok':
      return AppLocalizationsKok();
    case 'ks':
      return AppLocalizationsKs();
    case 'mai':
      return AppLocalizationsMai();
    case 'ml':
      return AppLocalizationsMl();
    case 'mni':
      return AppLocalizationsMni();
    case 'mr':
      return AppLocalizationsMr();
    case 'ne':
      return AppLocalizationsNe();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'sa':
      return AppLocalizationsSa();
    case 'sat':
      return AppLocalizationsSat();
    case 'sd':
      return AppLocalizationsSd();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
