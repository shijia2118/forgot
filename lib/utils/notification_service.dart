import 'dart:io';

import 'package:bottom_picker/resources/time.dart';
import 'package:check_off/utils/storage_helper.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// 通知服务
///
/// 统一管理 App 的本地通知，包括：
///
/// 1 初始化通知插件
/// 2 初始化时区
/// 3 创建 Android 通知渠道
/// 4 请求通知权限
/// 5 创建每日定时通知
/// 6 取消通知
/// 7 App 重启时恢复通知
class NotificationService {
  /// 私有构造（单例模式）
  NotificationService._();

  /// 全局唯一实例
  static final NotificationService instance = NotificationService._();

  /// flutter_local_notifications 插件实例
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// 每日提醒通知 ID
  /// 使用固定 ID 方便更新或取消
  static const int dailyReminderId = 1001;

  /// Android 通知渠道 ID
  static const String channelId = 'daily_reminder_channel';

  /// Android 通知渠道名称
  static const String channelName = '每日提醒';

  /// Android 通知渠道描述
  static const String channelDescription = '每天固定时间提醒用户';

  /// 初始化通知服务
  ///
  /// 主要做三件事情：
  ///
  /// 1 初始化 timezone 数据库
  /// 2 设置当前设备时区
  /// 3 初始化 flutter_local_notifications 插件
  /// 4 创建 Android 通知渠道
  Future<void> init() async {
    /// 初始化 timezone 时区数据库
    tz.initializeTimeZones();

    /// 获取设备当前时区（例如 Asia/Shanghai）
    final currentTimeZone = await FlutterTimezone.getLocalTimezone();

    /// 设置 timezone 的本地时区
    tz.setLocalLocation(tz.getLocation(currentTimeZone.identifier));

    /// Android 初始化配置
    ///
    /// 指定通知图标
    const androidSettings = AndroidInitializationSettings(
      '@drawable/ic_notification',
    );

    /// iOS 初始化配置
    ///
    /// 不在初始化时请求权限
    /// 前台也允许展示通知
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );

    /// 初始化设置
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    /// 初始化插件
    await _plugin.initialize(settings: initSettings);

    /// 创建 Android 通知渠道
    await _createAndroidNotificationChannel();
  }

  /// 创建 Android 通知渠道
  ///
  /// Android 8.0+ 必须使用通知渠道
  Future<void> _createAndroidNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      channelId,
      channelName,
      description: channelDescription,
      importance: Importance.high,
    );

    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.createNotificationChannel(channel);
  }

  /// 请求通知权限
  ///
  /// iOS
  /// Android 13+
  /// 都需要用户授权通知权限
  Future<bool> requestPermissions() async {
    if (Platform.isIOS) {
      final iosPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();

      final granted = await iosPlugin?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );

      return granted ?? false;
    }

    if (Platform.isAndroid) {
      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      final granted = await androidPlugin?.requestNotificationsPermission();
      return granted ?? false;
    }

    return false;
  }

  Future<bool> hasNotificationPermission() async {
    if (Platform.isIOS) {
      final iosPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();

      // 某些版本没有统一的查询接口时，可按你的插件版本选择替代方案
      final granted = await iosPlugin?.checkPermissions();
      return granted?.isEnabled ?? false;
    }

    if (Platform.isAndroid) {
      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      final enabled = await androidPlugin?.areNotificationsEnabled();
      return enabled ?? false;
    }

    return false;
  }

  /// 创建每日提醒通知
  ///
  /// 参数
  ///
  /// hour   -> 提醒小时
  /// minute -> 提醒分钟
  ///
  /// 执行流程
  ///
  /// 1 取消旧通知
  /// 2 计算下一次触发时间
  /// 3 创建系统通知
  /// 4 保存提醒时间
  Future<void> scheduleDailyNotification({
    required int hour,
    required int minute,
  }) async {
    /// 避免重复创建通知
    await cancelDailyNotification(updateEnableStatus: false);

    /// 计算下一次触发时间
    final scheduledDate = _nextInstanceOfTime(hour, minute);

    /// Android 通知配置
    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      icon: 'ic_notification',
    );

    /// iOS 通知配置
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      interruptionLevel: InterruptionLevel.timeSensitive,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    /// 创建每日定时通知
    ///
    /// matchDateTimeComponents.time
    /// 表示每天这个时间都会触发
    await _plugin.zonedSchedule(
      id: dailyReminderId,
      title: 'notification.title'.tr,
      body: 'notification.body'.tr,
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'daily_reminder',
    );

    /// 保存提醒时间
    final time = Time(hours: hour, minutes: minute);

    StorageHelper.instance.saveReminderTime(time);
    StorageHelper.instance.setEnableReminder(true);
  }

  /// 取消每日通知
  Future<void> cancelDailyNotification({bool updateEnableStatus = true}) async {
    /// 取消系统通知
    await _plugin.cancel(id: dailyReminderId);

    if (updateEnableStatus) {
      StorageHelper.instance.setEnableReminder(false);
    }
  }

  /// App 启动时恢复通知
  ///
  /// 防止系统清理或应用重启导致通知丢失
  Future<void> restoreReminderIfNeeded() async {
    final granted = await hasNotificationPermission();

    if (!granted) return;

    final enableReminder = StorageHelper.instance.enableReminder();

    if (!enableReminder) return;

    final reminderTime = StorageHelper.instance.getReminderTime();

    /// 获取系统中未触发通知
    final pendingRequests = await _plugin.pendingNotificationRequests();

    /// 判断每日提醒是否存在
    final exists = pendingRequests.any((e) => e.id == dailyReminderId);

    /// 如果不存在则重新创建
    if (!exists) {
      await scheduleDailyNotification(
        hour: reminderTime.hours,
        minute: reminderTime.minutes,
      );
    }
  }

  /// 获取系统所有待触发通知
  Future<List<PendingNotificationRequest>> pendingRequests() async {
    return _plugin.pendingNotificationRequests();
  }

  /// 计算下一次提醒时间
  ///
  /// 例子：
  ///
  /// 当前时间 11:00
  /// 用户设置 10:00
  ///
  /// 下一次提醒 = 明天 10:00
  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);

    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    /// 如果当前时间已经超过设置时间
    /// 则顺延到第二天
    if (!scheduledDate.isAfter(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    return scheduledDate;
  }

  /// ===============================
  /// 5 秒测试通知
  /// ===============================
  ///
  /// 用于确认通知系统是否正常
  /// 不依赖每日提醒逻辑
  Future<void> testNotificationAfter5Seconds() async {
    final scheduledDate = tz.TZDateTime.now(
      tz.local,
    ).add(const Duration(seconds: 5));

    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      icon: 'ic_notification',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.zonedSchedule(
      id: 9999,
      title: '测试通知',
      body: '5秒后触发',
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: 'test',
    );
  }
}
