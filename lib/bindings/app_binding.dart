import 'package:check_off/controllers/home_controller.dart';
import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/controllers/route_controller.dart';
import 'package:get/get.dart';

class AppBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(RouteController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
  }
}
