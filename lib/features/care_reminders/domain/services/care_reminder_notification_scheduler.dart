import '../entities/care_reminder.dart';

abstract class CareReminderNotificationScheduler {
  Future<void> scheduleWeakReminder(CareReminder reminder);
}
