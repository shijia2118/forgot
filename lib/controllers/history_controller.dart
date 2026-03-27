import 'package:bottom_picker/bottom_picker.dart';
import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/models/app_database.dart';
import 'package:check_off/models/check_record_table_row.dart';
import 'package:check_off/utils/dialogs.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryController extends GetxController {
  static HistoryController get instance => Get.find();

  final rows = <CheckRecordTableRow>[].obs;
  final selectedMonth = DateTime.now().obs;

  final isLoading = false.obs;

  int page = 1;
  int pageSize = 20;
  bool isLoadingMore = false;
  bool hasMore = true;

  @override
  void onInit() {
    super.onInit();
    loadFirstPage();
  }

  Future<void> loadFirstPage() async {
    page = 1;
    hasMore = true;
    rows.clear();

    isLoading.value = true;

    await loadMore();

    isLoading.value = false;
  }

  Future<void> loadMore() async {
    if (isLoadingMore || !hasMore) return;

    isLoadingMore = true;

    final result = await AppDatabase.instance.getRecordsByMonth(
      month: selectedMonth.value,
      page: page,
      pageSize: pageSize,
    );

    rows.addAll(result);

    if (result.length < pageSize) {
      hasMore = false;
    } else {
      page += 1;
    }

    isLoadingMore = false;
  }

  void onDateButtonTap() {
    DateTime initialDate = selectedMonth.value;

    BottomPicker.monthYear(
      dismissable: true,
      useSafeArea: true,
      headerBuilder: (context) {
        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.lightGrey)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BaseText('profile.select-month'.tr),
              IconButton(onPressed: Get.back, icon: Icon(Icons.close)),
            ],
          ),
        );
      },
      initialDateTime: initialDate,
      minDateTime: DateTime(2026, 1),
      maxDateTime: DateTime(2100, 12),
      buttonContent: BaseText(
        'button.save'.tr,
        color: Colors.white,
        level: 4,
        textAlign: TextAlign.center,
      ),
      onSubmit: (date) async {
        /// 只取 年 + 月
        DateTime dt = DateTime(date.year, date.month);

        await changeMonth(dt);
      },
    ).show(Get.context!);
  }

  Future<void> changeMonth(DateTime month) async {
    selectedMonth.value = DateTime(month.year, month.month);
    await loadFirstPage();
  }

  Future<void> deleteRecord(int recordId) async {
    final result = await showFeedbackDialog(
      title: 'dialog.delete-record'.tr,
      body: 'dialog.delete-confirmation'.tr,
      leftButtonText: 'dialog.cancel'.tr,
      rightButtonText: 'dialog.yes-delete'.tr,
    );

    if (result == 2) {
      await AppDatabase.instance.deleteCheckRecord(recordId);

      await ProfileController.instance.refreshStats();

      await loadFirstPage();
    }
  }
}
