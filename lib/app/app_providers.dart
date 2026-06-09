import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../core/media/app_image_picker.dart';
import '../core/notifications/local_notification_service.dart';
import '../core/storage/app_preferences.dart';
import '../features/care_reminders/data/datasources/local_care_reminder_datasource.dart';
import '../features/care_reminders/data/repositories/care_reminder_repository_impl.dart';
import '../features/care_reminders/data/services/local_care_reminder_notification_scheduler.dart';
import '../features/care_reminders/domain/repositories/care_reminder_repository.dart';
import '../features/care_reminders/domain/services/care_reminder_notification_scheduler.dart';
import '../features/care_records/data/datasources/local_care_record_datasource.dart';
import '../features/care_records/data/repositories/care_record_repository_impl.dart';
import '../features/care_records/domain/repositories/care_record_repository.dart';
import '../features/pets/data/datasources/local_pet_datasource.dart';
import '../features/pets/data/repositories/pet_repository_impl.dart';
import '../features/pets/domain/repositories/pet_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);

  return database;
});

final appPreferencesProvider = Provider<AppPreferences>((ref) {
  return AppPreferences.create();
});

final appImagePickerProvider = Provider<AppImagePicker>((ref) {
  return AppImagePicker();
});

final localNotificationServiceProvider = Provider<LocalNotificationService>((
  ref,
) {
  return LocalNotificationService(ref.watch(appPreferencesProvider));
});

final petDaoProvider = Provider<PetDao>((ref) {
  return ref.watch(appDatabaseProvider).petDao;
});

final careRecordDaoProvider = Provider<CareRecordDao>((ref) {
  return ref.watch(appDatabaseProvider).careRecordDao;
});

final careReminderDaoProvider = Provider<CareReminderDao>((ref) {
  return ref.watch(appDatabaseProvider).careReminderDao;
});

final petDatasourceProvider = Provider<LocalPetDatasource>((ref) {
  return LocalPetDatasource(ref.watch(petDaoProvider));
});

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepositoryImpl(ref.watch(petDatasourceProvider));
});

final careRecordDatasourceProvider = Provider<LocalCareRecordDatasource>((ref) {
  return LocalCareRecordDatasource(ref.watch(careRecordDaoProvider));
});

final careRecordRepositoryProvider = Provider<CareRecordRepository>((ref) {
  return CareRecordRepositoryImpl(ref.watch(careRecordDatasourceProvider));
});

final careReminderDatasourceProvider = Provider<LocalCareReminderDatasource>((
  ref,
) {
  return LocalCareReminderDatasource(ref.watch(careReminderDaoProvider));
});

final careReminderRepositoryProvider = Provider<CareReminderRepository>((ref) {
  return CareReminderRepositoryImpl(ref.watch(careReminderDatasourceProvider));
});

final careReminderNotificationSchedulerProvider =
    Provider<CareReminderNotificationScheduler>((ref) {
      return LocalCareReminderNotificationScheduler(
        ref.watch(localNotificationServiceProvider),
      );
    });
