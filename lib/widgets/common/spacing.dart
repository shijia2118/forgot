import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum SpacingVariant { horizontal, vertical }

class Spacing extends StatelessWidget {
  const Spacing({super.key, required this.spacing})
    : _variant = SpacingVariant.horizontal;

  const Spacing.horizontal({super.key, required this.spacing})
    : _variant = SpacingVariant.horizontal;

  const Spacing.vertical({super.key, required this.spacing})
    : _variant = SpacingVariant.vertical;

  final int spacing;
  final SpacingVariant _variant;

  @override
  Widget build(BuildContext context) {
    if (_variant == SpacingVariant.horizontal) {
      return SizedBox(width: spacing.spMin);
    }

    return SizedBox(height: spacing.spMin);
  }
}
