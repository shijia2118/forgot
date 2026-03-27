import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_images.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class EditableListItem extends StatelessWidget {
  const EditableListItem({
    super.key,
    required this.title,
    this.value,
    this.valueWidget,
    this.trailing,
    this.editable = true,
    this.onTap,
    this.labelIndent,
    this.iconColor,
  });

  final bool editable;
  final String title;
  final String? value;
  final Widget? valueWidget;
  final Widget? trailing;
  final VoidCallback? onTap;
  final double? labelIndent;
  final Color? iconColor;

  Color get color {
    if (!editable) return AppColors.grey;

    return (value == null || value?.isEmpty == true)
        ? AppColors.grey
        : Colors.black;
  }

  void _onTap() {
    if (!editable) return;

    onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final itemValue = value;
    return GestureDetector(
      onTap: _onTap,
      child: Container(
        color: Colors.transparent,
        height: 60.spMin,
        padding: EdgeInsets.symmetric(horizontal: labelIndent ?? 20.spMin),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: Get.width / 2,
              child: BaseText(title, level: 4, bold: true),
            ),
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(
                    child: valueWidget != null
                        ? valueWidget!.marginOnly(right: 8.spMin)
                        : BaseText(
                            itemValue != null && itemValue.isNotEmpty == true
                                ? itemValue
                                : 'profile.not-set'.tr,
                            maxLines: 1,
                            level: 4,
                            color: color,
                          ).marginOnly(right: 8.spMin),
                  ),

                  trailing ??
                      SvgPicture.asset(
                        AppImages.arrowRight,
                        width: 16.spMin,
                        height: 16.spMin,
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
