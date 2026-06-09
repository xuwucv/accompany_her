import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../dto/pet_dto.dart';

class LocalPetDatasource {
  const LocalPetDatasource(this._petDao);

  final PetDao _petDao;

  Future<List<PetDto>> fetchPets() async {
    final pets = await _petDao.fetchPets();
    return pets
        .map(
          (pet) => PetDto(
            id: pet.id,
            name: pet.name,
            speciesKey: pet.speciesKey,
            kind: pet.kind,
            ageLabel: pet.ageLabel,
            birthMonth: pet.birthMonth,
            nextCareLabel: pet.nextCareLabel,
            avatarKey: pet.avatarKey,
            avatarBytes: pet.avatarBytes,
          ),
        )
        .toList(growable: false);
  }

  Future<void> addPet(PetDto pet) async {
    final nextId = 'pet-${DateTime.now().microsecondsSinceEpoch}';

    return _petDao.addPet(
      PetsCompanion.insert(
        id: nextId,
        name: pet.name,
        speciesKey: pet.speciesKey,
        kind: pet.kind,
        ageLabel: pet.ageLabel,
        birthMonth: Value(pet.birthMonth),
        nextCareLabel: pet.nextCareLabel,
        avatarKey: pet.avatarKey,
        avatarBytes: Value(pet.avatarBytes),
      ),
    );
  }
}
