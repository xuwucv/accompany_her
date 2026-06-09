import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';
import '../datasources/local_care_reminder_datasource.dart';
import '../mappers/care_reminder_mapper.dart';

class CareReminderRepositoryImpl implements CareReminderRepository {
  const CareReminderRepositoryImpl(this._datasource);

  final LocalCareReminderDatasource _datasource;

  @override
  Future<List<CareReminder>> watchPendingReminders() async {
    final reminders = await _datasource.fetchPendingReminders();
    return reminders
        .map((reminder) => reminder.toEntity())
        .toList(growable: false);
  }

  @override
  Future<List<CareReminder>> watchRemindedReminders() async {
    final reminders = await _datasource.fetchRemindedReminders();
    return reminders
        .map((reminder) => reminder.toEntity())
        .toList(growable: false);
  }

  @override
  Future<void> addReminder(CareReminder reminder) {
    return _datasource.addReminder(reminder.toDto(id: reminder.id));
  }
}
