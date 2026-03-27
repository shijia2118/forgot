import 'package:check_off/controllers/route_controller.dart';
import 'package:check_off/enums/base_route.dart';
import 'package:check_off/pages/home_page.dart';
import 'package:check_off/pages/profile_page.dart';
import 'package:flutter/material.dart';

class BasePage extends StatelessWidget {
  BasePage({super.key});

  final _bottomPages = [HomePage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    resizeToAvoidBottomInset: false,
      body: PageView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _bottomPages.length,
        onPageChanged: (index) {
          final route = BaseRouteExtension.allVisibleRoutes[index];
          RouteController.instance.setRoute(route);
        },
        controller: RouteController.instance.pageController,
        itemBuilder: (_, index) {
          return _bottomPages[index];
        },
      ),
    );
  }
}
