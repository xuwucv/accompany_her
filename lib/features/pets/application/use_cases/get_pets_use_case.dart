import '../../domain/entities/pet.dart';
import '../../domain/repositories/pet_repository.dart';

class GetPetsUseCase {
  const GetPetsUseCase(this._repository);

  final PetRepository _repository;

  Future<List<Pet>> call() {
    return _repository.watchPets();
  }
}
