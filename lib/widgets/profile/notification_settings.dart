import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/horizontal_divider.dart';
import 'package:check_off/widgets/profile/editable_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NotificationSettings extends StatelessWidget {
  const NotificationSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProfileController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BaseText(
          'profile.notification-settings'.tr,
          level: 4,
          color: Colors.black,
          bold: true,
        ).marginOnly(bottom: 8.spMin),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.spMin),
            color: AppColors.commonBg,
          ),
          child: Column(
            children: [
              Obx(() {
                final enableReminder = controller.enableReminder.value;
                return EditableListItem(
                  title: 'profile.enable-daily-reminder'.tr,
                  value: ' ',
                  labelIndent: 0,
                  trailing: Switch(
                    value: enableReminder,
                    onChanged: controller.switchReminder,
                  ),
                ).paddingOnly(left: 16.spMin, right: 0.spMin);
              }),

              HorizontalDivider().paddingSymmetric(horizontal: 16.spMin),

              Obx(() {
                final enableReminder = controller.enableReminder.value;

                final reminderTime = controller.reminderTime.value;
                final hours = reminderTime.hours.toString().padLeft(2, '0');
                final minutes = reminderTime.minutes.toString().padLeft(2, '0');

                return EditableListItem(
                  title: 'profile.daily-reminder'.tr,
                  value: enableReminder
                      ? '$hours : $minutes'
                      : 'profile.not-set'.tr,
                  labelIndent: 0,
                  editable: enableReminder,
                  onTap: controller.onDailyReminderTap,
                ).paddingSymmetric(horizontal: 16.spMin);
              }),
            ],
          ),
        ),
      ],
    );
  }
}
