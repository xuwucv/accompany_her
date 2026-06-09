import 'package:drift/drift.dart';

import 'connection/database_connection.dart';

part 'app_database.g.dart';
part 'daos/care_record_dao.dart';
part 'daos/care_reminder_dao.dart';
part 'daos/pet_dao.dart';
part 'tables/care_records_table.dart';
part 'tables/care_reminders_table.dart';
part 'tables/pets_table.dart';

@DriftDatabase(
  tables: [Pets, CareRecords, CareReminders],
  daos: [PetDao, CareRecordDao, CareReminderDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openDatabaseConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.createTable(careReminders);
        }
        if (from < 3) {
          await m.addColumn(careReminders, careReminders.reminderStrength);
        }
        if (from < 4) {
          await m.addColumn(careReminders, careReminders.recurrenceRule);
        }
      },
    );
  }
}
