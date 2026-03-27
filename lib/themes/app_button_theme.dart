import 'package:check_off/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButtonTheme {
  static final textButtonStyle = ButtonStyle(
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      var defaultColor = Colors.white;

      if (states.contains(WidgetState.pressed)) {
        defaultColor = AppColors.primary;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.grey;
      }

      return defaultColor;
    }),
    textStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.pressed)) {
        return const TextStyle(color: Colors.black);
      }

      if (states.contains(WidgetState.disabled)) {
        return const TextStyle(color: Colors.white);
      }

      return const TextStyle(color: Colors.white);
    }),
    backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.pressed)) {
        defaultColor = Colors.white;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.lightGrey;
      }

      return defaultColor;
    }),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.focused)) {
        defaultColor = Colors.black;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.lightGrey;
      }

      return RoundedRectangleBorder(
        side: BorderSide(color: defaultColor),
        borderRadius: const BorderRadius.all(
          Radius.circular(25),
        ),
      );
    }),
  );

  static final textButtonOutlinedStyle = ButtonStyle(
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.pressed)) {
        defaultColor = Colors.white;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = Colors.white;
      }

      return defaultColor;
    }),
    backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
      var defaultColor = Colors.white;

      if (states.contains(WidgetState.pressed)) {
        defaultColor = AppColors.primary;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.lightGrey;
      }

      return defaultColor;
    }),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.lightGrey;
      }

      return RoundedRectangleBorder(
        side: BorderSide(color: defaultColor),
        borderRadius: BorderRadius.all(
          Radius.circular(48.spMin),
        ),
      );
    }),
  );

  static final textButtonSimpleStyle = ButtonStyle(
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return AppColors.lightGrey;
      }
      return Colors.black;
    }),
    backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.disabled)) {
        return AppColors.lightGrey;
      }
      return Colors.white;
    }),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>((states) {
      var defaultColor = Colors.white;

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.lightGrey;
      }

      return RoundedRectangleBorder(
        side: BorderSide(color: defaultColor),
        borderRadius: BorderRadius.all(
          Radius.circular(48.spMin),
        ),
      );
    }),
  );

  static final textButtonOptionStyle = ButtonStyle(
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) {
        var defaultColor = AppColors.black;

        if (states.contains(WidgetState.pressed)) {
          defaultColor = AppColors.primary;
        }

        return defaultColor;
      },
    ),
    overlayColor: WidgetStateProperty.all(AppColors.commonBg),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
      (states) {
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(4.spMin),
          ),
        );
      },
    ),
    iconColor: WidgetStateProperty.resolveWith(
      (states) {
        var defaultColor = AppColors.black;

        if (states.contains(WidgetState.pressed)) {
          defaultColor = AppColors.primary;
        }

        return defaultColor;
      },
    ),
    backgroundColor: WidgetStateProperty.all(AppColors.commonBg),
    textStyle: WidgetStateProperty.all(
      TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w400,
      ),
    ),
  );

  static final iconButtonOptionStyle = ButtonStyle(
    overlayColor: WidgetStateProperty.all(AppColors.commonBg),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
      (states) {
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(0.spMin),
          ),
        );
      },
    ),
    iconColor: WidgetStateProperty.resolveWith(
      (states) {
        var defaultColor = AppColors.grey;

        if (states.contains(WidgetState.pressed)) {
          defaultColor = AppColors.primary;
        }

        return defaultColor;
      },
    ),
    backgroundColor: WidgetStateProperty.all(AppColors.commonBg),
    padding: WidgetStateProperty.all(
      EdgeInsets.zero,
    ),
    minimumSize: WidgetStateProperty.all(
      Size.zero,
    ),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );

  static final uploadButtonOptionStyle = ButtonStyle(
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) {
        var defaultColor = AppColors.grey;

        if (states.contains(WidgetState.pressed)) {
          defaultColor = AppColors.primary;
        }

        return defaultColor;
      },
    ),
    overlayColor: WidgetStateProperty.all(AppColors.commonBg),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>(
      (states) {
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(4.spMin),
          ),
        );
      },
    ),
    iconColor: WidgetStateProperty.resolveWith(
      (states) {
        var defaultColor = AppColors.grey;

        if (states.contains(WidgetState.pressed)) {
          defaultColor = AppColors.primary;
        }

        return defaultColor;
      },
    ),
    backgroundColor: WidgetStateProperty.all(AppColors.commonBg),
  );

  static final outlineButtonStyle = ButtonStyle(
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.pressed)) {
        defaultColor = Colors.white;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = Colors.white;
      }

      return defaultColor;
    }),
    backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
      var defaultColor = Colors.white;

      if (states.contains(WidgetState.pressed)) {
        defaultColor = AppColors.primary;
      }

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.lightGrey;
      }

      return defaultColor;
    }),
    side: WidgetStateProperty.resolveWith((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.red;
      }

      return BorderSide(
        color: defaultColor,
        width: 1,
      );
    }),
    shape: WidgetStateProperty.resolveWith<RoundedRectangleBorder>((states) {
      Color defaultColor = AppColors.primary;

      if (states.contains(WidgetState.disabled)) {
        defaultColor = AppColors.red;
      }

      return RoundedRectangleBorder(
        side: BorderSide(color: defaultColor),
        borderRadius: BorderRadius.all(
          Radius.circular(48.spMin),
        ),
      );
    }),
  );

  static final textButtonPrimaryTheme = TextButtonThemeData(
    style: textButtonStyle,
  );

  static final textButtonOutlinedTheme = TextButtonThemeData(
    style: textButtonOutlinedStyle,
  );

  static final textButtonSimpleTheme = TextButtonThemeData(
    style: textButtonSimpleStyle,
  );

  static final textButtonOptionTheme = TextButtonThemeData(
    style: textButtonOptionStyle,
  );

  static final iconButtonOptionTheme = TextButtonThemeData(
    style: iconButtonOptionStyle,
  );

  static final outlinedButtonTheme = OutlinedButtonThemeData(
    style: outlineButtonStyle,
  );
}
