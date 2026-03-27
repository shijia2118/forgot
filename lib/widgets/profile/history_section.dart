import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/profile/editable_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class HistorySection extends StatelessWidget {
  const HistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BaseText(
          'profile.history'.tr,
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
              EditableListItem(
                title: 'profile.outing-history'.tr,
                value: ' ',
                labelIndent: 0,
                onTap: ProfileController.instance.onHistoryTap,
              ).paddingSymmetric(horizontal: 16.spMin),
            ],
          ),
        ),
      ],
    );
  }
}
