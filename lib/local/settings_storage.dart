import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/settings/settings.dart';

class SettingsStorage {
  SettingsStorage({required SharedPreferences prefs}) : _prefs = prefs;

  final SharedPreferences _prefs;
  static const _key = 'app_settings';

  Settings load() {
    final json = _prefs.getString(_key);
    if (json == null) return const Settings();
    return Settings.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }

  Future<void> save(Settings settings) async {
    await _prefs.setString(_key, jsonEncode(settings.toJson()));
  }
}
