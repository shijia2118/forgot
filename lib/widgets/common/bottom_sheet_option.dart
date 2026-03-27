import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomSheetOption<T> extends StatelessWidget {
  const BottomSheetOption({
    super.key,
    required this.value,
    required this.title,
    required this.icon,
  });

  final IconData icon;
  final T value;
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.back(result: value),
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(vertical: 16.spMin, horizontal: 8.spMin),
        child: Row(
          children: [
            Icon(icon, size: 20.spMin),
            SizedBox(width: 15.spMin),
            BaseText(title, level: 4),
          ],
        ),
      ),
    );
  }
}
