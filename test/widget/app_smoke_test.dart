import 'package:chongji/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows seeded pet records', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChongjiApp()));
    await tester.pumpAndSettle();

    expect(find.text('Chongji'), findsOneWidget);
    expect(find.text('奶盖'), findsOneWidget);
    expect(find.text('豆包'), findsOneWidget);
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

    await tester.tap(find.text('Ragdoll'));
    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.enterText(find.byType(EditableText), '6 个月');
    await tester.tap(find.text('Next'));
    await tester.pumpFlowAnimation();

    await tester.enterText(find.byType(EditableText), '明早 08:00 喂食');

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('小栗'), findsOneWidget);
    expect(find.text('Ragdoll · 6 个月'), findsOneWidget);
    expect(find.text('明早 08:00 喂食'), findsOneWidget);
  });
}

extension on WidgetTester {
  Future<void> pumpFlowAnimation() async {
    await pump();
    await pump(const Duration(milliseconds: 500));
  }
}
