import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';

import '../helpers/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;
  
  ThemeProvider({bool isDarkMode = false}) : _isDarkMode = isDarkMode {
    _loadThemeFromPrefs();
  }

  ThemeData get currentTheme => _isDarkMode ? darkTheme : lightTheme;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _saveThemeToPrefs();
    debugPrint('isDarkMode $_isDarkMode');
    notifyListeners();
  }

  void setTheme(bool isDark) {
    _isDarkMode = isDark;
    _saveThemeToPrefs();
    notifyListeners();
  }

  void _loadThemeFromPrefs() async {
    try {
      _isDarkMode = SharedPreferencesHelper.getBool('isDarkMode') ?? false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading theme: $e');
    }
  }

  void _saveThemeToPrefs() async {
    try {
      await SharedPreferencesHelper.setBool('isDarkMode', _isDarkMode);
    } catch (e) {
      debugPrint('Error saving theme: $e');
    }
  }
}