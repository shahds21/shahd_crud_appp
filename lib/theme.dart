import 'package:flutter/material.dart';

class AppTheme {
  static const Color purple = Color(0xFF6A1B9A);
  static const Color lightBlue = Color(0xFF64B5F6);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: purple,
      primary: purple,
      secondary: lightBlue,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: purple,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
  );
}
