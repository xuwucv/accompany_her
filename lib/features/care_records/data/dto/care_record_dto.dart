class CareRecordDto {
  const CareRecordDto({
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

  factory CareRecordDto.fromJson(Map<String, Object?> json) {
    return CareRecordDto(
      id: json['id'] as String,
      petId: json['petId'] as String,
      petName: json['petName'] as String,
      typeKey: json['typeKey'] as String,
      typeLabel: json['typeLabel'] as String,
      detailLabel: json['detailLabel'] as String,
      note: json['note'] as String? ?? '',
      recordedAt: DateTime.parse(json['recordedAt'] as String),
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'petId': petId,
      'petName': petName,
      'typeKey': typeKey,
      'typeLabel': typeLabel,
      'detailLabel': detailLabel,
      'note': note,
      'recordedAt': recordedAt.toIso8601String(),
    };
  }
}
