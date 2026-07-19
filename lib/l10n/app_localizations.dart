import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_uk.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('ja'),
    Locale('pt'),
    Locale('uk'),
  ];

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'Scan any product and find its equivalent available in {homeCountry}.'**
  String homeTagline(String homeCountry);

  /// No description provided for @homeCameraButton.
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get homeCameraButton;

  /// No description provided for @homeScansRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free scan remaining today} other{{count} free scans remaining today}}'**
  String homeScansRemaining(int count);

  /// No description provided for @homeNoScansRemaining.
  ///
  /// In en, this message translates to:
  /// **'No free scans remaining today'**
  String get homeNoScansRemaining;

  /// No description provided for @homeCurrentLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get homeCurrentLabel;

  /// No description provided for @homeHomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeHomeLabel;

  /// No description provided for @homeChangeButton.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get homeChangeButton;

  /// No description provided for @homeResetScansButton.
  ///
  /// In en, this message translates to:
  /// **'Reset scan limit'**
  String get homeResetScansButton;

  /// No description provided for @homeHistoryButton.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get homeHistoryButton;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No scans yet'**
  String get historyEmpty;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get onboardingCancel;

  /// No description provided for @onboardingTermsUpdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms Updated'**
  String get onboardingTermsUpdatedTitle;

  /// No description provided for @onboardingBeforeStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get onboardingBeforeStartTitle;

  /// No description provided for @onboardingTermsUpdatedBody.
  ///
  /// In en, this message translates to:
  /// **'Our documents have been updated. Please review and accept them.'**
  String get onboardingTermsUpdatedBody;

  /// No description provided for @onboardingTermsBody.
  ///
  /// In en, this message translates to:
  /// **'Please review the documents and accept them.'**
  String get onboardingTermsBody;

  /// No description provided for @onboardingIAccept.
  ///
  /// In en, this message translates to:
  /// **'I accept the '**
  String get onboardingIAccept;

  /// No description provided for @onboardingTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get onboardingTermsLink;

  /// No description provided for @onboardingPrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get onboardingPrivacyLink;

  /// No description provided for @onboardingWhereAreYou.
  ///
  /// In en, this message translates to:
  /// **'Where are you now?'**
  String get onboardingWhereAreYou;

  /// No description provided for @onboardingLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us your current location - we\'ll try to detect it automatically.'**
  String get onboardingLocationSubtitle;

  /// No description provided for @onboardingCurrentCountry.
  ///
  /// In en, this message translates to:
  /// **'Current country'**
  String get onboardingCurrentCountry;

  /// No description provided for @onboardingDetectingLocation.
  ///
  /// In en, this message translates to:
  /// **'Detecting location…'**
  String get onboardingDetectingLocation;

  /// No description provided for @onboardingLocationError.
  ///
  /// In en, this message translates to:
  /// **'Could not detect - enter manually'**
  String get onboardingLocationError;

  /// No description provided for @onboardingRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get onboardingRetry;

  /// No description provided for @onboardingStartTyping.
  ///
  /// In en, this message translates to:
  /// **'Start typing…'**
  String get onboardingStartTyping;

  /// No description provided for @onboardingWhatsYourHome.
  ///
  /// In en, this message translates to:
  /// **'Your home country?'**
  String get onboardingWhatsYourHome;

  /// No description provided for @onboardingHomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll find product analogs available there.'**
  String get onboardingHomeSubtitle;

  /// No description provided for @onboardingHomeCountry.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get onboardingHomeCountry;

  /// No description provided for @cameraPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is required.'**
  String get cameraPermissionRequired;

  /// No description provided for @cameraNoCamerasFound.
  ///
  /// In en, this message translates to:
  /// **'No cameras found on this device.'**
  String get cameraNoCamerasFound;

  /// No description provided for @cameraError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get cameraError;

  /// No description provided for @cameraCouldNotAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Could not analyze image.\n\n{message}'**
  String cameraCouldNotAnalyze(String message);

  /// No description provided for @cameraCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cameraCancel;

  /// No description provided for @cameraRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get cameraRetry;

  /// No description provided for @cameraPickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Pick from gallery'**
  String get cameraPickFromGallery;

  /// No description provided for @cameraQualityBlurry.
  ///
  /// In en, this message translates to:
  /// **'Image is blurry. Hold the phone steady and retake.'**
  String get cameraQualityBlurry;

  /// No description provided for @cameraQualityTooDark.
  ///
  /// In en, this message translates to:
  /// **'Not enough light. Move to a brighter spot.'**
  String get cameraQualityTooDark;

  /// No description provided for @cameraQualityTooBright.
  ///
  /// In en, this message translates to:
  /// **'Too much light. Avoid direct sunlight or flash.'**
  String get cameraQualityTooBright;

  /// No description provided for @cameraRetakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get cameraRetakePhoto;

  /// No description provided for @cameraUseAnyway.
  ///
  /// In en, this message translates to:
  /// **'Use anyway'**
  String get cameraUseAnyway;

  /// No description provided for @resultNotAProduct.
  ///
  /// In en, this message translates to:
  /// **'This doesn\'t look like a product. Try scanning a label or packaging.'**
  String get resultNotAProduct;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultTitle;

  /// No description provided for @resultAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing...'**
  String get resultAnalyzing;

  /// No description provided for @resultCouldNotAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Could not analyze image'**
  String get resultCouldNotAnalyze;

  /// No description provided for @resultRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get resultRetry;

  /// No description provided for @resultFieldProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get resultFieldProduct;

  /// No description provided for @resultFieldTranslated.
  ///
  /// In en, this message translates to:
  /// **'Translated'**
  String get resultFieldTranslated;

  /// No description provided for @resultFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get resultFieldDescription;

  /// No description provided for @resultFieldAnalog.
  ///
  /// In en, this message translates to:
  /// **'Local Analog'**
  String get resultFieldAnalog;

  /// No description provided for @resultFeedbackCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get resultFeedbackCorrect;

  /// No description provided for @resultFeedbackDontKnow.
  ///
  /// In en, this message translates to:
  /// **'Don\'t know'**
  String get resultFeedbackDontKnow;

  /// No description provided for @resultFeedbackWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get resultFeedbackWrong;

  /// No description provided for @resultFeedbackDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Your photo and this result are sent to deFind to help improve accuracy. Kept for 3 months.'**
  String get resultFeedbackDisclosure;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settingsLogout;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get settingsDeleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your account and all scan history. This action cannot be undone.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get deleteAccountPasswordLabel;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAccountConfirm;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langUkrainian.
  ///
  /// In en, this message translates to:
  /// **'Ukrainian'**
  String get langUkrainian;

  /// No description provided for @langJapanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get langJapanese;

  /// No description provided for @langPortuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get langPortuguese;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily limit reached'**
  String get paywallTitle;

  /// No description provided for @paywallBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used all 3 free scans for today.\nCome back tomorrow for 3 more, or upgrade for unlimited scans.'**
  String get paywallBody;

  /// No description provided for @paywallUpgradeButton.
  ///
  /// In en, this message translates to:
  /// **'Upgrade - coming soon'**
  String get paywallUpgradeButton;

  /// No description provided for @paywallMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get paywallMaybeLater;

  /// No description provided for @signInEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signInEmailLabel;

  /// No description provided for @signInPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signInPasswordLabel;

  /// No description provided for @signInConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get signInConfirmPasswordLabel;

  /// No description provided for @signInForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get signInForgotPassword;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInButton;

  /// No description provided for @signUpButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signUpButton;

  /// No description provided for @signInOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get signInOr;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign up'**
  String get signInNoAccount;

  /// No description provided for @signInHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get signInHaveAccount;

  /// No description provided for @signInResetPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send a reset link.'**
  String get signInResetPrompt;

  /// No description provided for @signInSendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get signInSendResetLink;

  /// No description provided for @signInBackToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get signInBackToSignIn;

  /// No description provided for @signInFillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get signInFillAllFields;

  /// No description provided for @signInPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get signInPasswordsDoNotMatch;

  /// No description provided for @signInPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get signInPasswordTooShort;

  /// No description provided for @signInSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get signInSomethingWentWrong;

  /// No description provided for @signInEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address.'**
  String get signInEnterEmail;

  /// No description provided for @signInResetSent.
  ///
  /// In en, this message translates to:
  /// **'Reset link sent - check your inbox.'**
  String get signInResetSent;

  /// No description provided for @signInGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get signInGoogleFailed;

  /// No description provided for @authErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account found for this email.'**
  String get authErrorUserNotFound;

  /// No description provided for @authErrorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get authErrorWrongPassword;

  /// No description provided for @authErrorInvalidCredential.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authErrorInvalidCredential;

  /// No description provided for @authErrorEmailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for this email.'**
  String get authErrorEmailAlreadyInUse;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorNetworkFailed.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection.'**
  String get authErrorNetworkFailed;

  /// No description provided for @authErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorUnknown;

  /// No description provided for @countryAF.
  ///
  /// In en, this message translates to:
  /// **'Afghanistan'**
  String get countryAF;

  /// No description provided for @countryAL.
  ///
  /// In en, this message translates to:
  /// **'Albania'**
  String get countryAL;

  /// No description provided for @countryDZ.
  ///
  /// In en, this message translates to:
  /// **'Algeria'**
  String get countryDZ;

  /// No description provided for @countryAR.
  ///
  /// In en, this message translates to:
  /// **'Argentina'**
  String get countryAR;

  /// No description provided for @countryAM.
  ///
  /// In en, this message translates to:
  /// **'Armenia'**
  String get countryAM;

  /// No description provided for @countryAU.
  ///
  /// In en, this message translates to:
  /// **'Australia'**
  String get countryAU;

  /// No description provided for @countryAT.
  ///
  /// In en, this message translates to:
  /// **'Austria'**
  String get countryAT;

  /// No description provided for @countryAZ.
  ///
  /// In en, this message translates to:
  /// **'Azerbaijan'**
  String get countryAZ;

  /// No description provided for @countryBY.
  ///
  /// In en, this message translates to:
  /// **'Belarus'**
  String get countryBY;

  /// No description provided for @countryBE.
  ///
  /// In en, this message translates to:
  /// **'Belgium'**
  String get countryBE;

  /// No description provided for @countryBO.
  ///
  /// In en, this message translates to:
  /// **'Bolivia'**
  String get countryBO;

  /// No description provided for @countryBA.
  ///
  /// In en, this message translates to:
  /// **'Bosnia and Herzegovina'**
  String get countryBA;

  /// No description provided for @countryBR.
  ///
  /// In en, this message translates to:
  /// **'Brazil'**
  String get countryBR;

  /// No description provided for @countryBG.
  ///
  /// In en, this message translates to:
  /// **'Bulgaria'**
  String get countryBG;

  /// No description provided for @countryCA.
  ///
  /// In en, this message translates to:
  /// **'Canada'**
  String get countryCA;

  /// No description provided for @countryCL.
  ///
  /// In en, this message translates to:
  /// **'Chile'**
  String get countryCL;

  /// No description provided for @countryCN.
  ///
  /// In en, this message translates to:
  /// **'China'**
  String get countryCN;

  /// No description provided for @countryCO.
  ///
  /// In en, this message translates to:
  /// **'Colombia'**
  String get countryCO;

  /// No description provided for @countryHR.
  ///
  /// In en, this message translates to:
  /// **'Croatia'**
  String get countryHR;

  /// No description provided for @countryCZ.
  ///
  /// In en, this message translates to:
  /// **'Czech Republic'**
  String get countryCZ;

  /// No description provided for @countryDK.
  ///
  /// In en, this message translates to:
  /// **'Denmark'**
  String get countryDK;

  /// No description provided for @countryEC.
  ///
  /// In en, this message translates to:
  /// **'Ecuador'**
  String get countryEC;

  /// No description provided for @countryEG.
  ///
  /// In en, this message translates to:
  /// **'Egypt'**
  String get countryEG;

  /// No description provided for @countryEE.
  ///
  /// In en, this message translates to:
  /// **'Estonia'**
  String get countryEE;

  /// No description provided for @countryET.
  ///
  /// In en, this message translates to:
  /// **'Ethiopia'**
  String get countryET;

  /// No description provided for @countryFI.
  ///
  /// In en, this message translates to:
  /// **'Finland'**
  String get countryFI;

  /// No description provided for @countryFR.
  ///
  /// In en, this message translates to:
  /// **'France'**
  String get countryFR;

  /// No description provided for @countryGE.
  ///
  /// In en, this message translates to:
  /// **'Georgia'**
  String get countryGE;

  /// No description provided for @countryDE.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get countryDE;

  /// No description provided for @countryGH.
  ///
  /// In en, this message translates to:
  /// **'Ghana'**
  String get countryGH;

  /// No description provided for @countryGR.
  ///
  /// In en, this message translates to:
  /// **'Greece'**
  String get countryGR;

  /// No description provided for @countryHU.
  ///
  /// In en, this message translates to:
  /// **'Hungary'**
  String get countryHU;

  /// No description provided for @countryIN.
  ///
  /// In en, this message translates to:
  /// **'India'**
  String get countryIN;

  /// No description provided for @countryID.
  ///
  /// In en, this message translates to:
  /// **'Indonesia'**
  String get countryID;

  /// No description provided for @countryIR.
  ///
  /// In en, this message translates to:
  /// **'Iran'**
  String get countryIR;

  /// No description provided for @countryIQ.
  ///
  /// In en, this message translates to:
  /// **'Iraq'**
  String get countryIQ;

  /// No description provided for @countryIE.
  ///
  /// In en, this message translates to:
  /// **'Ireland'**
  String get countryIE;

  /// No description provided for @countryIL.
  ///
  /// In en, this message translates to:
  /// **'Israel'**
  String get countryIL;

  /// No description provided for @countryIT.
  ///
  /// In en, this message translates to:
  /// **'Italy'**
  String get countryIT;

  /// No description provided for @countryJP.
  ///
  /// In en, this message translates to:
  /// **'Japan'**
  String get countryJP;

  /// No description provided for @countryJO.
  ///
  /// In en, this message translates to:
  /// **'Jordan'**
  String get countryJO;

  /// No description provided for @countryKZ.
  ///
  /// In en, this message translates to:
  /// **'Kazakhstan'**
  String get countryKZ;

  /// No description provided for @countryKE.
  ///
  /// In en, this message translates to:
  /// **'Kenya'**
  String get countryKE;

  /// No description provided for @countryLV.
  ///
  /// In en, this message translates to:
  /// **'Latvia'**
  String get countryLV;

  /// No description provided for @countryLT.
  ///
  /// In en, this message translates to:
  /// **'Lithuania'**
  String get countryLT;

  /// No description provided for @countryLU.
  ///
  /// In en, this message translates to:
  /// **'Luxembourg'**
  String get countryLU;

  /// No description provided for @countryMY.
  ///
  /// In en, this message translates to:
  /// **'Malaysia'**
  String get countryMY;

  /// No description provided for @countryMX.
  ///
  /// In en, this message translates to:
  /// **'Mexico'**
  String get countryMX;

  /// No description provided for @countryMD.
  ///
  /// In en, this message translates to:
  /// **'Moldova'**
  String get countryMD;

  /// No description provided for @countryMA.
  ///
  /// In en, this message translates to:
  /// **'Morocco'**
  String get countryMA;

  /// No description provided for @countryNL.
  ///
  /// In en, this message translates to:
  /// **'Netherlands'**
  String get countryNL;

  /// No description provided for @countryNZ.
  ///
  /// In en, this message translates to:
  /// **'New Zealand'**
  String get countryNZ;

  /// No description provided for @countryNG.
  ///
  /// In en, this message translates to:
  /// **'Nigeria'**
  String get countryNG;

  /// No description provided for @countryNO.
  ///
  /// In en, this message translates to:
  /// **'Norway'**
  String get countryNO;

  /// No description provided for @countryPK.
  ///
  /// In en, this message translates to:
  /// **'Pakistan'**
  String get countryPK;

  /// No description provided for @countryPE.
  ///
  /// In en, this message translates to:
  /// **'Peru'**
  String get countryPE;

  /// No description provided for @countryPH.
  ///
  /// In en, this message translates to:
  /// **'Philippines'**
  String get countryPH;

  /// No description provided for @countryPL.
  ///
  /// In en, this message translates to:
  /// **'Poland'**
  String get countryPL;

  /// No description provided for @countryPT.
  ///
  /// In en, this message translates to:
  /// **'Portugal'**
  String get countryPT;

  /// No description provided for @countryRO.
  ///
  /// In en, this message translates to:
  /// **'Romania'**
  String get countryRO;

  /// No description provided for @countryRU.
  ///
  /// In en, this message translates to:
  /// **'Russia'**
  String get countryRU;

  /// No description provided for @countrySA.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get countrySA;

  /// No description provided for @countryRS.
  ///
  /// In en, this message translates to:
  /// **'Serbia'**
  String get countryRS;

  /// No description provided for @countrySG.
  ///
  /// In en, this message translates to:
  /// **'Singapore'**
  String get countrySG;

  /// No description provided for @countrySK.
  ///
  /// In en, this message translates to:
  /// **'Slovakia'**
  String get countrySK;

  /// No description provided for @countrySI.
  ///
  /// In en, this message translates to:
  /// **'Slovenia'**
  String get countrySI;

  /// No description provided for @countryZA.
  ///
  /// In en, this message translates to:
  /// **'South Africa'**
  String get countryZA;

  /// No description provided for @countryKR.
  ///
  /// In en, this message translates to:
  /// **'South Korea'**
  String get countryKR;

  /// No description provided for @countryES.
  ///
  /// In en, this message translates to:
  /// **'Spain'**
  String get countryES;

  /// No description provided for @countrySE.
  ///
  /// In en, this message translates to:
  /// **'Sweden'**
  String get countrySE;

  /// No description provided for @countryCH.
  ///
  /// In en, this message translates to:
  /// **'Switzerland'**
  String get countryCH;

  /// No description provided for @countryTW.
  ///
  /// In en, this message translates to:
  /// **'Taiwan'**
  String get countryTW;

  /// No description provided for @countryTH.
  ///
  /// In en, this message translates to:
  /// **'Thailand'**
  String get countryTH;

  /// No description provided for @countryTR.
  ///
  /// In en, this message translates to:
  /// **'Turkey'**
  String get countryTR;

  /// No description provided for @countryUA.
  ///
  /// In en, this message translates to:
  /// **'Ukraine'**
  String get countryUA;

  /// No description provided for @countryAE.
  ///
  /// In en, this message translates to:
  /// **'United Arab Emirates'**
  String get countryAE;

  /// No description provided for @countryGB.
  ///
  /// In en, this message translates to:
  /// **'United Kingdom'**
  String get countryGB;

  /// No description provided for @countryUS.
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get countryUS;

  /// No description provided for @countryUZ.
  ///
  /// In en, this message translates to:
  /// **'Uzbekistan'**
  String get countryUZ;

  /// No description provided for @countryVE.
  ///
  /// In en, this message translates to:
  /// **'Venezuela'**
  String get countryVE;

  /// No description provided for @countryVN.
  ///
  /// In en, this message translates to:
  /// **'Vietnam'**
  String get countryVN;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'pt', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
