import 'package:check_off/enums/base_route.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class RouteController extends GetxController {
  final selectedBottomRouteIndex = 0.obs;
  final PageController pageController = PageController();

  static RouteController get instance => Get.find();

  void setRoute(BaseRoute route) {
    final currentIndex = selectedBottomRouteIndex.value;
    try {
      final newIndex = route.visibleIndex;

      selectedBottomRouteIndex.value = newIndex;

      pageController.jumpToPage(newIndex);
    } catch (error) {
      selectedBottomRouteIndex.value = currentIndex;

      debugPrint(error.toString());
    }
  }
}
