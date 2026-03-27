import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/primary_button.dart';
import 'package:check_off/widgets/common/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ConfirmationDialog extends StatelessWidget {
  final String message;

  const ConfirmationDialog({
    super.key,
    required this.message,
  });

  void onYes() {
    Get.back(result: true);
  }

  void onNo() {
    Get.back(result: false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 27.w),
          padding: EdgeInsets.fromLTRB(10.w, 16.h, 10.w, 12.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: BaseText(
                    message,
                    level: 5,
                    textAlign: TextAlign.center,
                  ),
                ),
                Row(
                  children: [
                    Flexible(
                      child: SecondaryButton(
                        text: 'No',
                        onPressed: onNo,
                        width: 176.w,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: PrimaryButton(
                        text: 'Yes',
                        onPressed: onYes,
                        width: 176.w,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
