import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageHelper {
  static const favKey = 'favorites_v1';
  static const watchKey = 'watch_v1';

  static Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();

  static Future<List<int>> readIds(String key) async {
    final p = await _prefs();
    final s = p.getString(key);
    if (s == null) return [];
    return List<int>.from(jsonDecode(s));
  }

  static Future<void> writeIds(String key, List<int> ids) async {
    final p = await _prefs();
    await p.setString(key, jsonEncode(ids));
  }
}
