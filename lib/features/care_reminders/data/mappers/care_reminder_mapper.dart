import '../../domain/entities/care_reminder.dart';
import '../dto/care_reminder_dto.dart';

extension CareReminderDtoMapper on CareReminderDto {
  CareReminder toEntity() {
    return CareReminder(
      id: id,
      petId: petId,
      petName: petName,
      typeKey: typeKey,
      typeLabel: typeLabel,
      title: title,
      note: note,
      scheduledAt: scheduledAt,
      reminderStrength: reminderStrength,
      recurrenceRule: recurrenceRule,
      isDone: isDone,
    );
  }
}

extension CareReminderEntityMapper on CareReminder {
  CareReminderDto toDto({required String id}) {
    return CareReminderDto(
      id: id,
      petId: petId,
      petName: petName,
      typeKey: typeKey,
      typeLabel: typeLabel,
      title: title,
      note: note,
      scheduledAt: scheduledAt,
      reminderStrength: reminderStrength,
      recurrenceRule: recurrenceRule,
      isDone: isDone,
    );
  }
}
