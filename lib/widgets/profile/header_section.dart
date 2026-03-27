import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_images.dart';
import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.spMin, vertical: 10.spMin),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.spMin),
        color: AppColors.commonBg,
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppImages.circleAvatar, width: 70.spMin),
          Obx(() {
            final controller = ProfileController.instance;

            final nickname = controller.nickName.value;

            return GestureDetector(
              onTap: controller.editNickname,
              child: nickname == null || nickname.isEmpty
                  ? BaseText(
                      'profile.edit-nickname'.tr,
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                      level: 4,
                    )
                  : BaseText(nickname, color: AppColors.black, level: 4),
            ).paddingSymmetric(horizontal: 10.spMin, vertical: 5.spMin);
          }),
        ],
      ),
    );
  }
}
