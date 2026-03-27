import 'package:check_off/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FlatTextButton extends StatelessWidget {
  final String text;
  final bool primary;
  final void Function() onPressed;
  final TextStyle? textStyle;
  final Size? size;
  final Size? maxSize;
  final Size? minSize;
  final bool? disabled;
  final TextDecoration? decoration;

  const FlatTextButton({
    super.key,
    required this.text,
    this.primary = false,
    required this.onPressed,
    this.textStyle,
    this.size,
    this.maxSize,
    this.minSize,
    this.disabled = false,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = Theme.of(context).textButtonTheme.style!.copyWith(
      padding: WidgetStateProperty.all(EdgeInsets.zero),
      backgroundColor: WidgetStateProperty.all(Colors.transparent),
      foregroundColor: WidgetStateProperty.resolveWith<Color>((state) {
        if (primary) {
          return AppColors.primary;
        }

        if (state.contains(WidgetState.pressed)) {
          return AppColors.primary;
        }
        return AppColors.grey;
      }),
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      shape: WidgetStateProperty.all(
        const RoundedRectangleBorder(side: BorderSide.none),
      ),
      fixedSize: WidgetStateProperty.all(size),
      maximumSize: WidgetStateProperty.all(maxSize),
      minimumSize: WidgetStateProperty.all(minSize ?? Size.zero),
      textStyle: WidgetStateProperty.all(textStyle),
    );

    final defaultTextStyle = TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.bold,
      decoration: decoration,
    );
    final buttonTextStyle = defaultTextStyle.merge(textStyle);

    return TextButton(
      onPressed: disabled == true ? null : onPressed,
      style: buttonStyle,
      child: Text(
        text,
        style: disabled == true
            ? buttonTextStyle.apply(color: AppColors.grey)
            : buttonTextStyle,
      ),
    );
  }
}
