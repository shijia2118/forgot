import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_images.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppSearchBar extends StatelessWidget {
  final String title;
  final void Function()? onTap;

  const AppSearchBar({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 27.w,
          vertical: 15.h,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: AppColors.lightGrey,
          ),
          borderRadius: BorderRadius.circular(30.r),
        ),
        constraints: BoxConstraints(
          maxHeight: 48.h,
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(right: 11.0.w),
              child: SvgPicture.asset(
                AppImages.search,
              ),
            ),
            BaseText(
              title,
              color: AppColors.grey,
              level: 5,
            ),
          ],
        ),
      ),
    );
  }
}
