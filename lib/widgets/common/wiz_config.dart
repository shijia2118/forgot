import 'package:flutter/material.dart';

class ColorsValues {
  ColorsValues({
    required this.primary,
    required this.lightPrimary,
    required this.error,
    required this.success,
    required this.grey,
    required this.lightGrey,
    required this.dividerGrey,
  });

  final Color primary;
  final Color lightPrimary;
  final Color error;
  final Color success;
  final Color grey;
  final Color lightGrey;
  final Color dividerGrey;
}

class WizStyle {
  WizStyle({required this.textFieldInputDecoration});

  final InputDecoration textFieldInputDecoration;
}

class WizButtonTheme {
  WizButtonTheme({
    required this.primaryColor,
    required this.primaryPressedColor,
    required this.primaryDisabledColor,
    required this.secondaryColor,
    required this.secondaryPressedColor,
    required this.secondaryDisabledColor,
    required this.tertiaryColor,
    required this.tertiaryPressedColor,
    required this.tertiaryDisabledColor,
    required this.height,
    required this.heightSM,
  });

  final Color primaryColor;
  final Color primaryPressedColor;
  final Color primaryDisabledColor;
  final Color secondaryColor;
  final Color secondaryPressedColor;
  final Color secondaryDisabledColor;
  final Color tertiaryColor;
  final Color tertiaryPressedColor;
  final Color tertiaryDisabledColor;

  /// height for normal buttons
  final double height;

  /// height for small buttons
  final double heightSM;
}

class WizConfig extends InheritedWidget {
  const WizConfig({
    super.key,
    required super.child,
    required this.colors,
    required this.style,
    required this.fontSizes,
    required this.imageKitUrl,
    required this.locale,
    required this.buttonTheme,
  });

  final ColorsValues colors;
  final WizStyle style;
  final Map<int, double> fontSizes;
  final String imageKitUrl;
  final String locale;
  final WizButtonTheme buttonTheme;

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return true;
  }

  static WizConfig of(BuildContext context) {
    final appTheme = context.dependOnInheritedWidgetOfExactType<WizConfig>();
    assert(appTheme != null, 'No AppTheme found in context');
    return appTheme!;
  }
}
