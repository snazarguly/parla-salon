import 'package:flutter_test/flutter_test.dart';
import 'package:parla_business/main.dart';

void main() {
  testWidgets('App loads dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const ParlaBusinessApp());
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Continue setup'), findsOneWidget);
  });
}
