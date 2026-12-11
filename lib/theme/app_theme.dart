import 'package:flutter/material.dart';

class AppTheme {
  // ألوان عامة - الفاتح
  static const Color lightPrimary = Color(0xFF0E7C7B); // الألوان الأساسية
  static const Color lightSecondary = Color(0xFFFFD700);
  static const Color lightBackground = Color(0xF0F0F0F0);
  static const Color lightCard = Colors.grey; // أقسام وبطاقات
  static const Color lightSection = Color(0xFFE0F7FA); // قسم الأذكار أو القرآن
  static const Color lightIcon = Color(0xFF0E7C7B); // أيقونات
  static const Color lightTextPrimary = Colors.black;
  static const Color lightTextSecondary = Colors.black87;

  // ألوان داكنة
  static const Color darkPrimary = Color(0xFF1A3C40);
  static const Color darkSecondary = Color(0xFFE0C66D);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkCard = Colors.white12;
  static const Color darkSection = Color(0xFF263238);
  static const Color darkIcon = Color(0xFFE0C66D);
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Colors.white70;

  // ThemeData للفاتح
  static ThemeData lightTheme(double fontSize, FontWeight fontWeight) {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: lightPrimary,
      scaffoldBackgroundColor: lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: lightPrimary,
        foregroundColor: Colors.white,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: lightTextPrimary),
        bodyMedium: TextStyle(fontSize: fontSize - 2, color: lightTextSecondary),
        titleLarge: TextStyle(fontSize: fontSize + 2, fontWeight: FontWeight.bold),
      ),
      cardColor: lightCard,
      iconTheme: const IconThemeData(color: lightIcon),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: lightPrimary,
      ),
      colorScheme: const ColorScheme.light(
        primary: lightPrimary,
        secondary: lightSecondary,
      ),
    );
  }

  // ThemeData للداكن
  static ThemeData darkTheme(double fontSize, FontWeight fontWeight) {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: darkPrimary,
      scaffoldBackgroundColor: darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkPrimary,
        foregroundColor: Colors.white,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: darkTextPrimary),
        bodyMedium: TextStyle(fontSize: fontSize - 2, color: darkTextSecondary),
        titleLarge: TextStyle(fontSize: fontSize + 2, fontWeight: FontWeight.bold),
      ),
      cardColor: darkCard,
      iconTheme: const IconThemeData(color: darkIcon),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: darkPrimary,
      ),
      colorScheme: const ColorScheme.dark(
        primary: darkPrimary,
        secondary: darkSecondary,
      ),
    );
  }
}