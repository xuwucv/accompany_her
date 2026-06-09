import 'package:app_settings/app_settings.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/care_reminders/domain/entities/care_reminder.dart';
import '../../features/care_reminders/domain/services/care_reminder_notification_scheduler.dart';

class LocalNotificationService implements CareReminderNotificationScheduler {
  LocalNotificationService._();

  static final instance = LocalNotificationService._();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) {
      return;
    }

    try {
      tz.initializeTimeZones();
      await _configureLocalTimezone();

      const initializationSettings = InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestSoundPermission: false,
          requestBadgePermission: false,
        ),
        macOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestSoundPermission: false,
          requestBadgePermission: false,
        ),
      );

      await _notifications.initialize(settings: initializationSettings);

      _isInitialized = true;
    } catch (error, stackTrace) {
      debugPrint('Failed to initialize notifications: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Future<bool> requestWeakReminderPermission() async {
    await initialize();

    if (!_isInitialized) {
      return false;
    }

    final androidPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    if (androidPermission != null) {
      return androidPermission;
    }

    final iosPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (iosPermission != null) {
      return iosPermission;
    }

    final macOSPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (macOSPermission != null) {
      return macOSPermission;
    }

    return true;
  }

  @override
  Future<void> openWeakReminderPermissionSettings() {
    return AppSettings.openAppSettings(type: AppSettingsType.notification);
  }

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) async {
    if (reminder.scheduledAt.isBefore(DateTime.now())) {
      return;
    }

    await initialize();

    if (!_isInitialized) {
      return;
    }

    await _notifications.zonedSchedule(
      id: _notificationId(reminder.id),
      title: '${reminder.petName} · ${reminder.typeLabel}',
      body: reminder.note.isEmpty
          ? reminder.title
          : '${reminder.title}\n${reminder.note}',
      scheduledDate: tz.TZDateTime.from(reminder.scheduledAt, tz.local),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'care_reminder_weak',
          'Care reminders',
          channelDescription: 'Pet care reminder notifications',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
        macOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: reminder.id,
    );
  }

  Future<void> _configureLocalTimezone() async {
    try {
      final localTimezone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(localTimezone.identifier));
    } catch (error, stackTrace) {
      debugPrint('Failed to resolve local timezone: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  int _notificationId(String value) {
    var hash = 0;
    for (final codeUnit in value.codeUnits) {
      hash = (hash * 31 + codeUnit) & 0x7fffffff;
    }
    return hash;
  }
}
