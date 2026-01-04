// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class AppThemeData {
  // لون أساسي مخصص
  static const Color _lightPrimaryColor = Colors.deepPurple;
  static const Color _darkPrimaryColor = Color.fromARGB(255, 188, 165, 252);

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: _lightPrimaryColor,

    // مخطط الألوان (ColorScheme) - يفضل استخدامها بدلاً من primaryColor
    colorScheme: ColorScheme.light(
      primary: _lightPrimaryColor,
      secondary: Colors.pinkAccent,
      surface: Colors.white, // لون السطح (مثل البطاقات)
      background: Colors.grey[50]!,
      error: Colors.red,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: Colors.black87, // لون النص الأساسي على السطح
    ),

    // لون خلفية الـ Scaffold
    scaffoldBackgroundColor: Colors.white,

    // تخصيص شريط التطبيق العلوي (AppBar)
    appBarTheme: AppBarTheme(
      color: _lightPrimaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),

    // تخصيص أنماط الخطوط (Text Theme)
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      bodyMedium: TextStyle(fontSize: 14.0, color: Colors.black54),
    ),

    // تخصيص الأزرار المرتفعة (Elevated Button Theme)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _lightPrimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),

    // تخصيص البطاقات (
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    // اللون الرئيسي القديم (Primary Color)
    primaryColor: _darkPrimaryColor,

    // مخطط الألوان (ColorScheme)
    colorScheme: ColorScheme.dark(
      primary: _darkPrimaryColor,
      secondary: Colors.cyanAccent,
      // 💡 استخدام اللون الرمادي الداكن المخصص
      surface: Colors.grey[900]!,
      background: Colors.black,
      error: Colors.redAccent,
      onPrimary: Colors.black,
      onSecondary: Colors.black,
      onSurface: Colors.white, // لون النص الأساسي على السطح (أبيض)
    ),

    // لون خلفية الـ Scaffold
    scaffoldBackgroundColor: Colors.black,

    // تخصيص شريط التطبيق العلوي (AppBar)
    appBarTheme: AppBarTheme(
      color: Colors.grey[900]!,
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),

    // تخصيص أنماط الخطوط (Text Theme)
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(fontSize: 14.0, color: Colors.white70),
    ),

    // تخصيص الأزرار المرتفعة (Elevated Button Theme)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _darkPrimaryColor,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
  );
}
