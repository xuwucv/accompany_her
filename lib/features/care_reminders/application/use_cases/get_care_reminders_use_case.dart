import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';

class GetCareRemindersUseCase {
  const GetCareRemindersUseCase(this._repository);

  final CareReminderRepository _repository;

  Future<List<CareReminder>> call() {
    return _repository.watchPendingReminders();
  }

  Future<List<CareReminder>> reminded() {
    return _repository.watchRemindedReminders();
  }
}
