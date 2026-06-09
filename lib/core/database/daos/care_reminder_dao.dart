part of '../app_database.dart';

@DriftAccessor(tables: [CareReminders])
class CareReminderDao extends DatabaseAccessor<AppDatabase>
    with _$CareReminderDaoMixin {
  CareReminderDao(super.db);

  Future<List<CareReminderRow>> fetchPendingReminders() {
    return (select(careReminders)
          ..where((reminder) => reminder.isDone.equals(false))
          ..orderBy([(reminder) => OrderingTerm.asc(reminder.scheduledAt)]))
        .get();
  }

  Future<void> addCareReminder(CareRemindersCompanion reminder) {
    return into(careReminders).insert(reminder);
  }
}
