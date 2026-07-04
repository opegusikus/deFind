import 'package:shared_preferences/shared_preferences.dart';

// Bump these when the corresponding document changes - users who accepted an
// older version will be shown the terms screen again on next launch.
const int kTermsVersion = 1;
const int kPrivacyVersion = 1;

class UserPreferences {
  static const _keyCurrentCountry = 'current_country';
  static const _keyHomeCountry = 'home_country';
  static const _keyTermsVersion = 'terms_version';
  static const _keyPrivacyVersion = 'privacy_version';
  static const _keyLocale = 'locale';

  static Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_keyCurrentCountry) &&
        prefs.containsKey(_keyHomeCountry);
  }

  static Future<bool> isTermsAccepted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyTermsVersion) == kTermsVersion &&
        prefs.getInt(_keyPrivacyVersion) == kPrivacyVersion;
  }

  static Future<void> setTermsAccepted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTermsVersion, kTermsVersion);
    await prefs.setInt(_keyPrivacyVersion, kPrivacyVersion);
  }

  static Future<String?> getCurrentCountry() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCurrentCountry);
  }

  static Future<String?> getHomeCountry() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyHomeCountry);
  }

  static Future<void> setCurrentCountry(String country) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCurrentCountry, country);
  }

  static Future<void> setHomeCountry(String country) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyHomeCountry, country);
  }

  static Future<String?> getLocale() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLocale);
  }

  static Future<void> setLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLocale, languageCode);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
