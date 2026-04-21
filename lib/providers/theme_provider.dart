import 'package:flutter/material.dart';

enum AppTheme { dark, light, retro, snoopy }

class ThemeProvider with ChangeNotifier {
  AppTheme _currentTheme = AppTheme.dark;

  double txtHourMinuteSize = 5000;
  double txtSecondSize = 20;

  AppTheme get currentTheme => _currentTheme;

  String get boxFont {
    switch (_currentTheme) {
      case AppTheme.retro:
        return 'Pocket';
      case AppTheme.snoopy:
        return 'Snoopy';
      default:
        return 'Sniglet';
    }
  }

  String get bgImage {
    switch (_currentTheme) {
      case AppTheme.dark:
        return 'assets/images/wall-b.png';
      case AppTheme.light:
        return 'assets/images/wall-w.png';
      case AppTheme.retro:
        return 'assets/images/wall-retro.png';
      case AppTheme.snoopy:
        return 'assets/images/wall-snoopy.png';
    }
  }

  Color get bgColor {
    switch (_currentTheme) {
      case AppTheme.dark:
        return Colors.black;
      case AppTheme.light:
        return Colors.white;
      case AppTheme.retro:
        return const Color(0xFFB5C6A6);
      case AppTheme.snoopy:
        return Color.fromRGBO(146, 189, 194, 1);
    }
  }

  Color get bgBoxColor {
    switch (_currentTheme) {
      case AppTheme.dark:
        return Colors.grey.shade900;
      case AppTheme.light:
        return const Color.fromARGB(255, 230, 230, 230);
      case AppTheme.retro:
        return const Color(0xFF9CAB8F);
      case AppTheme.snoopy:
        return const Color(0xFFE53935);
    }
  }

  double get txtDateSize {
    switch (_currentTheme) {
      case AppTheme.retro:
        return 25;
      case AppTheme.snoopy:
        return 25;
      default:
        return 20;
    }
  }

  Color get txtColor {
    switch (_currentTheme) {
      case AppTheme.dark:
        return Colors.white;
      case AppTheme.light:
        return Colors.black;
      case AppTheme.retro:
        return const Color(0xFF2E3A2F);
      case AppTheme.snoopy:
        return Colors.white;
    }
  }

  void setTheme(AppTheme theme) {
    _currentTheme = theme;
    notifyListeners();
  }
}
