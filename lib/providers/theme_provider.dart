import 'package:flutter/material.dart';

enum AppTheme { dark, light, retro, snoopy, kirby, cat }

class ThemeProvider with ChangeNotifier {
  AppTheme _currentTheme = AppTheme.dark;

  double txtHourMinuteSize = 5000;
  double txtSecondSize = 20;
  bool showExtra = false;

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

  String get boxImg {
    switch (_currentTheme) {
      case AppTheme.kirby:
        return 'assets/images/extra/extra-kirby.png';
      case AppTheme.cat:
        return 'assets/images/extra/extra-cat.png';
      case AppTheme.snoopy:
        return 'assets/images/extra/extra-snoopy.png';
      default:
        return '';
    }
  }

  String get bgImage {
    switch (_currentTheme) {
      case AppTheme.dark:
        showExtra = false;
        notifyListeners();
        return 'assets/images/wall/wall-b.png';
      case AppTheme.light:
        showExtra = false;
        notifyListeners();
        return 'assets/images/wall/wall-w.png';
      case AppTheme.retro:
        showExtra = false;
        notifyListeners();
        return 'assets/images/wall/wall-retro.png';
      case AppTheme.snoopy:
        showExtra = true;
        notifyListeners();
        return 'assets/images/wall/wall-snoopy.png';
      case AppTheme.kirby:
        showExtra = true;
        notifyListeners();
        return 'assets/images/wall/wall-kirby.png';
      case AppTheme.cat:
        showExtra = true;
        notifyListeners();
        return 'assets/images/wall/wall-cat.png';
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
      case AppTheme.kirby:
        return Color.fromRGBO(254, 210, 223, 1);
      case AppTheme.cat:
        return Color.fromRGBO(255, 225, 120, 1);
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
      case AppTheme.kirby:
        return const Color.fromRGBO(190, 31, 115, 1);
      case AppTheme.cat:
        return const Color.fromARGB(255, 235, 179, 95);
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
      case AppTheme.kirby:
        return Colors.white;
      case AppTheme.cat:
        return Colors.white;
    }
  }

  void setTheme(AppTheme theme) {
    _currentTheme = theme;
    notifyListeners();
  }

  set setExtra(bool activated) {
    showExtra = activated;
    notifyListeners();
  }
}
