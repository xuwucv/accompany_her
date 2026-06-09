import '../dto/pet_dto.dart';

class InMemoryPetDatasource {
  const InMemoryPetDatasource(this._pets);

  factory InMemoryPetDatasource.seeded() {
    return InMemoryPetDatasource([]);
  }

  final List<PetDto> _pets;

  Future<List<PetDto>> fetchPets() async {
    return List.unmodifiable(_pets);
  }

  Future<void> addPet(PetDto pet) async {
    final id = 'pet-${_pets.length + 1}';
    _pets.add(
      PetDto(
        id: id,
        name: pet.name,
        speciesKey: pet.speciesKey,
        kind: pet.kind,
        ageLabel: pet.ageLabel,
        nextCareLabel: pet.nextCareLabel,
        avatarKey: pet.avatarKey,
        avatarBytes: pet.avatarBytes,
      ),
    );
  }
}
