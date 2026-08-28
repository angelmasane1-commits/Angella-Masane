import 'package:flutter_test/flutter_test.dart';
import 'package:spiro/main.dart';

void main() {
  testWidgets('Spiro app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SpiroApp());
    // Splash screen should show the brand name
    expect(find.text('SPIRO'), findsOneWidget);
  });
}
