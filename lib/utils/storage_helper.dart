import 'package:bottom_picker/resources/time.dart';
import 'package:check_off/constants/app_storage_keys.dart';
import 'package:check_off/constants/constant.dart';
import 'package:check_off/models/checklist_item.dart';
import 'package:get_storage/get_storage.dart';

class StorageHelper {
  static final GetStorage _storage = GetStorage();

  static StorageHelper get instance => _getInstance();
  static StorageHelper? _storageHelper;

  static StorageHelper _getInstance() {
    _storageHelper ??= StorageHelper();
    return _storageHelper!;
  }

  /// Get the checklist items from storage
  List<ChecklistItem> getChecklistItems() {
    final data =
        _storage.read(AppStorageKeys.checkedItems) ?? defaultCheckedItems;

    return (data as List)
        .map((e) => ChecklistItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Save the checklist items to storage
  void saveChecklistItems(List<ChecklistItem> items) {
    final jsonList = items.map((e) => e.toJson()).toList();

    _storage.write(AppStorageKeys.checkedItems, jsonList);
  }

  void saveToken(String token) {
    _storage.write(AppStorageKeys.token, token);
  }

  String getToken() {
    return _storage.read(AppStorageKeys.token) ?? '';
  }

  void saveNickname(String name) {
    _storage.write(AppStorageKeys.nickname, name);
  }

  String? getNickname() {
    return _storage.read(AppStorageKeys.nickname);
  }

  void setEnableReminder(bool enable) {
    _storage.write(AppStorageKeys.enableReminder, enable);
  }

  bool enableReminder() {
    return _storage.read(AppStorageKeys.enableReminder) ?? true;
  }

  /// 保存提醒时间
  void saveReminderTime(Time date) {
    _storage.write(AppStorageKeys.reminderHour, date.hours);
    _storage.write(AppStorageKeys.reminderMinute, date.minutes);
  }

  /// 获取提醒时间
  Time getReminderTime() {
    final hours = _storage.read(AppStorageKeys.reminderHour) as int?;
    final minutes = _storage.read(AppStorageKeys.reminderMinute) as int?;

    return Time(hours: hours ?? 9, minutes: minutes ?? 0);
  }
}
