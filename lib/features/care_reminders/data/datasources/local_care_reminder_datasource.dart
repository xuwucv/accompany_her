import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../dto/care_reminder_dto.dart';

class LocalCareReminderDatasource {
  const LocalCareReminderDatasource(this._careReminderDao);

  final CareReminderDao _careReminderDao;

  Future<List<CareReminderDto>> fetchPendingReminders() async {
    final reminders = await _careReminderDao.fetchPendingReminders();
    return _toDtos(reminders);
  }

  Future<List<CareReminderDto>> fetchRemindedReminders({
    int? limit,
    int? offset,
  }) async {
    final reminders = await _careReminderDao.fetchRemindedReminders(
      limit: limit,
      offset: offset,
    );
    return _toDtos(reminders);
  }

  List<CareReminderDto> _toDtos(List<CareReminderRow> reminders) {
    return reminders
        .map((reminder) {
          return CareReminderDto(
            id: reminder.id,
            petId: reminder.petId,
            petName: reminder.petName,
            typeKey: reminder.typeKey,
            typeLabel: reminder.typeLabel,
            title: reminder.title,
            note: reminder.note,
            scheduledAt: reminder.scheduledAt,
            reminderStrength: reminder.reminderStrength,
            recurrenceRule: reminder.recurrenceRule,
            isDone: reminder.isDone,
          );
        })
        .toList(growable: false);
  }

  Future<void> addReminder(CareReminderDto reminder) {
    final nextId = reminder.id.isEmpty
        ? 'care-reminder-${DateTime.now().microsecondsSinceEpoch}'
        : reminder.id;

    return _careReminderDao.addCareReminder(_toCompanion(reminder, id: nextId));
  }

  Future<void> updateReminder(CareReminderDto reminder) {
    return _careReminderDao.updateCareReminder(
      reminder.id,
      _toCompanion(reminder, id: reminder.id),
    );
  }

  Future<void> deleteReminder(String reminderId) {
    return _careReminderDao.deleteCareReminder(reminderId);
  }

  Future<void> deleteRemindedReminders() {
    return _careReminderDao.deleteRemindedReminders();
  }

  CareRemindersCompanion _toCompanion(
    CareReminderDto reminder, {
    required String id,
  }) {
    return CareRemindersCompanion.insert(
      id: id,
      petId: reminder.petId,
      petName: reminder.petName,
      typeKey: reminder.typeKey,
      typeLabel: reminder.typeLabel,
      title: reminder.title,
      note: reminder.note,
      scheduledAt: reminder.scheduledAt,
      reminderStrength: Value(reminder.reminderStrength),
      recurrenceRule: Value(reminder.recurrenceRule),
      isDone: Value(reminder.isDone),
    );
  }
}
