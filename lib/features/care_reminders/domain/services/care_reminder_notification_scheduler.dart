import '../entities/care_reminder.dart';

enum ReminderPermissionType {
  notification,
  exactAlarm,
  fullScreenIntent,
  batteryOptimization,
  autoStart,
}

class ReminderPermissionStatus {
  const ReminderPermissionStatus({
    required this.type,
    required this.isGranted,
    this.blocksSaving = true,
  });

  final ReminderPermissionType type;
  final bool isGranted;
  final bool blocksSaving;
}

abstract class CareReminderNotificationScheduler {
  Future<List<ReminderPermissionStatus>> checkWeakReminderPermissions();

  Future<List<ReminderPermissionStatus>> requestWeakReminderPermissions();

  Future<List<ReminderPermissionStatus>> checkStrongReminderPermissions();

  Future<List<ReminderPermissionStatus>> requestStrongReminderPermissions();

  Future<void> openReminderPermissionSettings(ReminderPermissionType type);

  Future<void> confirmReminderPermission(ReminderPermissionType type);

  Future<bool> shouldRequestBackgroundReminderPermission();

  Future<void> openBackgroundReminderPermissionSettings();

  Future<void> scheduleWeakReminder(CareReminder reminder);

  Future<void> scheduleStrongReminder(CareReminder reminder);

  Future<void> cancelReminder(String reminderId);
}
