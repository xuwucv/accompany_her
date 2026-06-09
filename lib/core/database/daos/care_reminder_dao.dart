part of '../app_database.dart';

@DriftAccessor(tables: [CareReminders])
class CareReminderDao extends DatabaseAccessor<AppDatabase>
    with _$CareReminderDaoMixin {
  CareReminderDao(super.db);

  Future<List<CareReminderRow>> fetchPendingReminders() {
    final cutoff = _currentMinute();

    return (select(careReminders)
          ..where(
            (reminder) =>
                reminder.isDone.equals(false) &
                (reminder.recurrenceRule.equals('once').not() |
                    reminder.scheduledAt.isBiggerOrEqualValue(cutoff)),
          )
          ..orderBy([(reminder) => OrderingTerm.asc(reminder.scheduledAt)]))
        .get();
  }

  Future<List<CareReminderRow>> fetchRemindedReminders({
    int? limit,
    int? offset,
  }) {
    final cutoff = _currentMinute();
    final query = select(careReminders)
      ..where(
        (reminder) =>
            reminder.isDone.equals(true) |
            (reminder.recurrenceRule.equals('once') &
                reminder.scheduledAt.isSmallerThanValue(cutoff)),
      )
      ..orderBy([(reminder) => OrderingTerm.desc(reminder.scheduledAt)]);

    if (limit != null) {
      query.limit(limit, offset: offset);
    }

    return query.get();
  }

  Future<void> addCareReminder(CareRemindersCompanion reminder) {
    return into(careReminders).insert(reminder);
  }

  Future<void> updateCareReminder(
    String reminderId,
    CareRemindersCompanion reminder,
  ) {
    return (update(careReminders)
          ..where((currentReminder) => currentReminder.id.equals(reminderId)))
        .write(reminder);
  }

  Future<void> deleteCareReminder(String reminderId) {
    return (delete(
      careReminders,
    )..where((reminder) => reminder.id.equals(reminderId))).go();
  }

  Future<void> deleteRemindedReminders() {
    final cutoff = _currentMinute();

    return (delete(careReminders)..where(
          (reminder) =>
              reminder.isDone.equals(true) |
              (reminder.recurrenceRule.equals('once') &
                  reminder.scheduledAt.isSmallerThanValue(cutoff)),
        ))
        .go();
  }

  DateTime _currentMinute() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, now.hour, now.minute);
  }
}
