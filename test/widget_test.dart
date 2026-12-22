import 'package:flutter_test/flutter_test.dart';
import 'package:test_prototype/main.dart';

void main() {
  testWidgets('App builds without crashing', (tester) async {
    await tester.pumpWidget(const MyApp()); // ← change MyApp to your root widget class name
    expect(find.byType(MyApp), findsOneWidget);
  });
}
