import 'package:app_settings/app_settings.dart';
import 'package:check_off/utils/common.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/primary_button.dart';
import 'package:check_off/widgets/common/secondary_button.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PermissionDialog extends StatelessWidget {
  final String title;
  final String body;

  const PermissionDialog({super.key, required this.title, required this.body});

  static Future<void> openSetting() async {
    await AppSettings.openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = CommonHelper.isLandscape();

    return Center(
      child: Container(
        width: isLandscape ? 360.spMin : double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 27.spMin),
        padding: EdgeInsets.symmetric(horizontal: 10.spMin, vertical: 20.spMin),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.spMin),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            BaseText(title, level: 4, bold: true),
            const Spacing.vertical(spacing: 4),
            BaseText(body, textAlign: TextAlign.center, level: 5),
            const Spacing.vertical(spacing: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: SecondaryButton(text: 'Close', onPressed: Get.back),
                ),
                const Spacing.horizontal(spacing: 8),
                Expanded(
                  child: PrimaryButton(
                    text: 'Settings',
                    onPressed: openSetting,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
