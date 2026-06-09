import 'package:chongji/app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('shows seeded pet records', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChongjiApp()));
    await tester.pumpAndSettle();

    expect(find.text('宠记'), findsOneWidget);
    expect(find.text('奶盖'), findsOneWidget);
    expect(find.text('豆包'), findsOneWidget);
  });
}
