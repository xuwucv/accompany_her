import '../../../../core/notifications/local_notification_permission.dart';
import '../../../../core/notifications/local_notification_service.dart';
import '../../domain/entities/care_reminder.dart';
import '../../domain/services/care_reminder_notification_scheduler.dart';

class LocalCareReminderNotificationScheduler
    implements CareReminderNotificationScheduler {
  const LocalCareReminderNotificationScheduler(this._notifications);

  final LocalNotificationService _notifications;

  @override
  Future<List<ReminderPermissionStatus>> checkWeakReminderPermissions() async {
    final permissions = await _notifications.checkPermissions();
    return permissions.map(_toReminderPermission).toList(growable: false);
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestWeakReminderPermissions() async {
    final permissions = await _notifications.requestPermissions();
    return permissions.map(_toReminderPermission).toList(growable: false);
  }

  @override
  Future<List<ReminderPermissionStatus>>
  checkStrongReminderPermissions() async {
    final permissions = await _notifications.checkStrongPermissions();
    return permissions.map(_toReminderPermission).toList(growable: false);
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestStrongReminderPermissions() async {
    final permissions = await _notifications.requestStrongPermissions();
    return permissions.map(_toReminderPermission).toList(growable: false);
  }

  @override
  Future<void> openReminderPermissionSettings(ReminderPermissionType type) {
    return _notifications.openPermissionSettings(_toLocalPermissionType(type));
  }

  @override
  Future<void> confirmReminderPermission(ReminderPermissionType type) {
    return _notifications.confirmPermission(_toLocalPermissionType(type));
  }

  @override
  Future<bool> shouldRequestBackgroundReminderPermission() {
    return _notifications.shouldRequestBackgroundPermission();
  }

  @override
  Future<void> openBackgroundReminderPermissionSettings() {
    return _notifications.openBackgroundPermissionSettings();
  }

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) {
    return _notifications.schedule(
      id: reminder.id,
      title: '${reminder.petName} · ${reminder.typeLabel}',
      body: reminder.note.isEmpty
          ? reminder.title
          : '${reminder.title}\n${reminder.note}',
      scheduledAt: reminder.scheduledAt,
      recurrenceRule: reminder.recurrenceRule,
    );
  }

  @override
  Future<void> scheduleStrongReminder(CareReminder reminder) {
    return _notifications.scheduleStrong(
      id: reminder.id,
      title: '${reminder.petName} · ${reminder.typeLabel}',
      body: reminder.note.isEmpty
          ? reminder.title
          : '${reminder.title}\n${reminder.note}',
      scheduledAt: reminder.scheduledAt,
      recurrenceRule: reminder.recurrenceRule,
    );
  }

  @override
  Future<void> cancelReminder(String reminderId) {
    return _notifications.cancel(reminderId);
  }

  ReminderPermissionStatus _toReminderPermission(
    LocalNotificationPermissionStatus permission,
  ) {
    return ReminderPermissionStatus(
      type: switch (permission.type) {
        LocalNotificationPermissionType.notification =>
          ReminderPermissionType.notification,
        LocalNotificationPermissionType.exactAlarm =>
          ReminderPermissionType.exactAlarm,
        LocalNotificationPermissionType.fullScreenIntent =>
          ReminderPermissionType.fullScreenIntent,
        LocalNotificationPermissionType.batteryOptimization =>
          ReminderPermissionType.batteryOptimization,
        LocalNotificationPermissionType.autoStart =>
          ReminderPermissionType.autoStart,
      },
      isGranted: permission.isGranted,
      blocksSaving: permission.blocksScheduling,
    );
  }

  LocalNotificationPermissionType _toLocalPermissionType(
    ReminderPermissionType type,
  ) {
    return switch (type) {
      ReminderPermissionType.notification =>
        LocalNotificationPermissionType.notification,
      ReminderPermissionType.exactAlarm =>
        LocalNotificationPermissionType.exactAlarm,
      ReminderPermissionType.fullScreenIntent =>
        LocalNotificationPermissionType.fullScreenIntent,
      ReminderPermissionType.batteryOptimization =>
        LocalNotificationPermissionType.batteryOptimization,
      ReminderPermissionType.autoStart =>
        LocalNotificationPermissionType.autoStart,
    };
  }
}
