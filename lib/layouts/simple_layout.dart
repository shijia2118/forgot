import 'package:check_off/widgets/common/back_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SimpleLayout extends StatelessWidget {
  final List<Widget> children;
  final bool backButton;
  final ScrollController? scrollController;
  final bool centered;
  final Function()? onBack;

  const SimpleLayout({
    super.key,
    required this.children,
    this.backButton = true,
    this.scrollController,
    this.centered = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: scrollController,
        child: Container(
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: centered
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              backButton
                  ? BackIconButton(onBack: onBack).paddingOnly(
                      left: 16.spMin,
                      right: 16.spMin,
                      top: 54.spMin,
                    )
                  : const SizedBox(),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}
