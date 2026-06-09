import '../../../../core/database/app_database.dart';
import '../dto/care_record_dto.dart';

class LocalCareRecordDatasource {
  const LocalCareRecordDatasource(this._careRecordDao);

  final CareRecordDao _careRecordDao;

  Future<List<CareRecordDto>> fetchRecords() async {
    final records = await _careRecordDao.fetchCareRecords();
    return records
        .map((record) {
          return CareRecordDto(
            id: record.id,
            petId: record.petId,
            petName: record.petName,
            typeKey: record.typeKey,
            typeLabel: record.typeLabel,
            detailLabel: record.detailLabel,
            note: record.note,
            recordedAt: record.recordedAt,
          );
        })
        .toList(growable: false);
  }

  Future<void> addRecord(CareRecordDto record) async {
    final nextId = 'care-record-${DateTime.now().microsecondsSinceEpoch}';

    return _careRecordDao.addCareRecord(
      CareRecordsCompanion.insert(
        id: nextId,
        petId: record.petId,
        petName: record.petName,
        typeKey: record.typeKey,
        typeLabel: record.typeLabel,
        detailLabel: record.detailLabel,
        note: record.note,
        recordedAt: record.recordedAt,
      ),
    );
  }
}
