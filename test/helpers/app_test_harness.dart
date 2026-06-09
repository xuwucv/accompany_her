import 'package:chongji/app/app.dart';
import 'package:chongji/app/app_providers.dart';
import 'package:chongji/core/database/app_database.dart';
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
  Future<void> pumpChongjiApp({AppDatabase? database}) async {
    final appDatabase = database ?? createTestDatabase();

    await pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(appDatabase)],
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
