import 'package:flutter/material.dart';

/// Flutter sRGB equivalents of the Technical Support product design tokens.
class AppColors {
  AppColors._();

  static const backgroundLight = Color(0xFFF7F4E6);
  static const foregroundLight = Color(0xFF192419);
  static const cardLight = Color(0xD1FDFCF6);
  static const popoverLight = Color(0xFFFDFCF6);
  static const primaryLight = Color(0xFF31724D);
  static const onPrimaryLight = Color(0xFFFCFAF4);
  static const secondaryLight = Color(0xFFD0E5D0);
  static const onSecondaryLight = Color(0xFF1C3422);
  static const mutedLight = Color(0xFFE8E7DB);
  static const onMutedLight = Color(0xFF5E6A5D);
  static const accentLight = Color(0xFFBBE4C1);
  static const onAccentLight = Color(0xFF1A3520);
  static const borderLight = Color(0xA6BBC9BA);
  static const ringLight = Color(0xFF478761);
  static const surfaceLight = Color(0xB8FDFCF6);
  static const surfaceStrongLight = Color(0xFFFBF9F0);
  static const warmLight = Color(0xFFF0DFC0);

  static const backgroundDark = Color(0xFF0A140C);
  static const foregroundDark = Color(0xFFEDECDF);
  static const cardDark = Color(0xC7172319);
  static const primaryDark = Color(0xFF7EBC90);
  static const onPrimaryDark = Color(0xFF0B170E);
  static const secondaryDark = Color(0xFF233527);
  static const onSecondaryDark = Color(0xFFE9E9DB);
  static const mutedDark = Color(0xFF222C24);
  static const onMutedDark = Color(0xFF98A293);
  static const accentDark = Color(0xFF26452E);
  static const onAccentDark = Color(0xFFEDECDF);
  static const borderDark = Color(0x29AABEAA);
  static const inputDark = Color(0x33AABEAA);
  static const ringDark = Color(0xFF71AF84);
  static const surfaceDark = Color(0xB8202C22);
  static const surfaceStrongDark = Color(0xFF1D2A1F);
  static const warmDark = Color(0xFF4A3716);

  static const successLight = Color(0xFF378A5A);
  static const successDark = Color(0xFF6FB789);
  static const warningLight = Color(0xFFDA942C);
  static const warningDark = Color(0xFFE0A546);
  static const destructiveLight = Color(0xFFE7000B);
  static const destructiveDark = Color(0xFFFF6467);

  // Compatibility aliases for existing Technical-Support-Eng widgets.
  static const primary = primaryLight;
  static const primaryColor = primaryLight;
  static const onPrimary = onPrimaryLight;
  static const primaryContainer = secondaryLight;
  static const lightPrimaryColor = secondaryLight;
  static const secondary = warmLight;
  static const buttonColor = primaryLight;
  static const info = primaryLight;
  static const blueColor = primaryLight;
  static const success = successLight;
  static const mainMostlyGreen = successLight;
  static const warning = warningLight;
  static const lightRed = warningLight;
  static const error = destructiveLight;
  static const red = destructiveLight;
  static const black = foregroundLight;
  static const white = onPrimaryLight;
  static const textPrimary = foregroundLight;
  static const textSecondary = onMutedLight;
  static const secondHintColor = onMutedLight;
  static const hint = onMutedLight;
  static const hintColor = onMutedLight;
  static const border = borderLight;
  static const alto = borderLight;
  static const borderColor = borderLight;
  static const lightBlack = backgroundDark;
  static const cardDarkModeGround = surfaceStrongDark;
  static const textOnDarkSecondary = onMutedDark;
  static const simiWhite = foregroundDark;
  static const navigationInactive = onMutedLight;
  static const navigationActiveBackground = accentLight;
  static const navigationBorder = borderLight;
  static const navColor2 = primaryLight;

  static Color successFor(Brightness brightness) =>
      brightness == Brightness.dark ? successDark : successLight;
  static Color warningFor(Brightness brightness) =>
      brightness == Brightness.dark ? warningDark : warningLight;
  static Color destructiveFor(Brightness brightness) =>
      brightness == Brightness.dark ? destructiveDark : destructiveLight;
}
