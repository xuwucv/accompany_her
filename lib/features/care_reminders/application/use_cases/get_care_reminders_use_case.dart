import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';

class GetCareRemindersUseCase {
  const GetCareRemindersUseCase(this._repository);

  final CareReminderRepository _repository;

  Future<List<CareReminder>> call() {
    return _repository.fetchPendingReminders();
  }

  Future<List<CareReminder>> reminded({int? limit, int? offset}) {
    return _repository.fetchRemindedReminders(limit: limit, offset: offset);
  }
}
