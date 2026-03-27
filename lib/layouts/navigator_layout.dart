import 'dart:math';

import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_config.dart';
import 'package:check_off/utils/common.dart';
import 'package:check_off/widgets/common/app_bar_leading.dart';
import 'package:check_off/widgets/common/app_search_bar.dart';
import 'package:check_off/widgets/common/bottom_nav_bar.dart';
import 'package:check_off/widgets/common/common_bottom_panel.dart';
import 'package:check_off/widgets/common/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NavigatorLayout extends StatelessWidget {
  const NavigatorLayout({
    super.key,
    required this.child,
    this.showAppBar = false,
    this.showNavBar = true,
    this.showLeading = true,
    this.appBarTitle,
    this.appBar,
    this.actions,
    this.elevation = 2.0,
    this.resizeToAvoidBottomInset,
    this.onSearchTap,
    this.backgroundColor,
    this.onBack,
    this.bottomSheetButton,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottom,
  });

  final List<Widget>? actions;
  final Widget? appBar;
  final String? appBarTitle;
  final Widget child;
  final bool? showAppBar;
  final bool? showNavBar;
  final bool? showLeading;
  final double? elevation;
  final bool? resizeToAvoidBottomInset;
  final void Function()? onSearchTap;
  final Color? backgroundColor;
  final void Function()? onBack;
  final Widget? bottomSheetButton;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final PreferredSizeWidget? bottom;

  void _onSearchTap() {
    final callback = onSearchTap;

    if (callback != null) {
      callback();
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusbarPadding = min(
      AppConfig.maxPaddingTop,
      context.mediaQuery.padding.top,
    );
    final isLandscape = CommonHelper.isLandscape();
    var toolbarHeight = (AppConfig.appBarHeight - statusbarPadding).spMin;
    final keyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;

    if (isLandscape) {
      if (keyboardVisible) {
        toolbarHeight = 60.spMin;
      }
    }

    Widget? bottomNavBar;

    if (showNavBar == true) {
      bottomNavBar = BottomNavBar();
    }

    // always show bottom sheet button if any
    if (bottomSheetButton != null) {
      bottomNavBar = CommonBottomPanel(child: bottomSheetButton!);
    }

    return Scaffold(
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottomNavBar,
      backgroundColor: backgroundColor ?? AppColors.chatSkeleton,
      body: Shimmer(
        linearGradient: AppColors.skeletonLoadingGradient,
        child: child,
      ),
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: showAppBar == true
          ? AppBar(
              foregroundColor: Colors.white,
              elevation: elevation,
              shadowColor: AppColors.lightGrey.withValues(alpha: 0.4),
              automaticallyImplyLeading: false,
              toolbarHeight: toolbarHeight,
              leadingWidth: 65.spMin,
              titleSpacing: 8.spMin,
              centerTitle: true,
              backgroundColor: Colors.white,
              leading: showLeading == true
                  ? AppBarLeading(onBack: onBack)
                  : null,
              title:
                  appBar ??
                  GestureDetector(
                    onTap: _onSearchTap,
                    child: AppSearchBar(title: appBarTitle ?? 'Search'),
                  ),
              actions: actions,
              bottom: bottom,
            )
          : null,
    );
  }
}
