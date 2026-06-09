import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_test_harness.dart';
import 'package:chongji/features/care_reminders/domain/services/care_reminder_notification_scheduler.dart';

void main() {
  testWidgets('adds a medicine reminder for an existing pet', (tester) async {
    final database = createTestDatabase();
    final notificationScheduler = RecordingCareReminderNotificationScheduler();

    await tester.pumpChongjiApp(
      database: database,
      notificationScheduler: notificationScheduler,
    );
    await tester.pumpAndSettle();
    await tester.addPet();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Add reminder'));
    await tester.pumpAndSettle();

    expect(find.text('Add reminder'), findsOneWidget);
    expect(find.text('Nugget'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'Medicine'), findsOneWidget);
    expect(find.text('Weak'), findsOneWidget);
    expect(find.text('Strong'), findsOneWidget);
    expect(find.text('Once'), findsOneWidget);
    expect(find.text('Daily'), findsOneWidget);

    await tester.enterText(find.byType(EditableText).first, 'Give 1 tablet');
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -120));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daily'));
    final saveButton = find.widgetWithText(FilledButton, 'Save');
    await tester.scrollUntilVisible(
      saveButton,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -80));
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Upcoming reminders'), findsOneWidget);
    expect(find.text('Reminded'), findsOneWidget);
    expect(find.text('Nugget · Medicine'), findsOneWidget);
    expect(find.text('Give 1 tablet'), findsAtLeastNWidgets(1));
    expect(notificationScheduler.permissionCheckCount, 1);
    expect(notificationScheduler.permissionRequestCount, 0);
    expect(notificationScheduler.scheduledReminders, hasLength(1));
    expect(
      notificationScheduler.scheduledReminders.single.title,
      'Give 1 tablet',
    );
    expect(
      notificationScheduler.scheduledReminders.single.reminderStrength,
      'weak',
    );
    expect(
      notificationScheduler.scheduledReminders.single.recurrenceRule,
      'daily',
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpChongjiApp(
      database: database,
      notificationScheduler: notificationScheduler,
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Nugget · Medicine'), 120);
    expect(find.text('Nugget · Medicine'), findsOneWidget);
    expect(find.text('Give 1 tablet'), findsOneWidget);
  });

  testWidgets('does not add a reminder when notification permission is denied', (
    tester,
  ) async {
    final database = createTestDatabase();
    final notificationScheduler = RecordingCareReminderNotificationScheduler(
      permissionStatuses: const [
        ReminderPermissionStatus(
          type: ReminderPermissionType.autoStart,
          isGranted: false,
        ),
        ReminderPermissionStatus(
          type: ReminderPermissionType.notification,
          isGranted: false,
        ),
        ReminderPermissionStatus(
          type: ReminderPermissionType.exactAlarm,
          isGranted: true,
        ),
      ],
    );

    await tester.pumpChongjiApp(
      database: database,
      notificationScheduler: notificationScheduler,
    );
    await tester.pumpAndSettle();
    await tester.addPet();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Add reminder'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).first, 'Give 1 tablet');
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -120));
    await tester.pumpAndSettle();
    final saveButton = find.widgetWithText(FilledButton, 'Save');
    await tester.scrollUntilVisible(
      saveButton,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -80));
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Enable reminder permissions'), findsOneWidget);
    expect(
      find.text(
        'The following permissions are required before this reminder can work reliably.',
      ),
      findsOneWidget,
    );
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Auto-start'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Auto-start')).dy,
      lessThan(tester.getTopLeft(find.text('Notifications')).dy),
    );
    expect(find.text('Open settings'), findsAtLeastNWidgets(1));
    expect(find.text('I enabled it'), findsOneWidget);
    expect(find.text('Add reminder'), findsOneWidget);
    expect(notificationScheduler.permissionCheckCount, 1);
    expect(notificationScheduler.permissionRequestCount, 0);
    expect(notificationScheduler.scheduledReminders, isEmpty);

    await tester.tap(find.widgetWithText(TextButton, 'Open settings').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(notificationScheduler.openedSettings, [
      ReminderPermissionType.autoStart,
    ]);
    expect(find.text('Enable reminder permissions'), findsOneWidget);

    await tester.tap(find.text('I enabled it'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(notificationScheduler.confirmedPermissions, [
      ReminderPermissionType.autoStart,
    ]);
  });

  testWidgets('edits and deletes a pending reminder', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final database = createTestDatabase();
    final notificationScheduler = RecordingCareReminderNotificationScheduler();

    await tester.pumpChongjiApp(
      database: database,
      notificationScheduler: notificationScheduler,
    );
    await tester.pumpAndSettle();
    await tester.addPet();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Add reminder'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText).first, 'Give 1 tablet');
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -120));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daily'));
    final saveButton = find.widgetWithText(FilledButton, 'Save');
    await tester.scrollUntilVisible(
      saveButton,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -80));
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_vert).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    expect(find.text('Edit reminder'), findsOneWidget);
    await tester.enterText(find.byType(EditableText).first, 'Give 2 tablets');
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    final editSaveButton = find.byKey(
      const ValueKey('edit-care-reminder-save-button'),
    );
    for (
      var index = 0;
      index < 5 && editSaveButton.evaluate().isEmpty;
      index++
    ) {
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -180));
      await tester.pumpAndSettle();
    }
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -120));
    await tester.pumpAndSettle();
    await tester.tap(editSaveButton);
    await tester.pumpAndSettle();

    expect(find.text('Give 2 tablets'), findsOneWidget);
    expect(notificationScheduler.scheduledReminders, hasLength(2));
    expect(
      notificationScheduler.scheduledReminders.last.title,
      'Give 2 tablets',
    );

    final reminderId = notificationScheduler.scheduledReminders.last.id;
    await tester.tap(find.byIcon(Icons.more_vert).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Give 2 tablets'), findsNothing);
    expect(notificationScheduler.cancelledReminderIds, contains(reminderId));
  });
}
