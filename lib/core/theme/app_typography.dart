import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

enum AppTextType {
  display,
  pageTitle,
  sectionTitle,
  cardTitle,
  body,
  bodySmall,
  button,
  caption,
}

class AppTypography {
  AppTypography._();

  static TextTheme lightTextTheme = _buildTextTheme(
    primaryTextColor: AppColors.black,
    secondaryTextColor: AppColors.secondHintColor,
  );

  static TextTheme darkTextTheme = _buildTextTheme(
    primaryTextColor: Colors.white,
    secondaryTextColor: AppColors.simiWhite,
  );

  static TextTheme _buildTextTheme({
    required Color primaryTextColor,
    required Color secondaryTextColor,
  }) {
    return TextTheme(
      displaySmall: TextStyle(
        fontSize: 32.sp,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),
      headlineMedium: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),
      titleLarge: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      titleMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
      ),
      bodySmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
      ),
      labelSmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
      ),
      labelLarge: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
    );
  }
}
