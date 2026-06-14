import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const _keyCurrentCountry = 'current_country';
  static const _keyHomeCountry = 'home_country';

  static Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_keyCurrentCountry) &&
        prefs.containsKey(_keyHomeCountry);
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
}
