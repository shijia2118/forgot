import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/wiz_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomSheetContainer extends StatelessWidget {
  final Widget content;
  final bool enableDrag;
  final Widget? footerButton;
  final String headerTitle;
  final bool showHeader;
  final bool showFooter;

  const BottomSheetContainer({
    super.key,
    required this.content,
    this.enableDrag = true,
    this.footerButton,
    this.headerTitle = '',
    this.showHeader = false,
    this.showFooter = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = WizConfig.of(context).colors;

    return SafeArea(
      child: Container(
        padding: enableDrag
            ? EdgeInsets.only(
                top: 16.spMin,
                left: 16.spMin,
                right: 16.spMin,
                bottom: 28.spMin,
              )
            : EdgeInsets.only(bottom: 12.spMin),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10.r),
            topRight: Radius.circular(10.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (enableDrag)
              Center(
                child: Container(
                  margin: EdgeInsets.only(bottom: 20.spMin),
                  height: 4.spMin,
                  width: 40.spMin,
                  decoration: BoxDecoration(
                    color: WizConfig.of(context).colors.lightGrey,
                    borderRadius: BorderRadius.all(Radius.circular(10.spMin)),
                  ),
                ),
              ),
            if (showHeader)
              Container(
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: colors.dividerGrey)),
                ),
                padding: EdgeInsets.all(20.spMin),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BaseText(headerTitle, bold: true, level: 4),
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(Icons.close, size: 20.spMin),
                    ),
                  ],
                ),
              ),
            content,
            if (showFooter)
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: colors.dividerGrey)),
                ),
                padding: EdgeInsets.all(20.spMin),
                child: footerButton,
              ),
          ],
        ),
      ),
    );
  }
}
