import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF006930);
  static const Color primaryContainer = Color(0xFFEEF8EE);
  static const Color secondary = Color(0xFFC8A978);
  static const Color info = Color(0xFF0073CF);

  // Semantic feedback
  static const Color success = Color(0xFF0A5F5A);
  static const Color warning = Color(0xFFFF6160);
  static const Color error = Color(0xFFE63A4B);

  // Light theme surfaces and text
  static const Color backgroundLight = Colors.white;
  static const Color surfaceLight = Color(0xFFF5F5F5);
  static const Color textPrimary = Color(0xFF0C0C0D);
  static const Color textSecondary = Color(0xFF757575);
  static const Color hint = Color(0xFF9BA2AB);
  static const Color border = Color(0xFFD9D9D9);

  // Dark theme surfaces and text
  static const Color backgroundDark = Color(0xFF17161B);
  static const Color surfaceDark = Color(0xFF1D1B20);
  static const Color textOnDarkSecondary = Color(0xFFE3E3E3);

  // Common utility colors
  static const Color onPrimary = Colors.white;
  static const Color navigationInactive = Color(0xFF616973);

  // Temporary compatibility names. Remove them as the remaining legacy
  // screens move to the semantic names above.
  static const Color primaryColor = primary;
  static const Color lightPrimaryColor = primaryContainer;
  static const Color buttonColor = secondary;
  static const Color blueColor = info;
  static const Color mainMostlyGreen = success;
  static const Color lightRed = warning;
  static const Color red = error;
  static const Color black = textPrimary;
  static const Color white = surfaceLight;
  static const Color secondHintColor = textSecondary;
  static const Color hintColor = hint;
  static const Color alto = border;
  static const Color borderColor = border;
  static const Color lightBlack = backgroundDark;
  static const Color cardDarkModeGround = surfaceDark;
  static const Color simiWhite = textOnDarkSecondary;
  static const Color navColor2 = secondary;
}
