import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_test_harness.dart';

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
    expect(find.text('Medicine'), findsOneWidget);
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

    expect(find.text('Latest reminders'), findsOneWidget);
    expect(find.text('Nugget · Medicine'), findsOneWidget);
    expect(find.text('Give 1 tablet'), findsAtLeastNWidgets(1));
    expect(notificationScheduler.permissionRequestCount, 1);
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
      permissionGranted: false,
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

    expect(find.text('Turn on notifications'), findsOneWidget);
    expect(
      find.text(
        'Notification permission is required before reminders can alert you. Enable notifications for Chongji, then save the reminder again.',
      ),
      findsOneWidget,
    );
    expect(find.text('Open settings'), findsOneWidget);
    expect(find.text('Add reminder'), findsOneWidget);
    expect(notificationScheduler.permissionRequestCount, 1);
    expect(notificationScheduler.scheduledReminders, isEmpty);

    await tester.tap(find.text('Open settings'));
    await tester.pumpAndSettle();

    expect(notificationScheduler.openedSettingsCount, 1);
  });
}
