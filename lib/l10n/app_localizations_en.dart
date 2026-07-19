// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String homeTagline(String homeCountry) {
    return 'Scan any product and find its equivalent available in $homeCountry.';
  }

  @override
  String get homeCameraButton => 'Open Camera';

  @override
  String homeScansRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free scans remaining today',
      one: '1 free scan remaining today',
    );
    return '$_temp0';
  }

  @override
  String get homeNoScansRemaining => 'No free scans remaining today';

  @override
  String get homeCurrentLabel => 'Now';

  @override
  String get homeHomeLabel => 'Home';

  @override
  String get homeChangeButton => 'Change';

  @override
  String get homeResetScansButton => 'Reset scan limit';

  @override
  String get homeHistoryButton => 'History';

  @override
  String get historyEmpty => 'No scans yet';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingCancel => 'Cancel';

  @override
  String get onboardingTermsUpdatedTitle => 'Terms Updated';

  @override
  String get onboardingBeforeStartTitle => 'Before you start';

  @override
  String get onboardingTermsUpdatedBody =>
      'Our documents have been updated. Please review and accept them.';

  @override
  String get onboardingTermsBody =>
      'Please review the documents and accept them.';

  @override
  String get onboardingIAccept => 'I accept the ';

  @override
  String get onboardingTermsLink => 'Terms of Use';

  @override
  String get onboardingPrivacyLink => 'Privacy Policy';

  @override
  String get onboardingWhereAreYou => 'Where are you now?';

  @override
  String get onboardingLocationSubtitle =>
      'Tell us your current location - we\'ll try to detect it automatically.';

  @override
  String get onboardingCurrentCountry => 'Current country';

  @override
  String get onboardingDetectingLocation => 'Detecting location…';

  @override
  String get onboardingLocationError => 'Could not detect - enter manually';

  @override
  String get onboardingRetry => 'Retry';

  @override
  String get onboardingStartTyping => 'Start typing…';

  @override
  String get onboardingWhatsYourHome => 'Your home country?';

  @override
  String get onboardingHomeSubtitle =>
      'We\'ll find product analogs available there.';

  @override
  String get onboardingHomeCountry => 'Home';

  @override
  String get cameraPermissionRequired => 'Camera permission is required.';

  @override
  String get cameraNoCamerasFound => 'No cameras found on this device.';

  @override
  String get cameraError => 'Error';

  @override
  String cameraCouldNotAnalyze(String message) {
    return 'Could not analyze image.\n\n$message';
  }

  @override
  String get cameraCancel => 'Cancel';

  @override
  String get cameraRetry => 'Retry';

  @override
  String get cameraPickFromGallery => 'Pick from gallery';

  @override
  String get cameraQualityBlurry =>
      'Image is blurry. Hold the phone steady and retake.';

  @override
  String get cameraQualityTooDark =>
      'Not enough light. Move to a brighter spot.';

  @override
  String get cameraQualityTooBright =>
      'Too much light. Avoid direct sunlight or flash.';

  @override
  String get cameraRetakePhoto => 'Retake photo';

  @override
  String get cameraUseAnyway => 'Use anyway';

  @override
  String get resultNotAProduct =>
      'This doesn\'t look like a product. Try scanning a label or packaging.';

  @override
  String get resultTitle => 'Result';

  @override
  String get resultAnalyzing => 'Analyzing...';

  @override
  String get resultCouldNotAnalyze => 'Could not analyze image';

  @override
  String get resultRetry => 'Retry';

  @override
  String get resultFieldProduct => 'Product';

  @override
  String get resultFieldTranslated => 'Translated';

  @override
  String get resultFieldDescription => 'Description';

  @override
  String get resultFieldAnalog => 'Local Analog';

  @override
  String get resultFeedbackCorrect => 'Correct';

  @override
  String get resultFeedbackDontKnow => 'Don\'t know';

  @override
  String get resultFeedbackWrong => 'Wrong';

  @override
  String get resultFeedbackDisclosure =>
      'Your photo and this result are sent to deFind to help improve accuracy. Kept for 3 months.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLogout => 'Log out';

  @override
  String get settingsDeleteAccount => 'Delete Account';

  @override
  String get deleteAccountTitle => 'Delete Account';

  @override
  String get deleteAccountBody =>
      'This will permanently delete your account and all scan history. This action cannot be undone.';

  @override
  String get deleteAccountPasswordLabel => 'Password';

  @override
  String get deleteAccountConfirm => 'Delete';

  @override
  String get langEnglish => 'English';

  @override
  String get langUkrainian => 'Ukrainian';

  @override
  String get langJapanese => 'Japanese';

  @override
  String get langPortuguese => 'Portuguese';

  @override
  String get paywallTitle => 'Daily limit reached';

  @override
  String get paywallBody =>
      'You\'ve used all 3 free scans for today.\nCome back tomorrow for 3 more, or upgrade for unlimited scans.';

  @override
  String get paywallUpgradeButton => 'Upgrade - coming soon';

  @override
  String get paywallMaybeLater => 'Maybe later';

  @override
  String get signInEmailLabel => 'Email';

  @override
  String get signInPasswordLabel => 'Password';

  @override
  String get signInConfirmPasswordLabel => 'Confirm Password';

  @override
  String get signInForgotPassword => 'Forgot password?';

  @override
  String get signInButton => 'Sign In';

  @override
  String get signUpButton => 'Create Account';

  @override
  String get signInOr => 'or';

  @override
  String get signInWithGoogle => 'Continue with Google';

  @override
  String get signInNoAccount => 'Don\'t have an account? Sign up';

  @override
  String get signInHaveAccount => 'Already have an account? Sign in';

  @override
  String get signInResetPrompt =>
      'Enter your email and we\'ll send a reset link.';

  @override
  String get signInSendResetLink => 'Send Reset Link';

  @override
  String get signInBackToSignIn => 'Back to sign in';

  @override
  String get signInFillAllFields => 'Please fill in all fields.';

  @override
  String get signInPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String get signInPasswordTooShort =>
      'Password must be at least 6 characters.';

  @override
  String get signInSomethingWentWrong =>
      'Something went wrong. Please try again.';

  @override
  String get signInEnterEmail => 'Enter your email address.';

  @override
  String get signInResetSent => 'Reset link sent - check your inbox.';

  @override
  String get signInGoogleFailed => 'Google sign-in failed. Please try again.';

  @override
  String get authErrorUserNotFound => 'No account found for this email.';

  @override
  String get authErrorWrongPassword => 'Incorrect password.';

  @override
  String get authErrorInvalidCredential => 'Incorrect email or password.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'An account already exists for this email.';

  @override
  String get authErrorWeakPassword => 'Password must be at least 6 characters.';

  @override
  String get authErrorInvalidEmail => 'Please enter a valid email address.';

  @override
  String get authErrorTooManyRequests => 'Too many attempts. Try again later.';

  @override
  String get authErrorNetworkFailed => 'Check your internet connection.';

  @override
  String get authErrorUnknown => 'Something went wrong. Please try again.';

  @override
  String get countryAF => 'Afghanistan';

  @override
  String get countryAL => 'Albania';

  @override
  String get countryDZ => 'Algeria';

  @override
  String get countryAR => 'Argentina';

  @override
  String get countryAM => 'Armenia';

  @override
  String get countryAU => 'Australia';

  @override
  String get countryAT => 'Austria';

  @override
  String get countryAZ => 'Azerbaijan';

  @override
  String get countryBY => 'Belarus';

  @override
  String get countryBE => 'Belgium';

  @override
  String get countryBO => 'Bolivia';

  @override
  String get countryBA => 'Bosnia and Herzegovina';

  @override
  String get countryBR => 'Brazil';

  @override
  String get countryBG => 'Bulgaria';

  @override
  String get countryCA => 'Canada';

  @override
  String get countryCL => 'Chile';

  @override
  String get countryCN => 'China';

  @override
  String get countryCO => 'Colombia';

  @override
  String get countryHR => 'Croatia';

  @override
  String get countryCZ => 'Czech Republic';

  @override
  String get countryDK => 'Denmark';

  @override
  String get countryEC => 'Ecuador';

  @override
  String get countryEG => 'Egypt';

  @override
  String get countryEE => 'Estonia';

  @override
  String get countryET => 'Ethiopia';

  @override
  String get countryFI => 'Finland';

  @override
  String get countryFR => 'France';

  @override
  String get countryGE => 'Georgia';

  @override
  String get countryDE => 'Germany';

  @override
  String get countryGH => 'Ghana';

  @override
  String get countryGR => 'Greece';

  @override
  String get countryHU => 'Hungary';

  @override
  String get countryIN => 'India';

  @override
  String get countryID => 'Indonesia';

  @override
  String get countryIR => 'Iran';

  @override
  String get countryIQ => 'Iraq';

  @override
  String get countryIE => 'Ireland';

  @override
  String get countryIL => 'Israel';

  @override
  String get countryIT => 'Italy';

  @override
  String get countryJP => 'Japan';

  @override
  String get countryJO => 'Jordan';

  @override
  String get countryKZ => 'Kazakhstan';

  @override
  String get countryKE => 'Kenya';

  @override
  String get countryLV => 'Latvia';

  @override
  String get countryLT => 'Lithuania';

  @override
  String get countryLU => 'Luxembourg';

  @override
  String get countryMY => 'Malaysia';

  @override
  String get countryMX => 'Mexico';

  @override
  String get countryMD => 'Moldova';

  @override
  String get countryMA => 'Morocco';

  @override
  String get countryNL => 'Netherlands';

  @override
  String get countryNZ => 'New Zealand';

  @override
  String get countryNG => 'Nigeria';

  @override
  String get countryNO => 'Norway';

  @override
  String get countryPK => 'Pakistan';

  @override
  String get countryPE => 'Peru';

  @override
  String get countryPH => 'Philippines';

  @override
  String get countryPL => 'Poland';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryRO => 'Romania';

  @override
  String get countryRU => 'Russia';

  @override
  String get countrySA => 'Saudi Arabia';

  @override
  String get countryRS => 'Serbia';

  @override
  String get countrySG => 'Singapore';

  @override
  String get countrySK => 'Slovakia';

  @override
  String get countrySI => 'Slovenia';

  @override
  String get countryZA => 'South Africa';

  @override
  String get countryKR => 'South Korea';

  @override
  String get countryES => 'Spain';

  @override
  String get countrySE => 'Sweden';

  @override
  String get countryCH => 'Switzerland';

  @override
  String get countryTW => 'Taiwan';

  @override
  String get countryTH => 'Thailand';

  @override
  String get countryTR => 'Turkey';

  @override
  String get countryUA => 'Ukraine';

  @override
  String get countryAE => 'United Arab Emirates';

  @override
  String get countryGB => 'United Kingdom';

  @override
  String get countryUS => 'United States';

  @override
  String get countryUZ => 'Uzbekistan';

  @override
  String get countryVE => 'Venezuela';

  @override
  String get countryVN => 'Vietnam';
}
