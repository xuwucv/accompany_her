import '../dto/pet_dto.dart';

class InMemoryPetDatasource {
  const InMemoryPetDatasource(this._pets);

  factory InMemoryPetDatasource.seeded() {
    return const InMemoryPetDatasource([
      PetDto(
        id: 'pet-1',
        name: '奶盖',
        kind: '英短',
        ageLabel: '2 岁 4 个月',
        nextCareLabel: '今晚 20:00 驱虫提醒',
      ),
      PetDto(
        id: 'pet-2',
        name: '豆包',
        kind: '柯基',
        ageLabel: '1 岁 8 个月',
        nextCareLabel: '周五 10:30 洗澡',
      ),
    ]);
  }

  final List<PetDto> _pets;

  Future<List<PetDto>> fetchPets() async {
    return _pets;
  }
}
