class CareReminderDto {
  const CareReminderDto({
    required this.id,
    required this.petId,
    required this.petName,
    required this.typeKey,
    required this.typeLabel,
    required this.title,
    required this.note,
    required this.scheduledAt,
    required this.reminderStrength,
    required this.recurrenceRule,
    required this.isDone,
  });

  final String id;
  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String title;
  final String note;
  final DateTime scheduledAt;
  final String reminderStrength;
  final String recurrenceRule;
  final bool isDone;
}
