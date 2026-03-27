import 'package:check_off/constants/app_images.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PageError extends StatelessWidget {
  final void Function()? onRetry;

  const PageError({super.key, this.onRetry});

  void onPressed() {
    final retry = onRetry;
    if (retry != null) {
      retry();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 24.h),
            child: const BaseText('发生异常了', level: 5),
          ),
          SvgPicture.asset(AppImages.pageError),
          if (onRetry != null)
            Padding(
              padding: EdgeInsets.only(top: 24.h),
              child: SecondaryButton(
                text: '点击重试',
                onPressed: onPressed,
                width: 176,
              ),
            ),
        ],
      ),
    );
  }
}
