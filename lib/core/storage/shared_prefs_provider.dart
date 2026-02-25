import 'package:shared_preferences/shared_preferences.dart';
import '../constants/storage_keys.dart';

class SharedPrefsProvider {
  SharedPrefsProvider._();

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get hasSeenOnboarding =>
      _prefs?.getBool(StorageKeys.onboardingSeen) ?? false;

  static Future<void> setOnboardingSeen() async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setBool(StorageKeys.onboardingSeen, true);
  }
}
