import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';
import '../../domain/services/care_reminder_notification_scheduler.dart';

class CareReminderPermissionDeniedException implements Exception {
  const CareReminderPermissionDeniedException(this.permissions);

  final List<ReminderPermissionStatus> permissions;
}

class AddCareReminderInput {
  const AddCareReminderInput({
    required this.petId,
    required this.petName,
    required this.typeKey,
    required this.typeLabel,
    required this.title,
    required this.note,
    required this.scheduledAt,
    required this.reminderStrength,
    required this.recurrenceRule,
  });

  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String title;
  final String note;
  final DateTime scheduledAt;
  final String reminderStrength;
  final String recurrenceRule;
}

class AddCareReminderUseCase {
  const AddCareReminderUseCase(this._repository, this._notificationScheduler);

  final CareReminderRepository _repository;
  final CareReminderNotificationScheduler _notificationScheduler;

  Future<void> call(AddCareReminderInput input) async {
    final reminder = CareReminder(
      id: 'care-reminder-${DateTime.now().microsecondsSinceEpoch}',
      petId: input.petId,
      petName: input.petName,
      typeKey: input.typeKey,
      typeLabel: input.typeLabel,
      title: input.title,
      note: input.note,
      scheduledAt: input.scheduledAt,
      reminderStrength: input.reminderStrength,
      recurrenceRule: input.recurrenceRule,
      isDone: false,
    );

    final permissions = reminder.reminderStrength == 'strong'
        ? await _notificationScheduler.checkStrongReminderPermissions()
        : await _notificationScheduler.checkWeakReminderPermissions();
    final blockingMissingPermissions = permissions
        .where((permission) {
          return permission.blocksSaving && !permission.isGranted;
        })
        .toList(growable: false);
    if (blockingMissingPermissions.isNotEmpty) {
      throw CareReminderPermissionDeniedException(permissions);
    }

    await _repository.addReminder(reminder);
    if (reminder.reminderStrength == 'strong') {
      await _notificationScheduler.scheduleStrongReminder(reminder);
    } else {
      await _notificationScheduler.scheduleWeakReminder(reminder);
    }
  }
}
