import '../../domain/entities/care_record.dart';
import '../../domain/repositories/care_record_repository.dart';
import '../datasources/local_care_record_datasource.dart';
import '../mappers/care_record_mapper.dart';

class CareRecordRepositoryImpl implements CareRecordRepository {
  const CareRecordRepositoryImpl(this._datasource);

  final LocalCareRecordDatasource _datasource;

  @override
  Future<List<CareRecord>> watchRecords() async {
    final records = await _datasource.fetchRecords();
    return records.map((record) => record.toEntity()).toList(growable: false);
  }

  @override
  Future<void> addRecord(CareRecord record) {
    return _datasource.addRecord(record.toDto(id: record.id));
  }
}
