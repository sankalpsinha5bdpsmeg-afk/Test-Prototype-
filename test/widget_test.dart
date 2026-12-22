import 'package:flutter_test/flutter_test.dart';
import 'package:test_prototype/main.dart';

void main() {
  testWidgets('App builds without crashing', (tester) async.pumpWidget(const App());
    expect(find.byType(App), findsOneWidget);
  });
}
