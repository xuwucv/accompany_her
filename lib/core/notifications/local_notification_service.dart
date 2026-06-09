import 'package:app_settings/app_settings.dart';
import 'package:auto_start_flutter/auto_start_flutter.dart' as auto_start;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/care_reminders/domain/entities/care_reminder.dart';
import '../../features/care_reminders/domain/services/care_reminder_notification_scheduler.dart';
import '../storage/app_preferences.dart';

class LocalNotificationService implements CareReminderNotificationScheduler {
  LocalNotificationService(this._preferences);

  static const _autoStartConfirmedKey = 'reminder_auto_start_confirmed';

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  final AppPreferences _preferences;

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
  Future<List<ReminderPermissionStatus>> checkWeakReminderPermissions() async {
    await initialize();

    if (!_isInitialized) {
      return const [
        ReminderPermissionStatus(
          type: ReminderPermissionType.notification,
          isGranted: false,
        ),
      ];
    }

    final statuses = <ReminderPermissionStatus>[];

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      final notificationStatus = await androidPlugin.areNotificationsEnabled();
      statuses.add(
        ReminderPermissionStatus(
          type: ReminderPermissionType.notification,
          isGranted: notificationStatus ?? false,
        ),
      );

      final canScheduleExact =
          await androidPlugin.canScheduleExactNotifications() ?? false;
      statuses.add(
        ReminderPermissionStatus(
          type: ReminderPermissionType.exactAlarm,
          isGranted: canScheduleExact,
        ),
      );

      final batteryOptimizationDisabled =
          await auto_start.isBatteryOptimizationDisabled;
      if (batteryOptimizationDisabled != null) {
        statuses.add(
          ReminderPermissionStatus(
            type: ReminderPermissionType.batteryOptimization,
            isGranted: batteryOptimizationDisabled,
          ),
        );
      }

      final autoStartAvailable = await auto_start.isAutoStartAvailable;
      if (autoStartAvailable == true) {
        final isConfirmed = await _preferences.getBool(_autoStartConfirmedKey);
        statuses.add(
          ReminderPermissionStatus(
            type: ReminderPermissionType.autoStart,
            isGranted: isConfirmed,
          ),
        );
      }

      return statuses;
    }

    final iosPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosPlugin != null) {
      final permission = await iosPlugin.checkPermissions();
      return [
        ReminderPermissionStatus(
          type: ReminderPermissionType.notification,
          isGranted: permission?.isEnabled ?? false,
        ),
      ];
    }

    final macOSPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >();
    if (macOSPlugin != null) {
      final permission = await macOSPlugin.checkPermissions();
      return [
        ReminderPermissionStatus(
          type: ReminderPermissionType.notification,
          isGranted: permission?.isEnabled ?? false,
        ),
      ];
    }

    return const [];
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestWeakReminderPermissions() async {
    await initialize();

    if (!_isInitialized) {
      return checkWeakReminderPermissions();
    }

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final androidPermission = await androidPlugin
        ?.requestNotificationsPermission();
    if (androidPermission != null) {
      if (androidPermission) {
        await androidPlugin?.requestExactAlarmsPermission();
      }
      return checkWeakReminderPermissions();
    }

    final iosPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (iosPermission != null) {
      return checkWeakReminderPermissions();
    }

    final macOSPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (macOSPermission != null) {
      return checkWeakReminderPermissions();
    }

    return checkWeakReminderPermissions();
  }

  @override
  Future<void> openReminderPermissionSettings(ReminderPermissionType type) {
    return switch (type) {
      ReminderPermissionType.notification => _requestNotificationPermission(),
      ReminderPermissionType.exactAlarm =>
        _notifications
                .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin
                >()
                ?.requestExactAlarmsPermission() ??
            AppSettings.openAppSettings(),
      ReminderPermissionType.batteryOptimization =>
        auto_start.disableBatteryOptimization(),
      ReminderPermissionType.autoStart =>
        openBackgroundReminderPermissionSettings(),
    };
  }

  @override
  Future<void> confirmReminderPermission(ReminderPermissionType type) async {
    if (type != ReminderPermissionType.autoStart) {
      return;
    }

    await _preferences.setBool(_autoStartConfirmedKey, true);
  }

  Future<void> _requestNotificationPermission() async {
    final androidPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    if (androidPermission != null) {
      return;
    }

    final iosPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (iosPermission != null) {
      return;
    }

    final macOSPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (macOSPermission != null) {
      return;
    }

    await AppSettings.openAppSettings(type: AppSettingsType.notification);
  }

  @override
  Future<bool> shouldRequestBackgroundReminderPermission() async {
    try {
      final autoStartAvailable = await auto_start.isAutoStartAvailable;
      final batteryOptimizationDisabled =
          await auto_start.isBatteryOptimizationDisabled;
      return autoStartAvailable == true || batteryOptimizationDisabled == false;
    } catch (error, stackTrace) {
      debugPrint('Failed to check background reminder settings: $error');
      debugPrintStack(stackTrace: stackTrace);
      return false;
    }
  }

  @override
  Future<void> openBackgroundReminderPermissionSettings() async {
    try {
      final autoStartAvailable = await auto_start.isAutoStartAvailable;
      if (autoStartAvailable == true) {
        final opened = await auto_start.getAutoStartPermission();
        if (opened) {
          return;
        }
      }

      final batteryOptimizationDisabled =
          await auto_start.isBatteryOptimizationDisabled;
      if (batteryOptimizationDisabled == false) {
        await auto_start.disableBatteryOptimization();
        return;
      }

      await auto_start.openAppInfo();
    } catch (error, stackTrace) {
      debugPrint('Failed to open background reminder settings: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) async {
    await initialize();

    if (!_isInitialized) {
      return;
    }

    final now = DateTime.now();
    final matchDateTimeComponents = _matchDateTimeComponents(
      reminder.recurrenceRule,
    );
    final scheduledAt =
        matchDateTimeComponents == null && reminder.scheduledAt.isBefore(now)
        ? now.add(const Duration(seconds: 1))
        : reminder.scheduledAt;

    await _notifications.zonedSchedule(
      id: _notificationId(reminder.id),
      title: '${reminder.petName} · ${reminder.typeLabel}',
      body: reminder.note.isEmpty
          ? reminder.title
          : '${reminder.title}\n${reminder.note}',
      scheduledDate: tz.TZDateTime.from(scheduledAt, tz.local),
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
      androidScheduleMode: await _androidScheduleMode(),
      payload: reminder.id,
      matchDateTimeComponents: matchDateTimeComponents,
    );
  }

  @override
  Future<void> cancelReminder(String reminderId) async {
    await initialize();
    await _notifications.cancel(id: _notificationId(reminderId));
  }

  Future<AndroidScheduleMode> _androidScheduleMode() async {
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin == null) {
      return AndroidScheduleMode.inexactAllowWhileIdle;
    }

    final canScheduleExact =
        await androidPlugin.canScheduleExactNotifications() ?? false;
    return canScheduleExact
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
  }

  DateTimeComponents? _matchDateTimeComponents(String recurrenceRule) {
    return switch (recurrenceRule) {
      'daily' => DateTimeComponents.time,
      'weekly' => DateTimeComponents.dayOfWeekAndTime,
      'monthly' => DateTimeComponents.dayOfMonthAndTime,
      'yearly' => DateTimeComponents.dateAndTime,
      _ => null,
    };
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
