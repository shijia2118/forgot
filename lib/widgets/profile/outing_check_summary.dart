import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:check_off/widgets/profile/summary_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/state_manager.dart';
import 'package:get/utils.dart';

class OutingCheckSummary extends StatelessWidget {
  const OutingCheckSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.spMin),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.spMin),
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: .3),
            AppColors.primary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BaseText('profile.outing-check-summary'.tr, bold: true, level: 4),

          const Spacing.vertical(spacing: 10),

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.spMin),
              color: AppColors.commonBg,
            ),
            padding: EdgeInsets.all(10.spMin),
            child: Row(
              children: [
                Expanded(
                  child: Obx(() {
                    final controller = ProfileController.instance;

                    final days = controller.continuousRecordDays.value;

                    return SummaryItem(
                      icon: Icons.check_box_rounded,
                      count: days,
                      label: 'profile.streak-days'.tr,
                    );
                  }),
                ),

                Expanded(
                  child: Obx(() {
                    final controller = ProfileController.instance;

                    final counts = controller.totalInspections.value;

                    return SummaryItem(
                      icon: Icons.edit_calendar_rounded,
                      count: counts,
                      label: 'profile.inspections'.tr,
                    );
                  }),
                ),
                Expanded(
                  child: Obx(() {
                    final controller = ProfileController.instance;

                    final counts = controller.currentMonthRecordCount.value;

                    return SummaryItem(
                      icon: Icons.calendar_month,
                      count: counts,
                      label: 'profile.this-month'.tr,
                      showDivider: false,
                    );
                  }),
                ),
              ],
            ),
          ),

          // Add your outing check summary widgets here
        ],
      ),
    );
  }
}
