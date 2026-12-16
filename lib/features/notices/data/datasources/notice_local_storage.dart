import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read flags locally so read state survives app restarts.
class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const _readFlagsKey = 'notice_101_read_flags_v1';
  final SharedPreferences _prefs;

  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(_readFlagsKey);
    if (raw == null || raw.isEmpty) return {};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return {};
      return decoded.map((key, value) => MapEntry(key, value == true));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveReadFlag(String id, bool isRead) async {
    final current = loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(_readFlagsKey, jsonEncode(current));
  }

  Future<void> saveManyReadFlags(Map<String, bool> updates) async {
    final current = loadReadOverrides()..addAll(updates);
    await _prefs.setString(_readFlagsKey, jsonEncode(current));
  }

  Future<void> clearAll() async {
    await _prefs.remove(_readFlagsKey);
  }
}
