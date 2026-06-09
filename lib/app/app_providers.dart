import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../features/care_records/data/datasources/local_care_record_datasource.dart';
import '../features/care_records/data/repositories/care_record_repository_impl.dart';
import '../features/care_records/domain/repositories/care_record_repository.dart';
import '../features/pets/data/datasources/local_pet_datasource.dart';
import '../features/pets/data/repositories/pet_repository_impl.dart';
import '../features/pets/domain/repositories/pet_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);

  return database;
});

final petDaoProvider = Provider<PetDao>((ref) {
  return ref.watch(appDatabaseProvider).petDao;
});

final careRecordDaoProvider = Provider<CareRecordDao>((ref) {
  return ref.watch(appDatabaseProvider).careRecordDao;
});

final petDatasourceProvider = Provider<LocalPetDatasource>((ref) {
  return LocalPetDatasource(ref.watch(petDaoProvider));
});

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepositoryImpl(ref.watch(petDatasourceProvider));
});

final careRecordDatasourceProvider = Provider<LocalCareRecordDatasource>((ref) {
  return LocalCareRecordDatasource(ref.watch(careRecordDaoProvider));
});

final careRecordRepositoryProvider = Provider<CareRecordRepository>((ref) {
  return CareRecordRepositoryImpl(ref.watch(careRecordDatasourceProvider));
});
