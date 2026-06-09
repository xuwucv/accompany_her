import 'package:chongji/app/app.dart';
import 'package:chongji/app/app_providers.dart';
import 'package:chongji/core/database/app_database.dart';
import 'package:chongji/features/care_reminders/domain/entities/care_reminder.dart';
import 'package:chongji/features/care_reminders/domain/services/care_reminder_notification_scheduler.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

AppDatabase createTestDatabase() {
  final database = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(database.close);

  return database;
}

extension ChongjiWidgetTester on WidgetTester {
  Future<void> pumpChongjiApp({
    AppDatabase? database,
    CareReminderNotificationScheduler? notificationScheduler,
  }) async {
    final appDatabase = database ?? createTestDatabase();

    await pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(appDatabase),
          careReminderNotificationSchedulerProvider.overrideWithValue(
            notificationScheduler ?? NoopCareReminderNotificationScheduler(),
          ),
        ],
        child: const ChongjiApp(),
      ),
    );
  }

  Future<void> addPet({String name = 'Nugget'}) async {
    await tap(find.byTooltip('Add pet'));
    await pumpFlowAnimation();

    await tap(find.text('Next'));
    await pumpFlowAnimation();

    await enterText(find.byType(EditableText), name);
    await tap(find.text('Next'));
    await pumpFlowAnimation();

    await tap(find.text('Next'));
    await pumpFlowAnimation();

    await tap(find.text('Next'));
    await pumpFlowAnimation();

    await tap(find.text('Save'));
    await pumpAndSettle();
  }

  Future<void> pumpFlowAnimation() async {
    await pump();
    await pump(const Duration(milliseconds: 500));
  }
}

class NoopCareReminderNotificationScheduler
    implements CareReminderNotificationScheduler {
  @override
  Future<List<ReminderPermissionStatus>> checkWeakReminderPermissions() async {
    return const [];
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestWeakReminderPermissions() async {
    return const [];
  }

  @override
  Future<List<ReminderPermissionStatus>>
  checkStrongReminderPermissions() async {
    return const [];
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestStrongReminderPermissions() async {
    return const [];
  }

  @override
  Future<void> openReminderPermissionSettings(
    ReminderPermissionType type,
  ) async {}

  @override
  Future<void> confirmReminderPermission(ReminderPermissionType type) async {}

  @override
  Future<bool> shouldRequestBackgroundReminderPermission() async => false;

  @override
  Future<void> openBackgroundReminderPermissionSettings() async {}

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) async {}

  @override
  Future<void> scheduleStrongReminder(CareReminder reminder) async {}

  @override
  Future<void> cancelReminder(String reminderId) async {}
}

class RecordingCareReminderNotificationScheduler
    implements CareReminderNotificationScheduler {
  RecordingCareReminderNotificationScheduler({
    this.permissionStatuses = const [],
  });

  final List<ReminderPermissionStatus> permissionStatuses;
  var permissionCheckCount = 0;
  var permissionRequestCount = 0;
  final openedSettings = <ReminderPermissionType>[];
  final confirmedPermissions = <ReminderPermissionType>[];
  var openedBackgroundSettingsCount = 0;
  final scheduledReminders = <CareReminder>[];
  final cancelledReminderIds = <String>[];

  @override
  Future<List<ReminderPermissionStatus>> checkWeakReminderPermissions() async {
    permissionCheckCount += 1;
    return permissionStatuses;
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestWeakReminderPermissions() async {
    permissionRequestCount += 1;
    return permissionStatuses;
  }

  @override
  Future<List<ReminderPermissionStatus>>
  checkStrongReminderPermissions() async {
    permissionCheckCount += 1;
    return permissionStatuses;
  }

  @override
  Future<List<ReminderPermissionStatus>>
  requestStrongReminderPermissions() async {
    permissionRequestCount += 1;
    return permissionStatuses;
  }

  @override
  Future<void> openReminderPermissionSettings(
    ReminderPermissionType type,
  ) async {
    openedSettings.add(type);
  }

  @override
  Future<void> confirmReminderPermission(ReminderPermissionType type) async {
    confirmedPermissions.add(type);
  }

  @override
  Future<bool> shouldRequestBackgroundReminderPermission() async => false;

  @override
  Future<void> openBackgroundReminderPermissionSettings() async {
    openedBackgroundSettingsCount += 1;
  }

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) async {
    scheduledReminders.add(reminder);
  }

  @override
  Future<void> scheduleStrongReminder(CareReminder reminder) async {
    scheduledReminders.add(reminder);
  }

  @override
  Future<void> cancelReminder(String reminderId) async {
    cancelledReminderIds.add(reminderId);
  }
}
