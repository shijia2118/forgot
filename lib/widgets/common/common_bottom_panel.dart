import 'package:check_off/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonBottomPanel extends StatelessWidget {
  const CommonBottomPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(
          top: 16.spMin,
          bottom: 32.spMin,
          left: 20.spMin,
          right: 20.spMin,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.lightGrey4,
              blurRadius: 4.spMin,
              offset: Offset(0, -4.spMin),
            ),
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8.spMin),
            topRight: Radius.circular(8.spMin),
          ),
        ),
        child: child,
      ),
    );
  }
}
