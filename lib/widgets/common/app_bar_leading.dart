import 'package:check_off/widgets/common/back_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarLeading extends StatelessWidget {
  final void Function()? onBack;
  final Alignment alignment;

  const AppBarLeading({
    super.key,
    this.onBack,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        margin: EdgeInsets.only(left: 17.spMin),
        child: BackIconButton(onBack: onBack),
      ),
    );
  }
}
