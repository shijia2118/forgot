import 'dart:async';

import 'package:check_off/bindings/app_binding.dart';
import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/constants/app_routes.dart';
import 'package:check_off/constants/app_theme.dart';
import 'package:check_off/controllers/app_controller.dart';
import 'package:check_off/i18n/localisation.dart';
import 'package:check_off/pages/base_page.dart';
import 'package:check_off/pages/home_page.dart';
import 'package:check_off/pages/profile_page.dart';
import 'package:check_off/pages/splash_page.dart';
import 'package:check_off/themes/app_text_field_theme.dart';
import 'package:check_off/widgets/common/errors/page_error.dart';
import 'package:check_off/widgets/common/route_history_observer.dart';
import 'package:check_off/widgets/common/wiz_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';

void main() {
  runZonedGuarded(
    () async {
      final binding = WidgetsFlutterBinding.ensureInitialized();

      FlutterNativeSplash.preserve(widgetsBinding: binding);

      await AppController.instance.init();

      runApp(const MyApp());

      FlutterNativeSplash.remove();
    },
    (Object error, StackTrace stackTrace) {
      debugPrint('Uncaught zone error: $error');
      debugPrintStack(stackTrace: stackTrace);
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      splitScreenMode: false,
      rebuildFactor: RebuildFactors.none,
      minTextAdapt: true,
      builder: (screenUtilContext, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: '忘了么',
        builder: (ctx, widget) {
          Widget error = const PageError();
          if (widget is Scaffold || widget is Navigator) {
            error = const Scaffold(body: PageError());
          }

          ErrorWidget.builder = (errorDetails) => error;

          final fontSizes = {
            1: 30.sp,
            2: 25.sp,
            3: 20.sp,
            4: 15.sp,
            5: 12.sp,
            6: 10.sp,
            7: 8.sp,
          };
          return WizConfig(
            buttonTheme: WizButtonTheme(
              primaryColor: AppColors.primary,
              primaryPressedColor: const Color(0xFF34B9C2),
              primaryDisabledColor: AppColors.lightGrey,
              secondaryColor: AppColors.turquoiseTint,
              secondaryPressedColor: const Color(0xFFC8F1F4),
              secondaryDisabledColor: AppColors.lightGrey,
              tertiaryColor: Colors.white,
              tertiaryPressedColor: const Color(0xFFF9F9F9),
              tertiaryDisabledColor: AppColors.lightGrey,
              height: 44.spMin,
              heightSM: 32.spMin,
            ),
            imageKitUrl: '',
            locale: 'zh',
            fontSizes: fontSizes,
            style: WizStyle(
              textFieldInputDecoration:
                  AppTextFieldTheme.borderdTextInputDecoration,
            ),
            colors: ColorsValues(
              error: AppColors.red,
              grey: AppColors.grey,
              lightGrey: AppColors.lightGrey,
              primary: AppColors.primary,
              lightPrimary: AppColors.lightPrimary,
              success: AppColors.green,
              dividerGrey: AppColors.lightGrey4,
            ),
            child: MediaQuery(
              data: MediaQuery.of(
                ctx,
              ).copyWith(textScaler: const TextScaler.linear(1.0)),
              child: OKToast(
                handleTouch: true,
                textPadding: EdgeInsets.symmetric(
                  horizontal: 25.spMin,
                  vertical: 15.spMin,
                ),
                child: GestureDetector(
                  onTap: () {
                    dismissAllToast(showAnim: true);

                    final currentFocus = FocusScope.of(context);

                    if (!currentFocus.hasPrimaryFocus &&
                        currentFocus.focusedChild != null) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    }
                  },
                  child: widget!,
                ),
              ),
            ),
          );
        },
        theme: AppTheme.themeData,
        translations: Localisation.instance,
        locale: Get.deviceLocale,
        fallbackLocale: const Locale('en'),
        supportedLocales: const [Locale('en'), Locale('zh')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        initialRoute: AppRoutes.splash,
        initialBinding: AppBinding(),
        navigatorObservers: [routeObserver],
        getPages: [
          GetPage(
            name: AppRoutes.splash,
            page: () => const SplashPage(),
            transition: Transition.noTransition,
          ),
          GetPage(
            name: AppRoutes.base,
            page: () => BasePage(),
            transition: Transition.noTransition,
          ),
          GetPage(
            name: AppRoutes.home,
            page: () => HomePage(),
            transition: Transition.noTransition,
          ),
          GetPage(
            name: AppRoutes.profile,
            page: () => ProfilePage(),
            transition: Transition.noTransition,
          ),
        ],
      ),
    );
  }
}
