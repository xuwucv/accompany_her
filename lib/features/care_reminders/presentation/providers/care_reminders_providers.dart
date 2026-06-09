import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/app_providers.dart';
import '../../application/use_cases/add_care_reminder_use_case.dart';
import '../../application/use_cases/delete_care_reminder_use_case.dart';
import '../../application/use_cases/get_care_reminders_use_case.dart';
import '../../application/use_cases/update_care_reminder_use_case.dart';
import '../../domain/entities/care_reminder.dart';

final addCareReminderUseCaseProvider = Provider<AddCareReminderUseCase>((ref) {
  return AddCareReminderUseCase(
    ref.watch(careReminderRepositoryProvider),
    ref.watch(careReminderNotificationSchedulerProvider),
  );
});

final getCareRemindersUseCaseProvider = Provider<GetCareRemindersUseCase>((
  ref,
) {
  return GetCareRemindersUseCase(ref.watch(careReminderRepositoryProvider));
});

final updateCareReminderUseCaseProvider = Provider<UpdateCareReminderUseCase>((
  ref,
) {
  return UpdateCareReminderUseCase(
    ref.watch(careReminderRepositoryProvider),
    ref.watch(careReminderNotificationSchedulerProvider),
  );
});

final deleteCareReminderUseCaseProvider = Provider<DeleteCareReminderUseCase>((
  ref,
) {
  return DeleteCareReminderUseCase(
    ref.watch(careReminderRepositoryProvider),
    ref.watch(careReminderNotificationSchedulerProvider),
  );
});

final careRemindersProvider = FutureProvider<List<CareReminder>>((ref) {
  return ref.watch(getCareRemindersUseCaseProvider).call();
});

final remindedCareRemindersProvider = FutureProvider<List<CareReminder>>((ref) {
  return ref.watch(getCareRemindersUseCaseProvider).reminded();
});

final recentRemindedCareRemindersProvider = FutureProvider<List<CareReminder>>((
  ref,
) {
  return ref.watch(getCareRemindersUseCaseProvider).reminded(limit: 5);
});
