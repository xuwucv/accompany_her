import '../../domain/entities/care_record.dart';
import '../dto/care_record_dto.dart';

extension CareRecordDtoMapper on CareRecordDto {
  CareRecord toEntity() {
    return CareRecord(
      id: id,
      petId: petId,
      petName: petName,
      typeKey: typeKey,
      typeLabel: typeLabel,
      detailLabel: detailLabel,
      note: note,
      recordedAt: recordedAt,
    );
  }
}

extension CareRecordEntityMapper on CareRecord {
  CareRecordDto toDto({required String id}) {
    return CareRecordDto(
      id: id,
      petId: petId,
      petName: petName,
      typeKey: typeKey,
      typeLabel: typeLabel,
      detailLabel: detailLabel,
      note: note,
      recordedAt: recordedAt,
    );
  }
}
