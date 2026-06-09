import '../../domain/repositories/care_reminder_repository.dart';
import '../../domain/services/care_reminder_notification_scheduler.dart';

class DeleteCareReminderUseCase {
  const DeleteCareReminderUseCase(
    this._repository,
    this._notificationScheduler,
  );

  final CareReminderRepository _repository;
  final CareReminderNotificationScheduler _notificationScheduler;

  Future<void> call(String reminderId) async {
    await _repository.deleteReminder(reminderId);
    await _notificationScheduler.cancelReminder(reminderId);
  }
}
