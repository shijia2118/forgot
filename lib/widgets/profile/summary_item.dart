import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem({
    super.key,
    required this.icon,
    required this.count,
    required this.label,
    this.showDivider = true,
  });

  final IconData icon;
  final int count;
  final String label;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(right: BorderSide(color: AppColors.lightGrey2, width: 1))
            : null,
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 30.spMin),

          const Spacing.vertical(spacing: 5),

          BaseText('$count', level: 2, color: AppColors.primary, bold: true),

          const Spacing.vertical(spacing: 5),

          BaseText(label, level: 5, bold: true),
        ],
      ),
    );
  }
}
