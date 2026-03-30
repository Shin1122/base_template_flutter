import 'package:flutter_test/flutter_test.dart';
import 'package:base_template/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Base Template'), findsOneWidget);
  });
}
