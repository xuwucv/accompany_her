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
    if (reminder.reminderStrength == 'weak') {
      final permissions = await _notificationScheduler
          .checkWeakReminderPermissions();
      final blockingMissingPermissions = permissions
          .where((permission) {
            return permission.blocksSaving && !permission.isGranted;
          })
          .toList(growable: false);
      if (blockingMissingPermissions.isNotEmpty) {
        throw CareReminderPermissionDeniedException(permissions);
      }

      await _repository.updateReminder(reminder);
      await _notificationScheduler.scheduleWeakReminder(reminder);
      return;
    }

    await _repository.updateReminder(reminder);
    await _notificationScheduler.cancelReminder(reminder.id);
  }
}
