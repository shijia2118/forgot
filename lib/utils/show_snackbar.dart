import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Future<void> showSnackbar({
  IconData? icon,
  required String message,
  int seconds = 3,
  int maxLines = 2,
}) async {
  Get.snackbar(
    '',
    '',
    titleText: const SizedBox.shrink(),
    margin: EdgeInsets.symmetric(horizontal: 50.spMin),
    messageText: Row(
      children: [
        Icon(icon ?? Icons.check_circle, color: Colors.green, size: 16.spMin),
        const Spacing.horizontal(spacing: 8),
        Expanded(
          child: BaseText(
            message,
            level: 4,
            color: Colors.white,
            maxLines: maxLines,
          ),
        ),
      ],
    ),
    backgroundColor: Colors.black,
    padding: EdgeInsets.all(16.spMin),
    borderRadius: 8.spMin,
    duration: Duration(seconds: seconds),
  );
}
