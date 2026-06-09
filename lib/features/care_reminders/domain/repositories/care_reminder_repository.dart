import '../entities/care_reminder.dart';

abstract interface class CareReminderRepository {
  Future<List<CareReminder>> watchPendingReminders();

  Future<List<CareReminder>> watchRemindedReminders();

  Future<void> addReminder(CareReminder reminder);
}
