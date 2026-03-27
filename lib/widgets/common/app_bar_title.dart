import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';

class AppBarTitle extends StatelessWidget {
  final String title;

  const AppBarTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BaseText(title, level: 4, bold: true, color: AppColors.grey);
  }
}
