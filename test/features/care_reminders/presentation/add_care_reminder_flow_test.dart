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

    await tester.enterText(find.byType(EditableText).first, 'Give 1 tablet');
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

    expect(find.text('Latest reminders'), findsOneWidget);
    expect(find.text('Nugget · Medicine'), findsOneWidget);
    expect(find.text('Give 1 tablet'), findsOneWidget);
    expect(notificationScheduler.scheduledReminders, hasLength(1));
    expect(
      notificationScheduler.scheduledReminders.single.title,
      'Give 1 tablet',
    );
    expect(
      notificationScheduler.scheduledReminders.single.reminderStrength,
      'weak',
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
}
