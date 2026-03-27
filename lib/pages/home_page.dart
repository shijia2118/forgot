import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/controllers/home_controller.dart';
import 'package:check_off/layouts/navigator_layout.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/primary_button.dart';
import 'package:check_off/widgets/common/secondary_button.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:check_off/widgets/home/checked_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return NavigatorLayout(
      showAppBar: true,
      showLeading: false,
      appBar: BaseText(
        'home.title'.tr,
        level: 2,
        color: AppColors.primary,
        bold: true,
      ),
      child: Obx(() {
        final checklistItems = HomeController.instance.checklistItems;
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 25.spMin,
            vertical: 30.spMin,
          ),
          child: Column(
            children: [
              GridView.builder(
                itemCount: checklistItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10.spMin,
                  crossAxisSpacing: 10.spMin,
                  childAspectRatio: 1.45,
                ),
                itemBuilder: (context, index) {
                  final checkItem = checklistItems[index];

                  return CheckCard(item: checkItem);
                },
              ),

              const Spacing.vertical(spacing: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SecondaryButton(
                    text: 'home.clear-selection'.tr,
                    onPressed: HomeController.instance.clearSelection,
                  ),

                  PrimaryButton(
                    text: 'home.complete-check'.tr,
                    onPressed: HomeController.instance.onCompleteCheck,
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
