import 'package:flutter/material.dart';

enum AppTheme { dark, light, retro }

class ThemeProvider with ChangeNotifier {
  AppTheme _currentTheme = AppTheme.dark;

  AppTheme get currentTheme => _currentTheme;

  Color get bgColor {
    switch (_currentTheme) {
      case AppTheme.dark:
        return Colors.black;
      case AppTheme.light:
        return Colors.white;
      case AppTheme.retro:
        return const Color(0xFFB5C6A6); // verde LCD
    }
  }

  Color get bgBoxColor {
    switch (_currentTheme) {
      case AppTheme.dark:
        return Colors.grey.shade900;
      case AppTheme.light:
        return const Color.fromARGB(255, 230, 230, 230);
      case AppTheme.retro:
        return const Color(0xFF9CAB8F); // verde más oscuro
    }
  }

  Color get txtColor {
    switch (_currentTheme) {
      case AppTheme.dark:
        return Colors.white;
      case AppTheme.light:
        return Colors.black;
      case AppTheme.retro:
        return const Color(0xFF2E3A2F); // texto tipo pixel oscuro
    }
  }

  void setTheme(AppTheme theme) {
    _currentTheme = theme;
    notifyListeners();
  }
}
