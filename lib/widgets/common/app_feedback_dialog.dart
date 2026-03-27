import 'package:check_off/widgets/common/primary_button.dart';
import 'package:check_off/widgets/common/secondary_button.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../common/base_text.dart';

enum FeedbackButtonType { primary, secondary, primaryDanger, outlineDanger }

class AppFeedbackDialog extends StatelessWidget {
  final String? title;
  final String? body;
  final Color bodyColor;
  final String? image;
  final bool centerButtonOnly;
  final String leftButtonText;
  final FeedbackButtonType leftButtonType;
  final String rightButtonText;
  final FeedbackButtonType rightButtonType;
  final String centerButtonText;
  final FeedbackButtonType centerButtonType;
  final bool boldBody;
  final int bodyFontLevel;
  final bool fullWidth;
  final double? centerButtonWidth;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const AppFeedbackDialog({
    super.key,
    this.title,
    this.body,
    this.bodyColor = Colors.black,
    this.image,
    this.centerButtonOnly = false,
    this.leftButtonText = 'Yes',
    this.leftButtonType = FeedbackButtonType.secondary,
    this.rightButtonText = 'No',
    this.rightButtonType = FeedbackButtonType.primary,
    this.centerButtonText = 'Okay',
    this.centerButtonType = FeedbackButtonType.primary,
    this.boldBody = false,
    this.bodyFontLevel = 4,
    this.fullWidth = false,
    this.centerButtonWidth,
    this.margin,
    this.padding,
  });

  void onLeftTap() {
    Get.back(result: 1);
  }

  void onRightTap() {
    Get.back(result: 2);
  }

  void onCenterTap() {
    Get.back(result: 1);
  }

  Widget get centerButton {
    final danger = centerButtonType == FeedbackButtonType.primaryDanger;

    switch (centerButtonType) {
      case FeedbackButtonType.secondary:
        return SecondaryButton(
          text: centerButtonText,
          onPressed: onCenterTap,
          width: centerButtonWidth ?? 176.w,
        );
      default:
        return PrimaryButton(
          text: centerButtonText,
          onPressed: onCenterTap,
          width: centerButtonWidth ?? 176.w,
          danger: danger,
        );
    }
  }

  Widget get leftButton {
    final danger = leftButtonType == FeedbackButtonType.primaryDanger;

    switch (leftButtonType) {
      case FeedbackButtonType.secondary:
        return SecondaryButton(
          text: leftButtonText,
          onPressed: onLeftTap,
          width: 176.w,
        );
      default:
        return PrimaryButton(
          text: leftButtonText,
          onPressed: onLeftTap,
          width: 176.w,
          danger: danger,
        );
    }
  }

  Widget get rightButton {
    final danger = rightButtonType == FeedbackButtonType.primaryDanger;

    switch (rightButtonType) {
      case FeedbackButtonType.secondary:
        return SecondaryButton(
          text: rightButtonText,
          onPressed: onRightTap,
          width: 176.w,
        );
      default:
        return PrimaryButton(
          text: rightButtonText,
          onPressed: onRightTap,
          width: 176.w,
          danger: danger,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: margin ?? EdgeInsets.symmetric(horizontal: 17.w),
          padding:
              padding ??
              EdgeInsets.symmetric(horizontal: 20.spMin, vertical: 16.spMin),
          width: fullWidth ? double.maxFinite : null,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.spMin),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (image != null) SvgPicture.asset(image!),
              if (image != null) const Spacing.vertical(spacing: 8),
              if (title != null)
                BaseText(
                  title!,
                  level: 4,
                  bold: true,
                  textAlign: TextAlign.center,
                ),
              if (body != null)
                BaseText(
                  body!,
                  level: bodyFontLevel,
                  textAlign: TextAlign.center,
                  bold: boldBody,
                  color: bodyColor,
                ),
              const Spacing.vertical(spacing: 12),
              if (centerButtonOnly)
                centerButton
              else
                Row(
                  children: [
                    Expanded(child: leftButton),
                    SizedBox(width: 8.w),
                    Expanded(child: rightButton),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
