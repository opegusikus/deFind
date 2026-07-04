import 'package:shared_preferences/shared_preferences.dart';
import '../utils/country_names.dart';

// Bump these when the corresponding document changes - users who accepted an
// older version will be shown the terms screen again on next launch.
const int kTermsVersion = 1;
const int kPrivacyVersion = 1;

class UserPreferences {
  // Legacy keys (English country names). Kept for one-time migration only.
  static const _keyCurrentCountry = 'current_country';
  static const _keyHomeCountry = 'home_country';

  // Current keys store ISO 3166-1 alpha-2 codes (e.g. "JP", "UA").
  static const _keyCurrentIso = 'current_country_iso';
  static const _keyHomeIso = 'home_country_iso';

  static const _keyTermsVersion = 'terms_version';
  static const _keyPrivacyVersion = 'privacy_version';
  static const _keyLocale = 'locale';

  // Reverse map used during one-time migration from English name → ISO code.
  static final _englishToIso = {
    for (final e in kIsoToCountry.entries) e.value: e.key
  };

  static Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(_keyCurrentIso) && prefs.containsKey(_keyHomeIso)) {
      return true;
    }
    // Also accept legacy keys so existing users aren't re-onboarded.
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

  // Returns the ISO code (e.g. "JP"). Migrates legacy English-name storage
  // transparently on first access.
  static Future<String?> getCurrentCountry() async {
    final prefs = await SharedPreferences.getInstance();
    final iso = prefs.getString(_keyCurrentIso);
    if (iso != null) return iso;
    return _migrateCountry(prefs, _keyCurrentCountry, _keyCurrentIso);
  }

  static Future<String?> getHomeCountry() async {
    final prefs = await SharedPreferences.getInstance();
    final iso = prefs.getString(_keyHomeIso);
    if (iso != null) return iso;
    return _migrateCountry(prefs, _keyHomeCountry, _keyHomeIso);
  }

  static Future<String?> _migrateCountry(
    SharedPreferences prefs,
    String oldKey,
    String newKey,
  ) async {
    final english = prefs.getString(oldKey);
    if (english == null) return null;
    final iso = _englishToIso[english];
    if (iso != null) await prefs.setString(newKey, iso);
    return iso;
  }

  static Future<void> setCurrentCountry(String iso) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCurrentIso, iso);
  }

  static Future<void> setHomeCountry(String iso) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyHomeIso, iso);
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
