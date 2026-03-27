import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_shadows.dart';
import 'package:check_off/controllers/home_controller.dart';
import 'package:check_off/models/checklist_item.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/horizontal_divider.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckCard extends StatelessWidget {
  final ChecklistItem item;

  const CheckCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;

    final checked = item.checked;
    final icon = controller.getItemIconFromId(item.id);
    final iconBgColor = controller.getItemIconBgColorFromId(item.id);
    final iconColor = controller.getItemIconColorFromId(item.id);
    final title = controller.getItemTitleFromId(item.id) ?? '';
    final status = controller.getItemStatusText(item.id, checked) ?? '';
    final bgColor = controller.getItemBgColorFromId(item.id);

    return GestureDetector(
      onTap: () => controller.toggleChecked(item.id),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [AppShadows.cardShadow],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 60.spMin,
                  height: 60.spMin,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 30.spMin, color: iconColor),
                ),
                if (checked)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Icon(
                      Icons.check_circle,
                      color: AppColors.green,
                      size: 25.spMin,
                    ),
                  ),
              ],
            ),

            const Spacing.vertical(spacing: 5),

            BaseText(title, level: 4, bold: true),

            const Spacing.vertical(spacing: 5),

            HorizontalDivider(),

            const Spacing.vertical(spacing: 5),

            BaseText(
              status,
              level: 5,
              color: checked ? AppColors.green : AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
