import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_test_harness.dart';

void main() {
  testWidgets('shows empty pet state', (tester) async {
    await tester.pumpChongjiApp();
    await tester.pumpAndSettle();

    expect(find.text('Chongji'), findsOneWidget);
    expect(find.text('No pets yet'), findsOneWidget);
  });

  testWidgets('adds a pet from the add pet page', (tester) async {
    final database = createTestDatabase();

    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    await tester.addPet(name: '小栗');

    expect(find.text('小栗'), findsOneWidget);
    expect(find.text('British Shorthair · 6 mo'), findsOneWidget);
    expect(find.text('No notes yet'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    expect(find.text('小栗'), findsOneWidget);
    expect(find.text('British Shorthair · 6 mo'), findsOneWidget);
  });
}
