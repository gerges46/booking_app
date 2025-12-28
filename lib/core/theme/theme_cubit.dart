// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../core/constants/api_constants.dart';

// class ThemeCubit extends Cubit<ThemeMode> {
//   final SharedPreferences _prefs;

//   ThemeCubit(this._prefs) : super(_getInitialTheme()) {
//     _loadTheme();
//   }

//   static ThemeMode _getInitialTheme() {
//     return ThemeMode.light;
//   }

//   Future<void> _loadTheme() async {
//     final themeString = _prefs.getString(ApiConstants.themeKey);
//     if (themeString != null) {
//       switch (themeString) {
//         case 'dark':
//           emit(ThemeMode.dark);
//           break;
//         case 'light':
//           emit(ThemeMode.light);
//           break;
//         case 'system':
//           emit(ThemeMode.system);
//           break;
//         default:
//           emit(ThemeMode.light);
//       }
//     }
//   }

//   Future<void> setTheme(ThemeMode theme) async {
//     emit(theme);
//     String themeString;
//     switch (theme) {
//       case ThemeMode.dark:
//         themeString = 'dark';
//         break;
//       case ThemeMode.light:
//         themeString = 'light';
//         break;
//       case ThemeMode.system:
//         themeString = 'system';
//         break;
//     }
//     await _prefs.setString(ApiConstants.themeKey, themeString);
//   }

//   void toggleTheme() {
//     final newTheme = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
//     setTheme(newTheme);
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences _prefs;
  static const String _themeKey = 'theme_mode';

  ThemeCubit(this._prefs) : super(ThemeMode.light) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    try {
      final themeString = _prefs.getString(_themeKey);
      if (themeString != null) {
        switch (themeString) {
          case 'dark':
            emit(ThemeMode.dark);
            break;
          case 'light':
            emit(ThemeMode.light);
            break;
          case 'system':
            emit(ThemeMode.system);
            break;
          default:
            emit(ThemeMode.light);
        }
      } else {
        emit(ThemeMode.light);
      }
    } catch (e) {
      emit(ThemeMode.light);
    }
  }

  Future<void> setTheme(ThemeMode theme) async {
    try {
      emit(theme);
      String themeString;
      switch (theme) {
        case ThemeMode.dark:
          themeString = 'dark';
          break;
        case ThemeMode.light:
          themeString = 'light';
          break;
        case ThemeMode.system:
          themeString = 'system';
          break;
      }
      await _prefs.setString(_themeKey, themeString);
    } catch (e) {
      // Handle error silently
    }
  }

  void toggleTheme() {
    final newTheme = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    setTheme(newTheme);
  }

  bool get isDark => state == ThemeMode.dark;
  bool get isLight => state == ThemeMode.light;
}