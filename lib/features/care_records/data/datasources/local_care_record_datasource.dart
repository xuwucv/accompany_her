import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../dto/care_record_dto.dart';

class LocalCareRecordDatasource {
  const LocalCareRecordDatasource();

  static const _recordsKey = 'care_records.items';

  Future<List<CareRecordDto>> fetchRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedRecords = prefs.getStringList(_recordsKey) ?? const [];
    final records = encodedRecords
        .map(
          (record) => CareRecordDto.fromJson(
            jsonDecode(record) as Map<String, Object?>,
          ),
        )
        .toList(growable: false);

    return [...records]..sort((a, b) => b.recordedAt.compareTo(a.recordedAt));
  }

  Future<void> addRecord(CareRecordDto record) async {
    final prefs = await SharedPreferences.getInstance();
    final records = await fetchRecords();
    final nextId = 'care-record-${DateTime.now().microsecondsSinceEpoch}';
    final nextRecord = CareRecordDto(
      id: nextId,
      petId: record.petId,
      petName: record.petName,
      typeKey: record.typeKey,
      typeLabel: record.typeLabel,
      detailLabel: record.detailLabel,
      note: record.note,
      recordedAt: record.recordedAt,
    );
    final nextRecords = [
      nextRecord,
      ...records,
    ].map((item) => jsonEncode(item.toJson())).toList(growable: false);

    await prefs.setStringList(_recordsKey, nextRecords);
  }
}
