import 'package:check_off/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFieldTheme {
  static final textInputTheme = InputDecorationTheme(
    floatingLabelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp),
    hintStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
    filled: true,
    fillColor: Colors.white,
  );

  static final underlineTextInputDecoration = const InputDecoration(
    enabledBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.black),
    ),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(width: 2, color: AppColors.primary),
    ),
    isDense: true,
    contentPadding: EdgeInsets.all(0),
  ).applyDefaults(textInputTheme);

  static final borderdTextInputDecoration = InputDecoration(
    contentPadding: EdgeInsets.symmetric(
      horizontal: 20.spMin,
      vertical: 16.spMin,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.black),
      borderRadius: BorderRadius.all(Radius.circular(32.spMin)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 2, color: AppColors.primary),
      borderRadius: BorderRadius.all(Radius.circular(30.spMin)),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 2, color: AppColors.red),
      borderRadius: BorderRadius.all(Radius.circular(30.spMin)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 2, color: AppColors.red),
      borderRadius: BorderRadius.all(Radius.circular(30.spMin)),
    ),
    errorStyle: TextStyle(
      color: AppColors.red,
      decorationColor: AppColors.red,
      fontSize: 10.sp,
      height: 0.75.spMin,
    ),
    errorMaxLines: 5,
    labelStyle: TextStyle(
      color: AppColors.grey,
      fontSize: 12.sp,
      fontFamily: 'Apercu',
    ),
    floatingLabelStyle: TextStyle(
      color: Colors.black,
      fontSize: 12.sp,
      fontFamily: 'Apercu',
      fontWeight: FontWeight.bold,
    ),
    hintStyle: TextStyle(
      color: AppColors.grey,
      fontSize: 12.sp,
      fontFamily: 'Apercu',
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.lightGrey),
      borderRadius: BorderRadius.all(Radius.circular(30.spMin)),
    ),
  ).applyDefaults(textInputTheme);
}
