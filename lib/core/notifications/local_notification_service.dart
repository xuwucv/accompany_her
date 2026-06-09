import 'package:app_settings/app_settings.dart';
import 'package:auto_start_flutter/auto_start_flutter.dart' as auto_start;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../logger/app_logger.dart';
import '../storage/app_preferences.dart';
import 'local_notification_permission.dart';

class LocalNotificationService {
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
      AppLogger.error(
        'Failed to initialize notifications.',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<List<LocalNotificationPermissionStatus>> checkPermissions() async {
    await initialize();

    if (!_isInitialized) {
      return const [
        LocalNotificationPermissionStatus(
          type: LocalNotificationPermissionType.notification,
          isGranted: false,
        ),
      ];
    }

    final statuses = <LocalNotificationPermissionStatus>[];

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      final notificationStatus = await androidPlugin.areNotificationsEnabled();
      statuses.add(
        LocalNotificationPermissionStatus(
          type: LocalNotificationPermissionType.notification,
          isGranted: notificationStatus ?? false,
        ),
      );

      final canScheduleExact =
          await androidPlugin.canScheduleExactNotifications() ?? false;
      statuses.add(
        LocalNotificationPermissionStatus(
          type: LocalNotificationPermissionType.exactAlarm,
          isGranted: canScheduleExact,
        ),
      );

      final batteryOptimizationDisabled =
          await auto_start.isBatteryOptimizationDisabled;
      if (batteryOptimizationDisabled != null) {
        statuses.add(
          LocalNotificationPermissionStatus(
            type: LocalNotificationPermissionType.batteryOptimization,
            isGranted: batteryOptimizationDisabled,
          ),
        );
      }

      final autoStartAvailable = await auto_start.isAutoStartAvailable;
      if (autoStartAvailable == true) {
        final isConfirmed = await _preferences.getBool(_autoStartConfirmedKey);
        statuses.add(
          LocalNotificationPermissionStatus(
            type: LocalNotificationPermissionType.autoStart,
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
        LocalNotificationPermissionStatus(
          type: LocalNotificationPermissionType.notification,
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
        LocalNotificationPermissionStatus(
          type: LocalNotificationPermissionType.notification,
          isGranted: permission?.isEnabled ?? false,
        ),
      ];
    }

    return const [];
  }

  Future<List<LocalNotificationPermissionStatus>> requestPermissions() async {
    await initialize();

    if (!_isInitialized) {
      return checkPermissions();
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
      return checkPermissions();
    }

    final iosPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (iosPermission != null) {
      return checkPermissions();
    }

    final macOSPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true);
    if (macOSPermission != null) {
      return checkPermissions();
    }

    return checkPermissions();
  }

  Future<void> openPermissionSettings(LocalNotificationPermissionType type) {
    return switch (type) {
      LocalNotificationPermissionType.notification =>
        _requestNotificationPermission(),
      LocalNotificationPermissionType.exactAlarm =>
        _notifications
                .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin
                >()
                ?.requestExactAlarmsPermission() ??
            AppSettings.openAppSettings(),
      LocalNotificationPermissionType.batteryOptimization =>
        auto_start.disableBatteryOptimization(),
      LocalNotificationPermissionType.autoStart =>
        openBackgroundPermissionSettings(),
    };
  }

  Future<void> confirmPermission(LocalNotificationPermissionType type) async {
    if (type != LocalNotificationPermissionType.autoStart) {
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

  Future<bool> shouldRequestBackgroundPermission() async {
    try {
      final autoStartAvailable = await auto_start.isAutoStartAvailable;
      final batteryOptimizationDisabled =
          await auto_start.isBatteryOptimizationDisabled;
      return autoStartAvailable == true || batteryOptimizationDisabled == false;
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to check background notification settings.',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  Future<void> openBackgroundPermissionSettings() async {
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
      AppLogger.error(
        'Failed to open background notification settings.',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> schedule({
    required String id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    required String recurrenceRule,
  }) async {
    await initialize();

    if (!_isInitialized) {
      return;
    }

    final now = DateTime.now();
    final matchDateTimeComponents = _matchDateTimeComponents(recurrenceRule);
    final nextScheduledAt =
        matchDateTimeComponents == null && scheduledAt.isBefore(now)
        ? now.add(const Duration(seconds: 1))
        : scheduledAt;

    await _notifications.zonedSchedule(
      id: _notificationId(id),
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(nextScheduledAt, tz.local),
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
      payload: id,
      matchDateTimeComponents: matchDateTimeComponents,
    );
  }

  Future<void> cancel(String id) async {
    await initialize();
    await _notifications.cancel(id: _notificationId(id));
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
      AppLogger.error(
        'Failed to resolve local timezone.',
        error: error,
        stackTrace: stackTrace,
      );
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
