import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/controllers/app_controller.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/horizontal_divider.dart';
import 'package:check_off/widgets/profile/editable_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class PolicySection extends StatelessWidget {
  const PolicySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BaseText(
          'app.legal'.tr,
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
                title: 'app.terms-of-use'.tr,
                value: ' ',
                labelIndent: 0,
                onTap: AppController.instance.onTermsOfUseTap,
              ).paddingSymmetric(horizontal: 16.spMin),

              HorizontalDivider().paddingSymmetric(horizontal: 16.spMin),

              EditableListItem(
                title: 'app.privacy-policy'.tr,
                value: ' ',
                labelIndent: 0,
                onTap: AppController.instance.onPrivacyPolicyTap,
              ).paddingSymmetric(horizontal: 16.spMin),
            ],
          ),
        ),
      ],
    );
  }
}
