import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/pets/data/datasources/in_memory_pet_datasource.dart';
import '../features/pets/data/repositories/pet_repository_impl.dart';
import '../features/pets/domain/repositories/pet_repository.dart';

final petDatasourceProvider = Provider<InMemoryPetDatasource>((ref) {
  return InMemoryPetDatasource.seeded();
});

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepositoryImpl(ref.watch(petDatasourceProvider));
});
