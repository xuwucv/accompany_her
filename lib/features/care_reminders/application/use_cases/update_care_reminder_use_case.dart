import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';
import '../../domain/services/care_reminder_notification_scheduler.dart';
import 'add_care_reminder_use_case.dart';

class UpdateCareReminderUseCase {
  const UpdateCareReminderUseCase(
    this._repository,
    this._notificationScheduler,
  );

  final CareReminderRepository _repository;
  final CareReminderNotificationScheduler _notificationScheduler;

  Future<void> call(CareReminder reminder) async {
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

    await _repository.updateReminder(reminder);
    await _notificationScheduler.cancelReminder(reminder.id);
    if (reminder.reminderStrength == 'strong') {
      await _notificationScheduler.scheduleStrongReminder(reminder);
    } else {
      await _notificationScheduler.scheduleWeakReminder(reminder);
    }
  }
}
