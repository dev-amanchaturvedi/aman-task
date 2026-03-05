import 'package:flutter_test/flutter_test.dart';
import 'package:aman_task/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BabyClothesApp());
    expect(find.byType(BabyClothesApp), findsOneWidget);
  });
}
