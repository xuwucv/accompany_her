import '../../domain/entities/care_reminder.dart';
import '../../domain/repositories/care_reminder_repository.dart';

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
  });

  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String title;
  final String note;
  final DateTime scheduledAt;
  final String reminderStrength;
}

class AddCareReminderUseCase {
  const AddCareReminderUseCase(this._repository);

  final CareReminderRepository _repository;

  Future<void> call(AddCareReminderInput input) {
    final reminder = CareReminder(
      id: '',
      petId: input.petId,
      petName: input.petName,
      typeKey: input.typeKey,
      typeLabel: input.typeLabel,
      title: input.title,
      note: input.note,
      scheduledAt: input.scheduledAt,
      reminderStrength: input.reminderStrength,
      isDone: false,
    );

    return _repository.addReminder(reminder);
  }
}
