import 'package:flutter/material.dart';

import '../services/settings_service.dart';

/// Provider pengelola tema aplikasi (Terang / Gelap / Sistem).
class ThemeProvider extends ChangeNotifier {
  ThemeProvider({required SettingsService settingsService})
      : _settings = settingsService;

  final SettingsService _settings;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  /// Memuat preferensi tema yang tersimpan di `shared_preferences`.
  Future<void> loadTheme() async {
    try {
      _themeMode = await _settings.getThemeMode();
      notifyListeners();
    } catch (_) {
      // Gunakan default sistem jika gagal membaca preferensi.
    }
  }

  /// Mengubah dan menyimpan mode tema baru.
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    try {
      await _settings.setThemeMode(mode);
    } catch (_) {
      // Abaikan kegagalan penyimpanan preferensi lokal.
    }
  }
}
