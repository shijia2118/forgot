import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const MaterialColor primary =
      MaterialColor(_primaryPrimaryValue, <int, Color>{
        50: Color(0xFFE3F2FD),
        100: Color(0xFFBBDEFB),
        200: Color(0xFF90CAF9),
        300: Color(0xFF64B5F6),
        400: Color(0xFF42A5F5),
        500: Color(_primaryPrimaryValue),
        600: Color(0xFF1E88E5),
        700: Color(0xFF1976D2),
        800: Color(0xFF1565C0),
        900: Color(0xFF0D47A1),
      });

  static const int _primaryPrimaryValue = 0xFF2196F3;

  static const MaterialColor primaryAccent =
      MaterialColor(_primaryAccentValue, <int, Color>{
        100: Color(0xFFF1FEFF),
        200: Color(_primaryAccentValue),
        400: Color(0xFF8BF3FF),
        700: Color(0xFF72F1FF),
      });
  static const int _primaryAccentValue = 0xFFBEF8FF;

  static const Color _skeletonGrey = Color(0xFFE9E9E9);
  static const Color grey = Color(0xFF808080);
  static const Color grey2 = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFE2E2E2);
  static const Color lightGrey2 = Color(0xFFF2F2F2);
  static const Color lightGrey3 = Color(0xFFBBBBBB);
  static const Color lightGrey4 = Color(0xFFEEEEEE);
  static const Color lightGrey5 = Color(0xFFD3D3D3);
  static const Color lightGrey6 = Color(0xFFCCCCCC);
  static const Color lightGrey7 = Color(0xFFD1D1D1);
  static const Color red = Color(0xFFEE5253);
  static const Color red2 = Color(0xFFFFE7E7);
  static const Color green = Color(0xFF1DD1A1);
  static const Color purple = Color(0xFFC56CF0);
  static const Color purple2 = Color(0xFF9966FF);
  static const Color yellow = Color(0xFFFDCD08);
  static const Color yellow2 = Color(0xFFFBCD13);
  static const Color yellow3 = Color(0xFFFFF7E1);
  static const Color yellow4 = Color(0xFFFFD151);
  static const Color lightYellow = Color(0xFFFFEFAB);
  static const Color orange = Color(0xFFF37721);
  static const Color lightOrange = Color(0xFFFFEEE0);
  static const Color blue = Color(0xFF0ABDE3);
  static Color blue2 = const Color(0xFF7086FD);

  static const Color adminBlue = Color(0xFF1479FF);
  static const Color darkGrey = Color(0xFF555555);
  static Color opacityBlack = const Color(0xFF000000).withValues(alpha: 0.9);
  static Color opacityLightBlack = const Color(
    0xFF000000,
  ).withValues(alpha: 0.5);
  static Color pageGreyBg = const Color(0xFFF9F9F9);
  static Color lightPrimary = const Color(0xFF61D7DF);
  static const Color black = Color(0xFF000000);
  static Color detailCopy = const Color(0xFF0D0D0D);
  static Color commonBg = const Color(0xFFFFFFFF);
  static Color partiallyDelivered = const Color(0xFFFFEFAB);
  static Color chatSkeleton = const Color(0xFFF9F9F9);
  static Color reviewLabel = const Color(0xFF414141);
  static Color turquoiseTint = const Color(0xFFEBFAFB);
  static Color docGrey = const Color(0xFFC1C1C1);
  static Color disputeContent = const Color(0xFF727377);

  static Color tableHeader = const Color(0xFFF8FAFC);

  static const skeletonLoadingGradient = LinearGradient(
    colors: [lightGrey, _skeletonGrey, lightGrey],
    stops: [0.1, 0.3, 0.4],
    tileMode: TileMode.clamp,
  );
}
