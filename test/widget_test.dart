import 'package:flutter_test/flutter_test.dart';
import 'package:hris_app/main.dart';

void main() {
  testWidgets('HRIS App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HRISApp());
    await tester.pumpAndSettle();

    expect(find.text('HRIS'), findsOneWidget);
  });
}
