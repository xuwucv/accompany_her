import '../entities/care_reminder.dart';

abstract class CareReminderNotificationScheduler {
  Future<bool> requestWeakReminderPermission();

  Future<void> openWeakReminderPermissionSettings();

  Future<void> scheduleWeakReminder(CareReminder reminder);
}
