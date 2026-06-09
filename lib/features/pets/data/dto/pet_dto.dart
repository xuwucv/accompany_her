import 'dart:typed_data';
import 'dart:convert';

class PetDto {
  const PetDto({
    required this.id,
    required this.name,
    required this.speciesKey,
    required this.kind,
    required this.ageLabel,
    this.birthMonth,
    required this.nextCareLabel,
    required this.avatarKey,
    this.avatarBytes,
  });

  final String id;
  final String name;
  final String speciesKey;
  final String kind;
  final String ageLabel;
  final DateTime? birthMonth;
  final String nextCareLabel;
  final String avatarKey;
  final Uint8List? avatarBytes;

  factory PetDto.fromJson(Map<String, Object?> json) {
    final avatarBase64 = json['avatarBytes'] as String?;

    return PetDto(
      id: json['id'] as String,
      name: json['name'] as String,
      speciesKey: json['speciesKey'] as String,
      kind: json['kind'] as String,
      ageLabel: json['ageLabel'] as String,
      birthMonth: json['birthMonth'] == null
          ? null
          : DateTime.parse(json['birthMonth'] as String),
      nextCareLabel: json['nextCareLabel'] as String,
      avatarKey: json['avatarKey'] as String,
      avatarBytes: avatarBase64 == null ? null : base64Decode(avatarBase64),
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'speciesKey': speciesKey,
      'kind': kind,
      'ageLabel': ageLabel,
      'birthMonth': birthMonth?.toIso8601String(),
      'nextCareLabel': nextCareLabel,
      'avatarKey': avatarKey,
      'avatarBytes': avatarBytes == null ? null : base64Encode(avatarBytes!),
    };
  }
}
