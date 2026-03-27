import 'package:check_off/controllers/profile_controller.dart';
import 'package:check_off/models/app_database.dart';
import 'package:check_off/models/checklist_item.dart';
import 'package:check_off/utils/notification_service.dart';
import 'package:check_off/utils/show_snackbar.dart';
import 'package:check_off/utils/storage_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final checklistItems = RxList<ChecklistItem>([]);

  @override
  void onInit() {
    super.onInit();

    requestNotification();

    getChecklistItems();
  }

  void requestNotification() async {
    await NotificationService.instance.requestPermissions();
  }

  void getChecklistItems() {
    final items = StorageHelper.instance.getChecklistItems();

    checklistItems.assignAll(items);
  }

  void toggleChecked(int id) {
    final items = List<ChecklistItem>.from(checklistItems);

    final item = items.firstWhere((element) => element.id == id);
    item.checked = !item.checked;

    StorageHelper.instance.saveChecklistItems(items);
    checklistItems.assignAll(items);
  }

  void clearSelection() {
    final items = List<ChecklistItem>.from(checklistItems);

    for (var item in checklistItems) {
      item.checked = false;
    }

    checklistItems.assignAll(items);
  }

  void onCompleteCheck() async {
    final createTime = DateTime.now().millisecondsSinceEpoch;

    await AppDatabase.instance.insertCheckRecord(
      createTime: createTime,
      items: checklistItems,
    );

    await ProfileController.instance.refreshStats();

    showSnackbar(message: 'home.check-complete'.tr, seconds: 5, maxLines: 3);
  }

  /// Returns the title of the item based on the id
  String? getItemTitleFromId(int id) {
    if (id == 1) {
      return 'items.id-card'.tr;
    } else if (id == 2) {
      return 'items.keys'.tr;
    } else if (id == 3) {
      return 'items.wallet'.tr;
    } else if (id == 4) {
      return 'items.tap-water'.tr;
    } else if (id == 5) {
      return 'items.gas'.tr;
    } else if (id == 6) {
      return 'items.power'.tr;
    }

    return null;
  }

  /// Returns the icon of the item based on the id
  IconData? getItemIconFromId(int id) {
    if (id == 1) {
      return Icons.badge_outlined;
    } else if (id == 2) {
      return Icons.key_rounded;
    } else if (id == 3) {
      return Icons.account_balance_wallet_outlined;
    } else if (id == 4) {
      return Icons.water_drop_outlined;
    } else if (id == 5) {
      return Icons.local_fire_department_outlined;
    } else if (id == 6) {
      return Icons.power_outlined;
    }

    return null;
  }

  Color? getItemIconColorFromId(int id) {
    switch (id) {
      case 1:
        return const Color(0xFF3A7AFE); // ID
      case 2:
        return const Color(0xFFF59E0B); // key
      case 3:
        return const Color(0xFF16A34A); // wallet
      case 4:
        return const Color(0xFF06B6D4); // water
      case 5:
        return const Color(0xFFEF4444); // gas
      case 6:
        return const Color(0xFF7C3AED); // power
    }
    return null;
  }

  Color? getItemIconBgColorFromId(int id) {
    switch (id) {
      case 1:
        return const Color(0xFFE6EEFF);
      case 2:
        return const Color(0xFFFFE8CC);
      case 3:
        return const Color(0xFFDCFCE7);
      case 4:
        return const Color(0xFFCFFAFE);
      case 5:
        return const Color(0xFFFFE4E6);
      case 6:
        return const Color(0xFFEDE9FE);
    }
    return null;
  }

  Color? getItemBgColorFromId(int id) {
    switch (id) {
      case 1:
        return const Color(0xFFF4F7FF);
      case 2:
        return const Color(0xFFFFF7ED);
      case 3:
        return const Color(0xFFF0FDF4);
      case 4:
        return const Color(0xFFF0FDFF);
      case 5:
        return const Color(0xFFFFF1F2);
      case 6:
        return const Color(0xFFF5F3FF);
    }
    return null;
  }

  String? getItemStatusText(int id, bool checked) {
    if (id == 1 || id == 2 || id == 3) {
      return checked ? 'items.carried'.tr : 'items.not-carried'.tr;
    } else if (id == 4 || id == 5) {
      return checked ? 'items.value-closed'.tr : 'items.value-open'.tr;
    } else if (id == 6) {
      return checked ? 'items.power-off'.tr : 'items.power-on'.tr;
    }
    return null;
  }
}
