import 'package:drift/drift.dart';

import 'connection/database_connection.dart';

part 'app_database.g.dart';
part 'daos/care_record_dao.dart';
part 'daos/pet_dao.dart';
part 'tables/care_records_table.dart';
part 'tables/pets_table.dart';

@DriftDatabase(tables: [Pets, CareRecords], daos: [PetDao, CareRecordDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openDatabaseConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}
