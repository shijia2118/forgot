import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/widgets/common/wiz_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class RoundedIconButton extends StatelessWidget {
  const RoundedIconButton({
    super.key,
    required this.url,
    required this.onPressed,
    this.fillColor,
    this.size,
    this.iconSize,
    this.padding,
    this.iconColor,
    this.borderColor,
    this.disabled = false,
  });

  final Color? fillColor;
  final Color? iconColor;
  final Color? borderColor;
  final String url;
  final VoidCallback onPressed;
  final double? size;
  final double? iconSize;
  final EdgeInsets? padding;
  final bool disabled;

  Widget get iconButton {
    final colors = WizConfig.of(Get.context!).colors;

    var color = fillColor != null ? Colors.white : iconColor;

    color = fillColor == Colors.white ? Colors.black : color;
    color = iconColor ?? color;
    color = disabled ? colors.lightGrey : color;

    final buttonSize = size;

    return IconButton(
      padding: padding,
      constraints: buttonSize != null
          ? BoxConstraints(
              minHeight: buttonSize,
              maxHeight: buttonSize,
              minWidth: buttonSize,
              maxWidth: buttonSize,
            )
          : null,
      onPressed: disabled == true ? null : onPressed,
      icon: SvgPicture.asset(
        url,
        width: iconSize,
        height: iconSize,
        colorFilter: ColorFilter.mode(
          iconColor ?? AppColors.grey,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (fillColor != null) {
      return Material(
        color: fillColor,
        clipBehavior: Clip.hardEdge,
        shape: CircleBorder(
          side: BorderSide(
            color: borderColor ?? Colors.transparent,
            width: 1.spMin,
          ),
        ),
        child: ClipRRect(child: iconButton),
      );
    }

    return iconButton;
  }
}
