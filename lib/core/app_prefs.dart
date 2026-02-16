import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  static const keyThemeMode = 'theme_mode';
  static const keyLocale = 'locale';

  static Future<void> setThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyThemeMode, mode.name);
  }

  static Future<ThemeMode?> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(keyThemeMode);
    if (value == null) return null;

    if (value == ThemeMode.dark.name) return ThemeMode.dark;
    if (value == ThemeMode.light.name) return ThemeMode.light;
    if (value == ThemeMode.system.name) return ThemeMode.system;
    return null;
  }

  static Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyLocale, locale.languageCode);
  }

  static Future<Locale?> getLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(keyLocale);
    if (code == null || code.isEmpty) return null;
    return Locale(code);
  }
}
