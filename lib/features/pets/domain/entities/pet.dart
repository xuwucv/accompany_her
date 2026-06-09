import 'dart:typed_data';

class Pet {
  const Pet({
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
}
