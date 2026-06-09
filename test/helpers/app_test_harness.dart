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
  Future<bool> requestWeakReminderPermission() async => true;

  @override
  Future<void> openWeakReminderPermissionSettings() async {}

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) async {}
}

class RecordingCareReminderNotificationScheduler
    implements CareReminderNotificationScheduler {
  RecordingCareReminderNotificationScheduler({this.permissionGranted = true});

  final bool permissionGranted;
  var permissionRequestCount = 0;
  var openedSettingsCount = 0;
  final scheduledReminders = <CareReminder>[];

  @override
  Future<bool> requestWeakReminderPermission() async {
    permissionRequestCount += 1;
    return permissionGranted;
  }

  @override
  Future<void> openWeakReminderPermissionSettings() async {
    openedSettingsCount += 1;
  }

  @override
  Future<void> scheduleWeakReminder(CareReminder reminder) async {
    scheduledReminders.add(reminder);
  }
}
