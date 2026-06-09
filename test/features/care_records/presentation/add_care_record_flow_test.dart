import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_test_harness.dart';

void main() {
  testWidgets('logs a care record for an existing pet', (tester) async {
    final database = createTestDatabase();

    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();
    await tester.addPet();

    await tester.drag(find.byType(ListView), const Offset(0, -520));
    await tester.pumpFlowAnimation();
    await tester.tap(find.widgetWithText(TextButton, 'Log care'));
    await tester.pumpAndSettle();

    expect(find.text('Log care'), findsOneWidget);
    expect(find.text('Nugget'), findsOneWidget);
    expect(find.text('Feeding'), findsOneWidget);

    await tester.enterText(find.byType(EditableText).first, 'Dry food 45g');
    await tester.scrollUntilVisible(
      find.widgetWithText(FilledButton, 'Save'),
      120,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(find.text('Recent records'), findsOneWidget);
    expect(find.text('Nugget · Feeding'), findsOneWidget);
    expect(find.text('Dry food 45g'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Nugget · Feeding'), 120);
    expect(find.text('Nugget · Feeding'), findsOneWidget);
    expect(find.text('Dry food 45g'), findsOneWidget);
  });
}
