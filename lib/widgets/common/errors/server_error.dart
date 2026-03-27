import 'package:check_off/constants/app_images.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ServerError extends StatelessWidget {
  final void Function()? onRefresh;

  const ServerError({super.key, this.onRefresh});

  void onPressed() {
    final refresh = onRefresh;
    if (refresh != null) {
      refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          BaseText('500', fontSize: 64.sp, bold: true),
          Padding(
            padding: EdgeInsets.only(bottom: 24.h),
            child: const BaseText(
              'Internal Server Error',
              level: 4,
              bold: true,
            ),
          ),
          SvgPicture.asset(AppImages.wizzoServerError),
          if (onRefresh != null)
            Padding(
              padding: EdgeInsets.only(top: 24.h),
              child: SecondaryButton(
                text: 'Refresh',
                onPressed: onPressed,
                width: 176,
              ),
            ),
        ],
      ),
    );
  }
}
