import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../dto/care_reminder_dto.dart';

class LocalCareReminderDatasource {
  const LocalCareReminderDatasource(this._careReminderDao);

  final CareReminderDao _careReminderDao;

  Future<List<CareReminderDto>> fetchPendingReminders() async {
    final reminders = await _careReminderDao.fetchPendingReminders();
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
            isDone: reminder.isDone,
          );
        })
        .toList(growable: false);
  }

  Future<void> addReminder(CareReminderDto reminder) {
    final nextId = 'care-reminder-${DateTime.now().microsecondsSinceEpoch}';

    return _careReminderDao.addCareReminder(
      CareRemindersCompanion.insert(
        id: nextId,
        petId: reminder.petId,
        petName: reminder.petName,
        typeKey: reminder.typeKey,
        typeLabel: reminder.typeLabel,
        title: reminder.title,
        note: reminder.note,
        scheduledAt: reminder.scheduledAt,
        isDone: Value(reminder.isDone),
      ),
    );
  }
}
