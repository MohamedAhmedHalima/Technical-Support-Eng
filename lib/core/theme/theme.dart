import 'package:environment/core/storage/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';
import 'app_fonts.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(CacheHelper.isDark ? ThemeMode.dark : ThemeMode.light);

  void toggleTheme() {
    final newTheme = !CacheHelper.isDark;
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
  AppTheme._();

  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final foreground = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final onPrimary = isDark ? AppColors.onPrimaryDark : AppColors.onPrimaryLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
    final surface = isDark ? AppColors.cardDark : AppColors.cardLight;
    final muted = isDark ? AppColors.mutedDark : AppColors.mutedLight;
    final mutedForeground = isDark ? AppColors.onMutedDark : AppColors.onMutedLight;
    final accent = isDark ? AppColors.accentDark : AppColors.accentLight;
    final onAccent = isDark ? AppColors.onAccentDark : AppColors.onAccentLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final input = isDark ? AppColors.inputDark : AppColors.borderLight;
    final error = isDark ? AppColors.destructiveDark : AppColors.destructiveLight;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: accent,
      onPrimaryContainer: onAccent,
      secondary: secondary,
      onSecondary: isDark ? AppColors.onSecondaryDark : AppColors.onSecondaryLight,
      secondaryContainer: muted,
      onSecondaryContainer: foreground,
      tertiary: isDark ? AppColors.warmDark : AppColors.warmLight,
      onTertiary: foreground,
      error: error,
      onError: AppColors.onPrimaryLight,
      surface: surface,
      onSurface: foreground,
      outline: border,
      outlineVariant: input,
      shadow: foreground.withValues(alpha: 0.07),
      scrim: AppColors.backgroundDark.withValues(alpha: 0.45),
      inverseSurface: foreground,
      onInverseSurface: background,
      inversePrimary: isDark ? AppColors.primaryLight : AppColors.primaryDark,
    );

    OutlineInputBorder inputBorder(Color color, {double width = 1}) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium.r),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppFonts.family,
      colorScheme: scheme,
      textTheme: isDark ? AppTypography.darkTextTheme : AppTypography.lightTextTheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      primaryColor: primary,
      disabledColor: mutedForeground.withValues(alpha: 0.45),
      dividerColor: border,
      splashColor: accent.withValues(alpha: 0.35),
      highlightColor: accent.withValues(alpha: 0.18),
      cardColor: surface,
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shadowColor: foreground.withValues(alpha: 0.07),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large.r),
          side: BorderSide(color: border),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: foreground),
        titleTextStyle: TextStyle(
          fontFamily: AppFonts.family,
          color: foreground,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: mutedForeground,
        selectedIconTheme: IconThemeData(color: primary),
        unselectedIconTheme: IconThemeData(color: mutedForeground),
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: Size(0, 48.h),
          backgroundColor: primary,
          foregroundColor: onPrimary,
          disabledBackgroundColor: muted,
          disabledForegroundColor: mutedForeground,
          elevation: 0,
          shadowColor: Colors.transparent,
          textStyle: TextStyle(fontFamily: AppFonts.family, fontSize: 14.sp, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.medium.r)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? AppColors.surfaceStrongDark : AppColors.surfaceStrongLight,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 14.h),
        hintStyle: TextStyle(fontFamily: AppFonts.family, fontSize: 14.sp, color: mutedForeground),
        prefixIconColor: mutedForeground,
        suffixIconColor: mutedForeground,
        enabledBorder: inputBorder(input),
        focusedBorder: inputBorder(isDark ? AppColors.ringDark : AppColors.ringLight, width: 2),
        errorBorder: inputBorder(error),
        focusedErrorBorder: inputBorder(error, width: 2),
        disabledBorder: inputBorder(border),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? AppColors.surfaceStrongDark : AppColors.surfaceStrongLight,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.extraLarge.r),
          side: BorderSide(color: border),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isDark ? AppColors.surfaceStrongDark : AppColors.surfaceStrongLight,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.extraLarge.r))),
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primary),
      listTileTheme: ListTileThemeData(
        iconColor: mutedForeground,
        textColor: foreground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.medium.r)),
      ),
    );
  }
}
