import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/widgets/common/app_feedback_dialog.dart';
import 'package:check_off/widgets/common/confirmation_dialog.dart';
import 'package:check_off/widgets/common/permission_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<int?> showFeedbackDialog({
  String? title,
  String? body,
  String? image,
  bool? centerButtonOnly,
  String? leftButtonText,
  String? rightButtonText,
  String? centerButtonText,
  bool boldBody = false,
  bool barrierDismissible = true,
  Color bodyColor = Colors.black,
  FeedbackButtonType leftButtonType = FeedbackButtonType.secondary,
  FeedbackButtonType rightButtonType = FeedbackButtonType.primary,
  FeedbackButtonType centerButtonType = FeedbackButtonType.primary,
  int bodyFontLevel = 4,
  bool fullWidth = false,
}) async {
  final result = await Get.dialog<int>(
    AppFeedbackDialog(
      title: title,
      body: body,
      image: image,
      boldBody: boldBody,
      fullWidth: fullWidth,
      centerButtonOnly: centerButtonOnly ?? false,
      leftButtonText: leftButtonText ?? 'Ok',
      leftButtonType: leftButtonType,
      rightButtonText: rightButtonText ?? 'Cancel',
      rightButtonType: rightButtonType,
      centerButtonText: centerButtonText ?? 'Okay',
      centerButtonType: centerButtonType,
      bodyColor: bodyColor,
      bodyFontLevel: bodyFontLevel,
    ),
    barrierColor: AppColors.opacityLightBlack,
    barrierDismissible: barrierDismissible,
  );
  return result;
}

void requestGalleryPermission() {
  Get.dialog(
    const PermissionDialog(
      title: 'Gallery Access',
      body:
          'Access to the photos has been prohibited; please enable it in your phone\'s Settings to continue.',
    ),
    barrierColor: Colors.black.withValues(alpha: 0.5),
  );
}

void requestCameraPermission() {
  Get.dialog(
    const PermissionDialog(
      title: 'Camera Check',
      body:
          'Access to your camera has been prohibited; please enable it in your phone\'s Settings to continue.',
    ),
    barrierColor: Colors.black.withValues(alpha: 0.5),
  );
}

void requestBluetoothPermission() {
  Get.dialog(
    const PermissionDialog(
      title: 'Bluetooth Access',
      body:
          'Access to Bluetooth has been prohibited; please enable it in your phone\'s Settings to continue.',
    ),
    barrierColor: Colors.black.withValues(alpha: 0.5),
  );
}

void requestWifiPermission() {
  Get.dialog(
    const PermissionDialog(
      title: 'Location Access',
      body:
          'Access to the location has been prohibited; please enable it in your phone\'s Settings to continue.',
    ),
    barrierColor: Colors.black.withValues(alpha: 0.5),
  );
}

void requestMicrophonePermission() {
  Get.dialog(
    const PermissionDialog(
      title: 'Microphone Access',
      body:
          'Access to the micro phone has been prohibited; please enable it in your phone\'s Settings to continue.',
    ),
    barrierColor: Colors.black.withValues(alpha: 0.5),
  );
}

Future<bool> showConfirmationDialog(String message) async {
  final result = await Get.dialog<bool>(
    ConfirmationDialog(message: message),
    barrierColor: AppColors.opacityLightBlack,
  );
  return result ?? false;
}

Future<int?> showUnsavedChangesPrompt() {
  return showFeedbackDialog(
    title: 'Entered data will be lost!',
    body: 'Are you sure you want to exit?',
    leftButtonText: 'Cancel',
    rightButtonText: 'Yes, Exit',
    leftButtonType: FeedbackButtonType.primary,
    rightButtonType: FeedbackButtonType.secondary,
    barrierDismissible: false,
  );
}
