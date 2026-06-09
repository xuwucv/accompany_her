import '../entities/care_record.dart';

abstract interface class CareRecordRepository {
  Future<List<CareRecord>> watchRecords();

  Future<void> addRecord(CareRecord record);
}
