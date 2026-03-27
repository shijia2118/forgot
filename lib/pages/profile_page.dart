import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/layouts/navigator_layout.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:check_off/widgets/profile/header_section.dart';
import 'package:check_off/widgets/profile/history_section.dart';
import 'package:check_off/widgets/profile/notification_settings.dart';
import 'package:check_off/widgets/profile/outing_check_summary.dart';
import 'package:check_off/widgets/profile/policy_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigatorLayout(
      showAppBar: false,
      backgroundColor: AppColors.chatSkeleton,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.spMin),
          child: Column(
            children: [
              HeaderSection(),
              Spacing.vertical(spacing: 20),
              OutingCheckSummary(),
              Spacing.vertical(spacing: 20),
              HistorySection(),
              Spacing.vertical(spacing: 20),
              NotificationSettings(),
              Spacing.vertical(spacing: 20),
              PolicySection(),
            ],
          ),
        ),
      ),
    );
  }
}
