import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/app_providers.dart';
import '../../application/use_cases/add_care_record_use_case.dart';
import '../../application/use_cases/get_care_records_use_case.dart';
import '../../domain/entities/care_record.dart';

final addCareRecordUseCaseProvider = Provider<AddCareRecordUseCase>((ref) {
  return AddCareRecordUseCase(ref.watch(careRecordRepositoryProvider));
});

final getCareRecordsUseCaseProvider = Provider<GetCareRecordsUseCase>((ref) {
  return GetCareRecordsUseCase(ref.watch(careRecordRepositoryProvider));
});

final careRecordsProvider = FutureProvider<List<CareRecord>>((ref) {
  return ref.watch(getCareRecordsUseCaseProvider).call();
});
