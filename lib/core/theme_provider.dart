import 'package:flutter/material.dart';
import 'app_prefs.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;

  ThemeProvider() {
    load();
  }

  Future<void> load() async {
    final saved = await AppPrefs.getThemeMode();
    if (saved != null) {
      themeMode = saved;
      notifyListeners();
    }
  }

  Future<void> toggleTheme(bool isDark) async {
    themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    await AppPrefs.setThemeMode(themeMode);
    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode) async {
    themeMode = mode;
    await AppPrefs.setThemeMode(themeMode);
    notifyListeners();
  }
}
