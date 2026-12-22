import 'package:flutter_test/flutter_test.dart';
import 'package:test_prototype/main.dart';

void main() {
  testWidgets('App builds without crashing', (tester) async {
    await tester.pumpWidget(const RioApp());
    expect(find.byType(RioApp), findsOneWidget);
  });
}
