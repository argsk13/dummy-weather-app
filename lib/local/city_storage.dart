import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/city/city.dart';

class CityStorage {
  CityStorage({required SharedPreferences prefs}) : _prefs = prefs;

  final SharedPreferences _prefs;
  static const _key = 'saved_cities';

  List<City> load() {
    final json = _prefs.getString(_key);
    if (json == null) return [];
    final list = jsonDecode(json) as List<dynamic>;
    return list
        .map((item) => City.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<City> cities) async {
    final json = jsonEncode(cities.map((c) => c.toJson()).toList());
    await _prefs.setString(_key, json);
  }
}
