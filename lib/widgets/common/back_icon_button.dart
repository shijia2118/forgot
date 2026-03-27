import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_images.dart';
import 'package:check_off/widgets/common/rounded_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BackIconButton extends StatelessWidget {
  final void Function()? onBack;

  final Color? fillColor;

  const BackIconButton({super.key, this.onBack, this.fillColor});

  @override
  Widget build(BuildContext context) {
    return RoundedIconButton(
      size: 44.spMin,
      iconSize: 24.spMin,
      iconColor: AppColors.grey,
      borderColor: AppColors.lightGrey,
      fillColor: fillColor ?? Colors.white,
      url: AppImages.arrowLeft,
      onPressed: () {
        if (onBack != null) {
          onBack!();
          return;
        }

        Get.back();
      },
    );
  }
}
