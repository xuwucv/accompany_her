import 'dart:typed_data';

class PetDto {
  const PetDto({
    required this.id,
    required this.name,
    required this.speciesKey,
    required this.kind,
    required this.ageLabel,
    required this.nextCareLabel,
    required this.avatarKey,
    this.avatarBytes,
  });

  final String id;
  final String name;
  final String speciesKey;
  final String kind;
  final String ageLabel;
  final String nextCareLabel;
  final String avatarKey;
  final Uint8List? avatarBytes;
}
