part of '../app_database.dart';

@DriftAccessor(tables: [Pets])
class PetDao extends DatabaseAccessor<AppDatabase> with _$PetDaoMixin {
  PetDao(super.db);

  Future<List<PetRow>> fetchPets() {
    return select(pets).get();
  }

  Future<void> addPet(PetsCompanion pet) {
    return into(pets).insert(pet);
  }
}
