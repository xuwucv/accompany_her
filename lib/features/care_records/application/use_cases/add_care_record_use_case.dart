import '../../domain/entities/care_record.dart';
import '../../domain/repositories/care_record_repository.dart';

class AddCareRecordInput {
  const AddCareRecordInput({
    required this.petId,
    required this.petName,
    required this.typeKey,
    required this.typeLabel,
    required this.detailLabel,
    required this.note,
    required this.recordedAt,
  });

  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String detailLabel;
  final String note;
  final DateTime recordedAt;
}

class AddCareRecordUseCase {
  const AddCareRecordUseCase(this._repository);

  final CareRecordRepository _repository;

  Future<void> call(AddCareRecordInput input) {
    final record = CareRecord(
      id: '',
      petId: input.petId,
      petName: input.petName,
      typeKey: input.typeKey,
      typeLabel: input.typeLabel,
      detailLabel: input.detailLabel,
      note: input.note,
      recordedAt: input.recordedAt,
    );

    return _repository.addRecord(record);
  }
}
