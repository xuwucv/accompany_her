import '../../domain/entities/pet.dart';
import '../dto/pet_dto.dart';

extension PetDtoMapper on PetDto {
  Pet toEntity() {
    return Pet(
      id: id,
      name: name,
      speciesKey: speciesKey,
      kind: kind,
      ageLabel: ageLabel,
      birthMonth: birthMonth,
      nextCareLabel: nextCareLabel,
      avatarKey: avatarKey,
      avatarBytes: avatarBytes,
    );
  }
}

extension PetEntityMapper on Pet {
  PetDto toDto({required String id}) {
    return PetDto(
      id: id,
      name: name,
      speciesKey: speciesKey,
      kind: kind,
      ageLabel: ageLabel,
      birthMonth: birthMonth,
      nextCareLabel: nextCareLabel,
      avatarKey: avatarKey,
      avatarBytes: avatarBytes,
    );
  }
}
