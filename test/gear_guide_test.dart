import 'package:flutter_test/flutter_test.dart';
import 'package:tenzingsproject/main.dart';

void main() {
  testWidgets('summit selection updates the altitude-specific gear', (
    tester,
  ) async {
    await tester.pumpWidget(const RidgelineApp());

    final summitButton = find.text('SUMMIT');
    await tester.ensureVisible(summitButton);
    await tester.tap(summitButton);
    await tester.pumpAndSettle();

    expect(find.text('8,000'), findsOneWidget);
    expect(find.text('EXTREME ALTITUDE'), findsOneWidget);
    expect(find.text('High-altitude expedition suit'), findsOneWidget);
  });
}
