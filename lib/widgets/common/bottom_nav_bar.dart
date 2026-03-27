import 'dart:math';

import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_images.dart';
import 'package:check_off/constants/app_routes.dart';
import 'package:check_off/controllers/route_controller.dart';
import 'package:check_off/enums/base_route.dart';
import 'package:check_off/models/common/navigation_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});

  final List<NavigationItem> navItems = [
    NavigationItem(icon: Icons.home, label: 'home.menu'.tr),
    NavigationItem(icon: Icons.person, label: 'profile.menu'.tr),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentIndex =
          RouteController.instance.selectedBottomRouteIndex.value;

      final items = navItems.map((item) {
        return BottomNavigationBarItem(
          icon: Padding(
            padding: EdgeInsets.only(top: 15.h),
            child: Icon(item.icon, size: 30.spMin),
          ),
          label: item.label,
        );
      }).toList();

      return Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 0),
              color: Colors.black12,
              blurRadius: 1.5,
              spreadRadius: 1,
              blurStyle: BlurStyle.outer,
            ),
          ],
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage(AppImages.navBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: BottomNavigationBar(
          items: items,
          elevation: 0,
          backgroundColor: Colors.transparent,
          currentIndex: max(0, currentIndex),
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.grey,
          onTap: onTap,
          showUnselectedLabels: true,
          selectedFontSize: 12.sp,
          unselectedFontSize: 12.sp,
          type: BottomNavigationBarType.fixed,
        ),
      );
    });
  }

  void onTap(int index) {
    final route = BaseRouteExtension.allVisibleRoutes[index];

    RouteController.instance.setRoute(route);

    Get.until((route) {
      return route.isFirst;
    });

    Get.toNamed(AppRoutes.base);
  }
}
