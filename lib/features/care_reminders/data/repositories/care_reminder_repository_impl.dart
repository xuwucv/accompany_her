import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';
import '../datasources/local_care_reminder_datasource.dart';
import '../mappers/care_reminder_mapper.dart';

class CareReminderRepositoryImpl implements CareReminderRepository {
  const CareReminderRepositoryImpl(this._datasource);

  final LocalCareReminderDatasource _datasource;

  @override
  Future<List<CareReminder>> fetchPendingReminders() async {
    final reminders = await _datasource.fetchPendingReminders();
    return reminders
        .map((reminder) => reminder.toEntity())
        .toList(growable: false);
  }

  @override
  Future<List<CareReminder>> fetchRemindedReminders({
    int? limit,
    int? offset,
  }) async {
    final reminders = await _datasource.fetchRemindedReminders(
      limit: limit,
      offset: offset,
    );
    return reminders
        .map((reminder) => reminder.toEntity())
        .toList(growable: false);
  }

  @override
  Future<void> addReminder(CareReminder reminder) {
    return _datasource.addReminder(reminder.toDto(id: reminder.id));
  }

  @override
  Future<void> updateReminder(CareReminder reminder) {
    return _datasource.updateReminder(reminder.toDto(id: reminder.id));
  }

  @override
  Future<void> deleteReminder(String reminderId) {
    return _datasource.deleteReminder(reminderId);
  }

  @override
  Future<void> deleteRemindedReminders() {
    return _datasource.deleteRemindedReminders();
  }
}
