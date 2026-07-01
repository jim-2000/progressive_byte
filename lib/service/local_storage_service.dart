import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:progressive_byte/service/local_storage_key.dart';

class LocalStorageService {
  static const String _settingsBoxName = 'settings';
  late final Box _box;

  Future<void> init() async {
    _box = await Hive.openBox(_settingsBoxName);
  }

  Box get box => _box;

  static const String _key = 'theme_mode';
  ThemeMode getThemeMode() {
    final stored = _box.get(_key);
    if (stored == ThemeMode.dark.index) return ThemeMode.dark;
    return ThemeMode.light;
  }

  Future<void> saveThemeMode(ThemeMode mode) => _box.put(_key, mode.index);

  //
  Future<void> setString(String key, String value) => _box.put(key, value);

  String? getString(String key) => _box.get(key) as String?;

  Future<void> remove(String key) => _box.delete(key);
  //
  String getToken() {
    return _box.get(LocalStorageKey.accessToken) as String? ?? '';
  }
}
