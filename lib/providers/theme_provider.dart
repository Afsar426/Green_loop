import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.green, brightness: Brightness.light),
  brightness: Brightness.light,
  fontFamily: 'Montserrat',
);

final darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.green, brightness: Brightness.dark),
  brightness: Brightness.dark,
  fontFamily: 'Montserrat',
);

final greenTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal, brightness: Brightness.light),
  brightness: Brightness.light,
  fontFamily: 'Montserrat',
  scaffoldBackgroundColor: const Color(0xFFB2FF59),
);

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
