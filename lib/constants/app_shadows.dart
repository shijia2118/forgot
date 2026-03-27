import 'package:check_off/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppShadows {
  AppShadows._();

  static BoxShadow thickShadow = BoxShadow(
    color: AppColors.lightGrey.withValues(alpha: 0.8),
    blurRadius: 8,
    offset: const Offset(0, 2),
  );

  static BoxShadow cardShadow = BoxShadow(
    color: const Color.fromRGBO(226, 226, 226, 0.6),
    blurRadius: 8.spMin,
    spreadRadius: 0,
    offset: Offset(0, 4.spMin), // changes position of shadow
  );

  static BoxShadow serviceTagShadow = BoxShadow(
    color: AppColors.lightGrey.withValues(alpha: 0.4),
    blurRadius: 4.r,
    offset: Offset(0, 2.h),
  );

  static BoxShadow backToTopShadow = BoxShadow(
    color: AppColors.lightGrey.withValues(alpha: 0.2),
    blurRadius: 4.r,
    offset: Offset(0, 4.h),
  );

  static BoxShadow navButtonShadow = BoxShadow(
    color: AppColors.lightGrey.withValues(alpha: 0.5),
    blurRadius: 4.r,
    offset: Offset(0, 2.h),
  );

  static BoxShadow annotationItemShadow = BoxShadow(
    color: Colors.black.withValues(alpha: 0.1),
    blurRadius: 4.spMin,
    offset: Offset(0, 4.spMin),
  );

  static BoxShadow topCardShadow = BoxShadow(
    color: AppColors.lightGrey4.withValues(alpha: 0.4),
    blurRadius: 4.spMin,
    offset: Offset(0, -4.spMin),
  );

  static BoxShadow boardDetailShareShadow = BoxShadow(
    color: AppColors.lightGrey.withValues(alpha: 0.25),
    blurRadius: 4.spMin,
    offset: Offset(0, -4.spMin),
  );
}
