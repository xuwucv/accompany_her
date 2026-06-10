import 'dart:async';

import 'package:app_settings/app_settings.dart';
import 'package:alarm/alarm.dart';
import 'package:auto_start_flutter/auto_start_flutter.dart' as auto_start;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/services.dart';
import 'package:flutter_alarmkit/flutter_alarmkit.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../logger/app_logger.dart';
import '../storage/app_preferences.dart';
import 'local_notification_permission.dart';

class LocalNotificationService {
  LocalNotificationService(this._preferences);

  static const _autoStartConfirmedKey = 'reminder_auto_start_confirmed';
  static const _alarmKitIdPrefix = 'alarmkit_id_';
  static const _fullScreenIntentChannel = MethodChannel(
    'com.mm.chongji/full_screen_intent',
  );
  static final _notificationTapController =
      StreamController<String>.broadcast();
  static final _pendingNotificationTapReminderIds = <String>[];

  static Stream<String> get notificationTaps =>
      _notificationTapController.stream;

  static List<String> consumePendingNotificationTapReminderIds() {
    final reminderIds = List<String>.of(_pendingNotificationTapReminderIds);
    _pendingNotificationTapReminderIds.clear();
    return reminderIds;
  }

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  final FlutterAlarmkit _alarmKit = FlutterAlarmkit();
  final AppPreferences _preferences;

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) {
      return;
    }

    try {
      tz.initializeTimeZones();
      await _configureLocalTimezone();
      await Alarm.init();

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

      await _notifications.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse: _handleNotificationResponse,
      );

      final launchDetails = await _notifications
          .getNotificationAppLaunchDetails();
      final launchPayload = launchDetails?.notificationResponse?.payload;
      if (launchDetails?.didNotificationLaunchApp == true &&
          launchPayload != null) {
        _publishNotificationTap(launchPayload);
      }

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

  Future<List<LocalNotificationPermissionStatus>>
  checkStrongPermissions() async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      try {
        final authorizationState = await _alarmKit.getAuthorizationState();
        return [
          LocalNotificationPermissionStatus(
            type: LocalNotificationPermissionType.exactAlarm,
            isGranted: authorizationState == 3,
          ),
        ];
      } on PlatformException catch (error) {
        if (error.code == 'UNSUPPORTED_VERSION') {
          return checkPermissions();
        }
        rethrow;
      }
    }

    final permissions = await checkPermissions();
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      final canUseFullScreenIntent = await _canUseFullScreenIntent();
      return [
        ...permissions,
        LocalNotificationPermissionStatus(
          type: LocalNotificationPermissionType.fullScreenIntent,
          isGranted: canUseFullScreenIntent,
        ),
      ];
    }

    return permissions;
  }

  Future<List<LocalNotificationPermissionStatus>>
  requestStrongPermissions() async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      try {
        final isAuthorized = await _alarmKit.requestAuthorization();
        return [
          LocalNotificationPermissionStatus(
            type: LocalNotificationPermissionType.exactAlarm,
            isGranted: isAuthorized,
          ),
        ];
      } on PlatformException catch (error) {
        if (error.code == 'UNSUPPORTED_VERSION') {
          return requestPermissions();
        }
        rethrow;
      }
    }

    final permissions = await requestPermissions();
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _notifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await androidPlugin?.requestFullScreenIntentPermission();
      return checkStrongPermissions();
    }

    return permissions;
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
    if (!kIsWeb &&
        defaultTargetPlatform == TargetPlatform.iOS &&
        type == LocalNotificationPermissionType.exactAlarm) {
      return requestStrongPermissions();
    }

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
      LocalNotificationPermissionType.fullScreenIntent =>
        _notifications
                .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin
                >()
                ?.requestFullScreenIntentPermission() ??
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

  Future<bool> _canUseFullScreenIntent() async {
    try {
      return await _fullScreenIntentChannel.invokeMethod<bool>(
            'canUseFullScreenIntent',
          ) ??
          true;
    } on PlatformException catch (error, stackTrace) {
      AppLogger.error(
        'Failed to check full-screen intent permission.',
        error: error,
        stackTrace: stackTrace,
      );
      return true;
    }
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

  Future<void> scheduleStrong({
    required String id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    required String recurrenceRule,
  }) async {
    final now = DateTime.now();
    final matchDateTimeComponents = _matchDateTimeComponents(recurrenceRule);
    final nextScheduledAt = scheduledAt.isBefore(now)
        ? now.add(const Duration(seconds: 1))
        : scheduledAt;

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      final alarmKitId = await _scheduleAlarmKit(
        id: id,
        title: title,
        scheduledAt: nextScheduledAt,
        recurrenceRule: recurrenceRule,
      );
      if (alarmKitId != null) {
        await _preferences.setString('$_alarmKitIdPrefix$id', alarmKitId);
        return;
      }
    }

    if (matchDateTimeComponents != null) {
      await _scheduleStrongNotificationFallback(
        id: id,
        title: title,
        body: body,
        scheduledAt: nextScheduledAt,
        recurrenceRule: recurrenceRule,
      );
      return;
    }

    await Alarm.set(
      alarmSettings: AlarmSettings(
        id: _alarmId(id),
        dateTime: nextScheduledAt,
        volumeSettings: const VolumeSettings.fixed(),
        notificationSettings: NotificationSettings(
          title: title,
          body: body,
          stopButton: '停止',
          icon: 'ic_notification',
        ),
        loopAudio: true,
        vibrate: true,
        warningNotificationOnKill: false,
        androidFullScreenIntent: true,
        payload: id,
      ),
    );
  }

  Future<void> cancel(String id) async {
    await initialize();
    final alarmKitId = await _preferences.getString('$_alarmKitIdPrefix$id');
    if (alarmKitId != null) {
      try {
        await _alarmKit.cancelAlarm(alarmId: alarmKitId);
      } on PlatformException catch (error, stackTrace) {
        AppLogger.error(
          'Failed to cancel AlarmKit alarm.',
          error: error,
          stackTrace: stackTrace,
        );
      }
      await _preferences.remove('$_alarmKitIdPrefix$id');
    }
    await Alarm.stop(_alarmId(id));
    await _notifications.cancel(id: _notificationId(id));
  }

  Future<String?> _scheduleAlarmKit({
    required String id,
    required String title,
    required DateTime scheduledAt,
    required String recurrenceRule,
  }) async {
    try {
      await _alarmKit.requestAuthorization();

      if (recurrenceRule == 'daily') {
        return _alarmKit.scheduleRecurrentAlarm(
          weekdays: Weekday.values.toSet(),
          hour: scheduledAt.hour,
          minute: scheduledAt.minute,
          label: title,
          tintColor: '3F6F4F',
        );
      }

      if (recurrenceRule == 'weekly') {
        return _alarmKit.scheduleRecurrentAlarm(
          weekdays: {_weekdayFromDateTime(scheduledAt)},
          hour: scheduledAt.hour,
          minute: scheduledAt.minute,
          label: title,
          tintColor: '3F6F4F',
        );
      }

      if (recurrenceRule == 'once') {
        return _alarmKit.scheduleOneShotAlarm(
          timestamp: scheduledAt.millisecondsSinceEpoch.toDouble(),
          label: title,
          tintColor: '3F6F4F',
        );
      }
    } on PlatformException catch (error) {
      if (error.code == 'UNSUPPORTED_VERSION') {
        return null;
      }
      rethrow;
    }

    return null;
  }

  Future<void> _scheduleStrongNotificationFallback({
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

    await _notifications.zonedSchedule(
      id: _notificationId(id),
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(scheduledAt, tz.local),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'care_reminder_strong',
          'Strong care reminders',
          channelDescription: 'Alarm-style pet care reminder notifications',
          importance: Importance.max,
          priority: Priority.max,
          category: AndroidNotificationCategory.alarm,
          fullScreenIntent: true,
        ),
        iOS: DarwinNotificationDetails(
          interruptionLevel: InterruptionLevel.timeSensitive,
        ),
        macOS: DarwinNotificationDetails(
          interruptionLevel: InterruptionLevel.timeSensitive,
        ),
      ),
      androidScheduleMode: await _androidScheduleMode(),
      payload: id,
      matchDateTimeComponents: _matchDateTimeComponents(recurrenceRule),
    );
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

  int _alarmId(String value) {
    final id = _notificationId(value);
    if (id == 0 || id == 1) {
      return id + 2;
    }

    return id;
  }

  Weekday _weekdayFromDateTime(DateTime value) {
    return switch (value.weekday) {
      DateTime.monday => Weekday.monday,
      DateTime.tuesday => Weekday.tuesday,
      DateTime.wednesday => Weekday.wednesday,
      DateTime.thursday => Weekday.thursday,
      DateTime.friday => Weekday.friday,
      DateTime.saturday => Weekday.saturday,
      _ => Weekday.sunday,
    };
  }

  void _handleNotificationResponse(NotificationResponse response) {
    final payload = response.payload;
    if (payload == null || payload.isEmpty) {
      return;
    }

    _publishNotificationTap(payload);
  }

  void _publishNotificationTap(String reminderId) {
    _pendingNotificationTapReminderIds.add(reminderId);
    _notificationTapController.add(reminderId);
  }
}
