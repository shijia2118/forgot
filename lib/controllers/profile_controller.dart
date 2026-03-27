import 'package:bottom_picker/bottom_picker.dart';
import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/models/app_database.dart';
import 'package:check_off/pages/history_records_page.dart';
import 'package:check_off/utils/notification_service.dart';
import 'package:check_off/utils/storage_helper.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/profile/edit_nickname_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final nickName = RxnString();

  final enableReminder = true.obs;

  final continuousRecordDays = 0.obs;

  final currentMonthRecordCount = 0.obs;

  final totalInspections = 0.obs;

  final reminderTime = Rx<Time>(Time(hours: 9, minutes: 0));

  @override
  void onInit() {
    super.onInit();

    initReminder();

    getNickname();

    refreshStats();
  }

  void initReminder() {
    enableReminder.value = StorageHelper.instance.enableReminder();

    reminderTime.value = StorageHelper.instance.getReminderTime();
  }

  Future<void> refreshStats() async {
    await Future.wait([
      getContinuousRecordDays(),
      getCurrentMonthRecordCount(),
      getTotalRecordCount(),
    ]);
  }

  Future<void> switchReminder(bool value) async {
    enableReminder.value = value;
    StorageHelper.instance.setEnableReminder(value);

    if (value) {
      final granted = await NotificationService.instance.requestPermissions();
      if (!granted) {
        enableReminder.value = false;
        StorageHelper.instance.setEnableReminder(false);
        return;
      }

      await NotificationService.instance.scheduleDailyNotification(
        hour: reminderTime.value.hours,
        minute: reminderTime.value.minutes,
      );
    } else {
      await NotificationService.instance.cancelDailyNotification();
    }
  }

  void getNickname() {
    final name = StorageHelper.instance.getNickname();
    nickName.value = name;
  }

  void editNickname() async {
    final result = await Get.bottomSheet<String>(
      EditNicknameBottomSheet(nickname: nickName.value),
    );

    if (result != null) {
      nickName.value = result;
      StorageHelper.instance.saveNickname(result);
    }
  }

  void onHistoryTap() {
    Get.to(() => HistoryRecordsPage());
  }

  void onDailyReminderTap() {
    BottomPicker.time(
      dismissable: true,
      use24hFormat: true,
      useSafeArea: true,
      initialTime: Time(
        hours: reminderTime.value.hours,
        minutes: reminderTime.value.minutes,
      ),
      headerBuilder: (context) {
        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.lightGrey)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BaseText('profile.daily-reminder'.tr),
              IconButton(onPressed: Get.back, icon: Icon(Icons.close)),
            ],
          ),
        );
      },
      buttonContent: BaseText(
        'button.set'.tr,
        color: Colors.white,
        level: 4,
        textAlign: TextAlign.center,
      ),
      onSubmit: (date) async {
        final time = Time(hours: date.hour, minutes: date.minute);

        reminderTime.value = time;
        StorageHelper.instance.saveReminderTime(time);

        if (enableReminder.value) {
          await NotificationService.instance.scheduleDailyNotification(
            hour: time.hours,
            minute: time.minutes,
          );
        }
      },
    ).show(Get.context!);
  }

  Future<void> getContinuousRecordDays() async {
    final days = await AppDatabase.instance.getContinuousRecordDays();

    continuousRecordDays.value = days;
  }

  Future<void> getCurrentMonthRecordCount() async {
    final count = await AppDatabase.instance.getCurrentMonthRecordCount();

    currentMonthRecordCount.value = count;
  }

  Future<void> getTotalRecordCount() async {
    final count = await AppDatabase.instance.getTotalRecordCount();

    totalInspections.value = count;
  }
}
