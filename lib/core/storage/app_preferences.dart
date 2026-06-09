import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  const AppPreferences(this._preferences);

  factory AppPreferences.create() {
    return AppPreferences(SharedPreferencesAsync());
  }

  final SharedPreferencesAsync _preferences;

  Future<bool> getBool(String key, {bool defaultValue = false}) async {
    return await _preferences.getBool(key) ?? defaultValue;
  }

  Future<void> setBool(String key, bool value) {
    return _preferences.setBool(key, value);
  }
}
