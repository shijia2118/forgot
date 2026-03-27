import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OverlayLoading extends StatelessWidget {
  const OverlayLoading({super.key, this.loadingText});

  final String? loadingText;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            if (loadingText != null)
              BaseText(
                loadingText!,
                level: 4,
                bold: true,
                color: Colors.white,
              ).marginOnly(top: 8.spMin),
          ],
        ),
      ),
    );
  }
}
