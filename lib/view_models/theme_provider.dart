import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movieza/constants/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeMode = AppTheme.lightTheme;
  ThemeData get themeMode => _themeMode;
  final String themeKey = "isDarkMode";

  ThemeProvider() {
    loadTheme();
  }
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool(themeKey) ?? false;
    _themeMode = isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();

    _themeMode = _themeMode == AppTheme.darkTheme
        ? AppTheme.lightTheme
        : AppTheme.darkTheme;

    await prefs.setBool(themeKey, _themeMode == AppTheme.darkTheme);

    notifyListeners();
  }
}
