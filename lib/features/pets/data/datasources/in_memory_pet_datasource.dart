import '../dto/pet_dto.dart';

class InMemoryPetDatasource {
  const InMemoryPetDatasource(this._pets);

  factory InMemoryPetDatasource.seeded() {
    return InMemoryPetDatasource([
      PetDto(
        id: 'pet-1',
        name: '奶盖',
        speciesKey: 'cat',
        kind: '英短',
        ageLabel: '2 岁 4 个月',
        nextCareLabel: '今晚 20:00 驱虫提醒',
        avatarKey: 'cat',
      ),
      PetDto(
        id: 'pet-2',
        name: '豆包',
        speciesKey: 'dog',
        kind: '柯基',
        ageLabel: '1 岁 8 个月',
        nextCareLabel: '周五 10:30 洗澡',
        avatarKey: 'dog',
      ),
    ]);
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
