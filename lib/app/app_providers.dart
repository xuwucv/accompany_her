import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/care_records/data/datasources/local_care_record_datasource.dart';
import '../features/care_records/data/repositories/care_record_repository_impl.dart';
import '../features/care_records/domain/repositories/care_record_repository.dart';
import '../features/pets/data/datasources/local_pet_datasource.dart';
import '../features/pets/data/repositories/pet_repository_impl.dart';
import '../features/pets/domain/repositories/pet_repository.dart';

final petDatasourceProvider = Provider<LocalPetDatasource>((ref) {
  return const LocalPetDatasource();
});

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepositoryImpl(ref.watch(petDatasourceProvider));
});

final careRecordDatasourceProvider = Provider<LocalCareRecordDatasource>((ref) {
  return const LocalCareRecordDatasource();
});

final careRecordRepositoryProvider = Provider<CareRecordRepository>((ref) {
  return CareRecordRepositoryImpl(ref.watch(careRecordDatasourceProvider));
});
