import 'package:check_off/widgets/common/overlay_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showLoading([String? loadingText]) {
  Get.dialog(
    OverlayLoading(loadingText: loadingText),
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.75),
  );
}

void hideLoading([bool closeOverlays = false]) {
  final routing = Get.routing;

  if (routing.isDialog == true && Get.isDialogOpen == true) {
    Get.back(closeOverlays: closeOverlays);
  }
}

Color darken(Color color, [double amount = .1]) {
  assert(amount >= 0 && amount <= 1);

  final hsl = HSLColor.fromColor(color);
  final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

  return hslDark.toColor();
}
