import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/app_providers.dart';
import '../../application/use_cases/add_pet_use_case.dart';
import '../../application/use_cases/get_pets_use_case.dart';
import '../../domain/entities/pet.dart';

final addPetUseCaseProvider = Provider<AddPetUseCase>((ref) {
  return AddPetUseCase(ref.watch(petRepositoryProvider));
});

final getPetsUseCaseProvider = Provider<GetPetsUseCase>((ref) {
  return GetPetsUseCase(ref.watch(petRepositoryProvider));
});

final petsProvider = FutureProvider<List<Pet>>((ref) {
  return ref.watch(getPetsUseCaseProvider).call();
});
