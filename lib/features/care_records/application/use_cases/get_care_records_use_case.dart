import '../../domain/entities/care_record.dart';
import '../../domain/repositories/care_record_repository.dart';

class GetCareRecordsUseCase {
  const GetCareRecordsUseCase(this._repository);

  final CareRecordRepository _repository;

  Future<List<CareRecord>> call() {
    return _repository.watchRecords();
  }
}
