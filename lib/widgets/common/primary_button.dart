import 'package:check_off/enums/button_size.dart';
import 'package:check_off/utils/ui_util.dart';
import 'package:check_off/widgets/common/wiz_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    this.width,
    required this.onPressed,
    this.fontLevel = 4,
    this.disabled,
    this.icon,
    this.iconWidget,
    this.padding,
    this.danger,
    this.success,
    this.size = ButtonSize.normal,
    this.fitContent = false,
  }) : assert(danger == null || success == null);

  final bool? danger;

  final bool? success;

  /// remove onPressed event when this is true
  final bool? disabled;

  /// set no minimum width to button if fitContent is true
  final bool fitContent;

  /// level 1 = fontSize 30,
  ///
  /// level 2 = fontSize 25,
  ///
  /// level 3 = fontSize 20,
  ///
  /// level 4 = fontSize 15,
  ///
  /// level 5 = fontSize 12,
  ///
  /// level 6 = fontSize 10
  final int fontLevel;

  /// controls button height according to WizButtonTheme's height or heightSM
  final ButtonSize size;

  /// icon font
  final IconData? icon;

  final Widget? iconWidget;

  /// onPressed
  final void Function() onPressed;

  /// padding between boundary and text
  final EdgeInsetsGeometry? padding;

  /// display text for the button
  final String text;

  final double? width;

  Color get color {
    final colors = WizConfig.of(Get.context!).colors;

    final buttonTheme = WizConfig.of(Get.context!).buttonTheme;

    if (danger == true) return colors.error;

    if (success == true) return colors.success;

    return buttonTheme.primaryColor;
  }

  ButtonStyle get style {
    final buttonWidth = width;

    final buttonTheme = WizConfig.of(Get.context!).buttonTheme;

    final buttonHeight = size == ButtonSize.sm
        ? buttonTheme.heightSM
        : buttonTheme.height;

    var fixedSize = WidgetStateProperty.all(Size.fromHeight(buttonHeight));

    fixedSize = buttonWidth != null
        ? WidgetStateProperty.all(Size(buttonWidth.spMin, buttonHeight))
        : fixedSize;

    return ButtonStyle(
      minimumSize: width == null && fitContent == false
          ? WidgetStateProperty.all(Size(180.spMin, buttonTheme.heightSM))
          : null,
      padding: WidgetStateProperty.all(
        padding ?? EdgeInsets.symmetric(horizontal: 20.spMin),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          var defaultColor = buttonTheme.primaryPressedColor;

          if (danger == true || success == true) {
            return darken(color, .13);
          }

          return defaultColor;
        }

        return color;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return buttonTheme.primaryDisabledColor;
        }

        return color;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        Color defaultColor = color;

        if (states.contains(WidgetState.disabled)) {
          defaultColor = buttonTheme.primaryDisabledColor;
        }

        return BorderSide(color: defaultColor, width: 1);
      }),
      fixedSize: fixedSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttonIcon = icon;
    final fontSize = WizConfig.of(context).fontSizes[fontLevel];
    final textStyle = TextStyle(
      fontFamily: 'Apercu',
      fontWeight: FontWeight.bold,
      fontSize: fontSize,
    );

    if (buttonIcon != null) {
      return TextButton.icon(
        onPressed: disabled == true ? null : onPressed,
        icon: Icon(buttonIcon, size: fontSize),
        label: Text(text, style: textStyle, textAlign: TextAlign.center),
        style: style,
      );
    } else if (iconWidget != null) {
      return TextButton.icon(
        onPressed: disabled == true ? null : onPressed,
        icon: SizedBox(width: fontSize, height: fontSize, child: iconWidget!),
        label: Text(text, style: textStyle, textAlign: TextAlign.center),
        style: style,
      );
    }
    return TextButton(
      onPressed: disabled == true ? null : onPressed,
      style: style,
      child: Text(text, style: textStyle, textAlign: TextAlign.center),
    );
  }
}
