import '../entities/pet.dart';

abstract interface class PetRepository {
  Future<List<Pet>> watchPets();

  Future<void> addPet(Pet pet);
}
