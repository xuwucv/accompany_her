import 'package:chongji/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows empty pet state', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChongjiApp()));
    await tester.pumpAndSettle();

    expect(find.text('Chongji'), findsOneWidget);
    expect(find.text('No pets yet'), findsOneWidget);
  });

  testWidgets('adds a pet from the add pet page', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChongjiApp()));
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
    await tester.pumpWidget(const ProviderScope(child: ChongjiApp()));
    await tester.pumpAndSettle();

    expect(find.text('小栗'), findsOneWidget);
    expect(find.text('British Shorthair · 6 mo'), findsOneWidget);
  });
}

extension on WidgetTester {
  Future<void> pumpFlowAnimation() async {
    await pump();
    await pump(const Duration(milliseconds: 500));
  }
}
