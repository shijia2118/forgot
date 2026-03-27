import 'package:check_off/widgets/common/wiz_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// refer to: https://api.flutter.dev/flutter/material/TextTheme-class.html
// for a list of font size ordering
class BaseText extends StatelessWidget {
  final String text;

  /// level 1 = fontSize 30,
  ///
  /// level 2 = fontSize 25,
  ///
  /// level 3 = fontSize 20,
  ///
  /// level 4 = fontSize 15,
  ///
  /// level 5 = fontSize 12,
  ///
  /// level 6 = fontSize 10
  final int level;

  final double? fontSize;
  final bool? bold;
  final FontStyle? fontStyle;
  final Color? color;
  final TextAlign? textAlign;
  final double? letterSpacing;
  final int? maxLines;
  final TextDecoration? decoration;
  final FontWeight? fontWeight;

  const BaseText(
    this.text, {
    super.key,
    this.level = 3, // level 1 to 6 only
    this.bold = false,
    this.fontSize,
    this.fontStyle,
    this.color,
    this.textAlign,
    this.letterSpacing,
    this.maxLines,
    this.decoration,
    this.fontWeight,
  });

  FontWeight get weight {
    if (bold == true) return FontWeight.bold;

    final weight = fontWeight;
    if (weight != null) return weight;

    return FontWeight.w400;
  }

  @override
  Widget build(BuildContext context) {
    final fontSizes = WizConfig.of(context).fontSizes;

    return Text(
      text,
      textAlign: textAlign,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: fontSize != null ? fontSize!.sp : fontSizes[level],
        fontWeight: weight,
        fontFamily: 'Apercu',
        fontStyle: fontStyle,
        color: color,
        letterSpacing: letterSpacing,
        decoration: decoration,
      ),
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}
