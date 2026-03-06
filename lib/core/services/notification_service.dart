import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/foundation.dart';
import 'package:easy_localization/easy_localization.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const int dailyReminderId = 1001;
  static const int streakAlertId = 1002;

  static const String payloadLog = 'open_log';
  static const String payloadStreak = 'streak_alert';

  void Function(String? payload)? onNotificationTap;

  Future<void> initialize({void Function(String? payload)? onTap}) async {
    onNotificationTap = onTap;
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _handleResponse,
    );
  }

  void _handleResponse(NotificationResponse response) {
    debugPrint('Notification tapped: ${response.payload}');
    onNotificationTap?.call(response.payload);
  }

  Future<bool> requestPermissions() async {
    bool? granted = false;

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      granted = await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      granted = await android?.requestNotificationsPermission();
      await android?.requestExactAlarmsPermission();
    }

    return granted ?? false;
  }

  Future<void> scheduleDailyReminder(int hour, int minute) async {
    await _plugin.zonedSchedule(
      id: dailyReminderId,
      title: 'notifications.daily_reminder_title'.tr(),
      body: 'notifications.daily_reminder_body'.tr(),
      payload: payloadLog,
      scheduledDate: _nextInstanceOfTime(hour, minute),
      notificationDetails: _buildDetails(
        'daily_reminder_channel',
        'Daily Reminders',
        'Reminds you to log your daily variables.',
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelDailyReminder() async {
    await _plugin.cancel(id: dailyReminderId);
  }

  Future<void> scheduleStreakAlert(int hour, int minute) async {
    await _plugin.zonedSchedule(
      id: streakAlertId,
      title: 'notifications.streak_alert_title'.tr(),
      body: 'notifications.streak_alert_body'.tr(),
      payload: payloadLog,
      scheduledDate: _nextInstanceOfTime(hour, minute),
      notificationDetails: _buildDetails(
        'streak_alert_channel',
        'Streak Alerts',
        'Alerts you when your streak is at risk.',
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelStreakAlert() async {
    await _plugin.cancel(id: streakAlertId);
  }

  NotificationDetails _buildDetails(
    String channelId,
    String channelName,
    String description,
  ) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: description,
        importance: Importance.max,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = DateTime.now();
    var scheduled = DateTime(now.year, now.month, now.day, hour, minute);

    if (scheduled.isBefore(now)) {
      scheduled = DateTime(now.year, now.month, now.day + 1, hour, minute);
    }

    return tz.TZDateTime.from(scheduled, tz.local);
  }
}
