import 'package:check_off/controllers/history_controller.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/flat_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DateSelectSection extends StatelessWidget {
  const DateSelectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final controller = HistoryController.instance;

      final month = controller.selectedMonth.value;
      final text = '${month.year}-${month.month.toString().padLeft(2, '0')}';

      return Row(
        children: [
          Expanded(
            child: BaseText(
              '${'profile.current-month'.tr}:  $text',
              level: 5,
              bold: true,
            ),
          ),

          FlatTextButton(
            primary: true,
            text: 'profile.select-month'.tr,
            onPressed: controller.onDateButtonTap,
          ),
        ],
      );
    }).paddingAll(15.spMin);
  }
}
