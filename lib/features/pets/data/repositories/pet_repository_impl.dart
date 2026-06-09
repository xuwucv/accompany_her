import '../../domain/entities/pet.dart';
import '../../domain/repositories/pet_repository.dart';
import '../datasources/in_memory_pet_datasource.dart';
import '../mappers/pet_mapper.dart';

class PetRepositoryImpl implements PetRepository {
  const PetRepositoryImpl(this._datasource);

  final InMemoryPetDatasource _datasource;

  @override
  Future<List<Pet>> watchPets() async {
    final pets = await _datasource.fetchPets();
    return pets.map((pet) => pet.toEntity()).toList(growable: false);
  }

  @override
  Future<void> addPet(Pet pet) {
    return _datasource.addPet(pet.toDto(id: pet.id));
  }
}
