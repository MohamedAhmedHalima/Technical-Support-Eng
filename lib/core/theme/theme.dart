import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';
import 'app_fonts.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_typography.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:environment/core/storage/cache_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(CacheHelper.isDark ? ThemeMode.dark : ThemeMode.light);

  void toggleTheme() {
    bool newTheme = !CacheHelper.isDark;
    CacheHelper.setThem(newTheme);
    emit(newTheme ? ThemeMode.dark : ThemeMode.light);
  }
}

class ThemeProvider with ChangeNotifier {
  bool _isDarkTheme = false;

  bool get isDarkTheme => _isDarkTheme;

  void toggleTheme() {
    _isDarkTheme = !_isDarkTheme;
    notifyListeners();
  }
}

class AppTheme {
  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color hintColor,
  }) {
    OutlineInputBorder border(Color color, {double width = 1}) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.medium.r),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm.w,
        vertical: 14.h,
      ),
      hintStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: hintColor,
      ),
      prefixIconColor: hintColor,
      suffixIconColor: hintColor,
      enabledBorder: border(AppColors.border),
      focusedBorder: border(AppColors.primary, width: 2),
      errorBorder: border(AppColors.error),
      focusedErrorBorder: border(AppColors.error, width: 2),
      disabledBorder: border(AppColors.border),
    );
  }

  static ThemeData lightTheme = ThemeData(
    fontFamily: AppFonts.family,
    // Typography: all text sizes and weights.
    textTheme: AppTypography.lightTextTheme,
    brightness: Brightness.light,
    // Semantic colors: primary, surface, text, and error.
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryColor,
      onPrimary: Colors.white,
      surface: Colors.white,
      onSurface: AppColors.black,
      error: AppColors.red,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.white,
    // Primary buttons.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(0, 48.h),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.hintColor,
        disabledForegroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium.r),
        ),
      ),
    ),
    cardColor: Colors.white,
    // Dialogs and alerts.
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surfaceLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.large.r),
      ),
    ),
    // Bottom sheets.
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.white),
    // Text fields and dropdown inputs.
    inputDecorationTheme: _inputDecorationTheme(
      fillColor: AppColors.surfaceLight,
      hintColor: AppColors.textSecondary,
    ),
    // Cards.
    cardTheme: CardThemeData(
      color: AppColors.surfaceLight,
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.medium.r),
      ),
    ),
    // App bars.
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white, // ✅ Set AppBar background to white
      elevation: 4.0,
      shadowColor: AppColors.black.withValues(alpha: 0.2),
      iconTheme: const IconThemeData(
        color: Colors.black,
      ), // ✅ Ensure icons are visible
      titleTextStyle: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    // Bottom navigation.
    // Bottom navigation.
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.buttonColor,
      unselectedItemColor: AppColors.black,
      selectedIconTheme: IconThemeData(color: AppColors.buttonColor),
      unselectedIconTheme: IconThemeData(color: AppColors.black),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    fontFamily: AppFonts.family,
    // Typography: all text sizes and weights.
    textTheme: AppTypography.darkTextTheme,
    brightness: Brightness.dark,
    // Semantic colors: primary, surface, text, and error.
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryColor,
      onPrimary: Colors.white,
      surface: AppColors.cardDarkModeGround,
      onSurface: Colors.white,
      error: AppColors.red,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.lightBlack,
    primaryColor: Colors.black,
    // Primary buttons.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(0, 48.h),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.hintColor,
        disabledForegroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium.r),
        ),
      ),
    ),
    cardColor: Colors.black54,
    // Cards.
    cardTheme: CardThemeData(
      color: AppColors.surfaceDark,
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.medium.r),
      ),
    ),
    // Dialogs and alerts.
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surfaceDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.large.r),
      ),
    ),
    // Text fields and dropdown inputs.
    inputDecorationTheme: _inputDecorationTheme(
      fillColor: AppColors.surfaceDark,
      hintColor: AppColors.textOnDarkSecondary,
    ),
    // App bars.
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black54, // ✅ Dark mode background
      elevation: 4.0,
      shadowColor: AppColors.black.withValues(alpha: 0.2),
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.black,
      selectedItemColor: AppColors.buttonColor,
      unselectedItemColor: AppColors.white,
      selectedIconTheme: IconThemeData(color: AppColors.buttonColor),
      unselectedIconTheme: IconThemeData(color: AppColors.white),
    ),
  );
}

