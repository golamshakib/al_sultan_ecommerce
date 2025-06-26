import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class ThemePreferences {
  static const _keyTheme = 'themeMode';
  static bool _theme = false;

  // Initialize the theme value from SharedPreferences
  static Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _theme =
        prefs.getBool(_keyTheme) ?? false; // Default to light mode if not found
  }

  // Save the theme mode (true for dark mode, false for light mode)
  static Future<void> saveThemeMode(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_keyTheme, isDarkMode);
    _theme = isDarkMode;
    log("theme: saved theme$_theme");
  }

  // Get the saved theme mode (default to light if not saved)
  static Future<bool> getThemeMode() async {
    return _theme;
  }

  // Return the current theme mode
  static bool get currentTheme => _theme;
}
