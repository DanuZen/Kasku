import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Layanan penyimpanan preferensi pengguna menggunakan `shared_preferences`.
class SettingsService {
  static const String _themeModeKey = 'theme_mode';
  static const String _lastFilterCategoryKey = 'last_filter_category';
  static const String _lastFilterMonthKey = 'last_filter_month';

  Future<ThemeMode> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_themeModeKey);
    switch (raw) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_themeModeKey, value);
  }

  Future<String?> getLastFilterCategory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastFilterCategoryKey);
  }

  Future<void> setLastFilterCategory(String? categoryId) async {
    final prefs = await SharedPreferences.getInstance();
    if (categoryId == null || categoryId.isEmpty) {
      await prefs.remove(_lastFilterCategoryKey);
    } else {
      await prefs.setString(_lastFilterCategoryKey, categoryId);
    }
  }

  Future<String?> getLastFilterMonth() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastFilterMonthKey);
  }

  Future<void> setLastFilterMonth(String? monthKey) async {
    final prefs = await SharedPreferences.getInstance();
    if (monthKey == null || monthKey.isEmpty) {
      await prefs.remove(_lastFilterMonthKey);
    } else {
      await prefs.setString(_lastFilterMonthKey, monthKey);
    }
  }
}
