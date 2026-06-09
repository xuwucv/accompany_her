class PetDto {
  const PetDto({
    required this.id,
    required this.name,
    required this.kind,
    required this.ageLabel,
    required this.nextCareLabel,
  });

  final String id;
  final String name;
  final String kind;
  final String ageLabel;
  final String nextCareLabel;
}
