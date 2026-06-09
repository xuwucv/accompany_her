import '../../domain/entities/pet.dart';
import '../dto/pet_dto.dart';

extension PetDtoMapper on PetDto {
  Pet toEntity() {
    return Pet(
      id: id,
      name: name,
      kind: kind,
      ageLabel: ageLabel,
      nextCareLabel: nextCareLabel,
    );
  }
}
