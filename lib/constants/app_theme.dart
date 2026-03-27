import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/themes/app_button_theme.dart';
import 'package:check_off/themes/app_text_field_theme.dart';
import 'package:check_off/themes/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static ThemeData themeData = ThemeData(
    useMaterial3: false,
    fontFamily: 'Apercu',
    primarySwatch: AppColors.primary,
    textButtonTheme: AppButtonTheme.textButtonPrimaryTheme,
    outlinedButtonTheme: AppButtonTheme.outlinedButtonTheme,
    inputDecorationTheme: AppTextFieldTheme.textInputTheme,
    textTheme: AppTextTheme.textTheme.apply(fontSizeFactor: 1.sp),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primary,
      linearTrackColor: AppColors.lightGrey,
      circularTrackColor: AppColors.lightGrey,
    ),
    primaryColor: AppColors.primary,
    applyElevationOverlayColor: false,
  );
}
