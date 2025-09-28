import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _volumeKey = 'volume';
  static const String _vibrateKey = 'vibrate';

  static final SettingsService _instance = SettingsService._internal();
  factory SettingsService() => _instance;
  SettingsService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveSettings({
    required double volume,
    required bool vibrate,
  }) async {
    await _prefs?.setDouble(_volumeKey, volume);
    await _prefs?.setBool(_vibrateKey, vibrate);
  }

  Future<Map<String, dynamic>> loadSettings() async {
    return {
      'volume': _prefs?.getDouble(_volumeKey) ?? 0.5,
      'vibrate': _prefs?.getBool(_vibrateKey) ?? true,
    };
  }
}
