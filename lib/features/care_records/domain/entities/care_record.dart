class CareRecord {
  const CareRecord({
    required this.id,
    required this.petId,
    required this.petName,
    required this.typeKey,
    required this.typeLabel,
    required this.detailLabel,
    required this.note,
    required this.recordedAt,
  });

  final String id;
  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String detailLabel;
  final String note;
  final DateTime recordedAt;
}
