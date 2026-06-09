import 'dart:typed_data';

import '../../domain/entities/pet.dart';
import '../../domain/repositories/pet_repository.dart';

class AddPetUseCase {
  const AddPetUseCase(this._repository);

  final PetRepository _repository;

  Future<void> call(AddPetInput input) {
    final pet = Pet(
      id: '',
      name: input.name,
      speciesKey: input.speciesKey,
      kind: input.kind,
      ageLabel: input.ageLabel,
      birthMonth: input.birthMonth,
      nextCareLabel: input.nextCareLabel,
      avatarKey: input.avatarKey,
      avatarBytes: input.avatarBytes,
    );

    return _repository.addPet(pet);
  }
}

class AddPetInput {
  const AddPetInput({
    required this.name,
    required this.speciesKey,
    required this.kind,
    required this.ageLabel,
    required this.birthMonth,
    required this.nextCareLabel,
    required this.avatarKey,
    this.avatarBytes,
  });

  final String name;
  final String speciesKey;
  final String kind;
  final String ageLabel;
  final DateTime birthMonth;
  final String nextCareLabel;
  final String avatarKey;
  final Uint8List? avatarBytes;
}
