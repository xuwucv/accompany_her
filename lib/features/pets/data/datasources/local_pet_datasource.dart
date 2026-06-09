import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../dto/pet_dto.dart';

class LocalPetDatasource {
  const LocalPetDatasource();

  static const _petsKey = 'pets.items';

  Future<List<PetDto>> fetchPets() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedPets = prefs.getStringList(_petsKey) ?? const [];

    return encodedPets
        .map((pet) => PetDto.fromJson(jsonDecode(pet) as Map<String, Object?>))
        .toList(growable: false);
  }

  Future<void> addPet(PetDto pet) async {
    final prefs = await SharedPreferences.getInstance();
    final pets = await fetchPets();
    final nextId = 'pet-${DateTime.now().microsecondsSinceEpoch}';
    final nextPet = PetDto(
      id: nextId,
      name: pet.name,
      speciesKey: pet.speciesKey,
      kind: pet.kind,
      ageLabel: pet.ageLabel,
      nextCareLabel: pet.nextCareLabel,
      avatarKey: pet.avatarKey,
      avatarBytes: pet.avatarBytes,
    );
    final nextPets = [
      ...pets,
      nextPet,
    ].map((item) => jsonEncode(item.toJson())).toList(growable: false);

    await prefs.setStringList(_petsKey, nextPets);
  }
}
