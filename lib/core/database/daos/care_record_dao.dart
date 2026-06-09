part of '../app_database.dart';

@DriftAccessor(tables: [CareRecords])
class CareRecordDao extends DatabaseAccessor<AppDatabase>
    with _$CareRecordDaoMixin {
  CareRecordDao(super.db);

  Future<List<CareRecordRow>> fetchCareRecords() {
    return (select(
      careRecords,
    )..orderBy([(record) => OrderingTerm.desc(record.recordedAt)])).get();
  }

  Future<void> addCareRecord(CareRecordsCompanion record) {
    return into(careRecords).insert(record);
  }
}
