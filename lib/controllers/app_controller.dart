import 'dart:async';

import 'package:check_off/i18n/localisation.dart';
import 'package:check_off/pages/webview.dart';
import 'package:check_off/utils/common.dart';
import 'package:check_off/utils/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AppController {
  static AppController? _appController;

  static AppController get instance {
    _appController ??= AppController._internal();
    return _appController!;
  }

  AppController._internal();

  String appVersion = '';

  String requiredMinimumVersion = '';

  String recommendMinimumVersion = '';

  Future<void> init() async {
    debugPrint('Initialising AppController');

    await initScreenOrientation();

    await GetStorage.init();

    await Localisation.instance.init();

    await NotificationService.instance.init();
    await NotificationService.instance.restoreReminderIfNeeded();

    _initStatusBarAppearance();
  }

  Future<void> initScreenOrientation() async {
    await CommonHelper.setPortraitModeOnly();
  }

  void _initStatusBarAppearance() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      debugPrint('Initialising Statusbar Appearance');

      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      const systemUiOverlayStyle = SystemUiOverlayStyle(
        // android only
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,

        // ios only
        statusBarBrightness: Brightness.light,
      );

      SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
    });
  }

  Future<void> enterLandscape() async {
    await Future.wait([
      CommonHelper.setLandspaceModeOnly(),
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
    ]);
  }

  Future<void> exitLandscape() async {
    await Future.wait([
      CommonHelper.setPortraitModeOnly(),
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge),
    ]);
  }

  Future<void> toggleFullscreen() async {
    if (CommonHelper.isPortrait()) {
      await enterLandscape();
    } else {
      await exitLandscape();
    }
  }

  void onTermsOfUseTap() async {
    String lang = Get.locale?.languageCode ?? 'en';

    final url = lang == 'zh'
        ? 'http://weixin.hxpwr.com/user.html'
        : 'http://weixin.hxpwr.com/user_en.html';

    await Get.to(() => Webview(url: url, title: 'app.terms-of-use'.tr));
  }

  void onPrivacyPolicyTap() async {
    String lang = Get.locale?.languageCode ?? 'en';

    final url = lang == 'zh'
        ? 'http://weixin.hxpwr.com/privacy.html'
        : 'http://weixin.hxpwr.com/privacy_en.html';

    await Get.to(() => Webview(url: url, title: 'app.privacy-policy'.tr));
  }
}
