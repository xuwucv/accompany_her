import '../entities/care_reminder.dart';

abstract interface class CareReminderRepository {
  Future<List<CareReminder>> fetchPendingReminders();

  Future<List<CareReminder>> fetchRemindedReminders({int? limit, int? offset});

  Future<void> addReminder(CareReminder reminder);

  Future<void> updateReminder(CareReminder reminder);

  Future<void> deleteReminder(String reminderId);

  Future<void> deleteRemindedReminders();
}
