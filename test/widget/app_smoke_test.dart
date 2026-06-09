import 'package:chongji/app/app.dart';
import 'package:chongji/app/app_providers.dart';
import 'package:chongji/core/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows empty pet state', (tester) async {
    await tester.pumpChongjiApp();
    await tester.pumpAndSettle();

    expect(find.text('Chongji'), findsOneWidget);
    expect(find.text('No pets yet'), findsOneWidget);
  });

  testWidgets('adds a pet from the add pet page', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add pet'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.enterText(find.byType(EditableText), '小栗');
    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('小栗'), findsOneWidget);
    expect(find.text('British Shorthair · 6 mo'), findsOneWidget);
    expect(find.text('No notes yet'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    expect(find.text('小栗'), findsOneWidget);
    expect(find.text('British Shorthair · 6 mo'), findsOneWidget);
  });

  testWidgets('logs a care record for an existing pet', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add pet'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.enterText(find.byType(EditableText), 'Nugget');
    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log care'));
    await tester.pumpAndSettle();

    expect(find.text('Log care'), findsOneWidget);
    expect(find.text('Nugget'), findsOneWidget);
    expect(find.text('Feeding'), findsOneWidget);

    await tester.enterText(find.byType(EditableText).first, 'Dry food 45g');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Recent records'), findsOneWidget);
    expect(find.text('Nugget · Feeding'), findsOneWidget);
    expect(find.text('Dry food 45g'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpChongjiApp(database: database);
    await tester.pumpAndSettle();

    expect(find.text('Nugget · Feeding'), findsOneWidget);
    expect(find.text('Dry food 45g'), findsOneWidget);
  });
}

extension on WidgetTester {
  Future<void> pumpChongjiApp({AppDatabase? database}) async {
    final appDatabase =
        database ?? AppDatabase.forTesting(NativeDatabase.memory());
    if (database == null) {
      addTearDown(appDatabase.close);
    }

    await pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(appDatabase)],
        child: const ChongjiApp(),
      ),
    );
  }

  Future<void> pumpFlowAnimation() async {
    await pump();
    await pump(const Duration(milliseconds: 500));
  }
}
