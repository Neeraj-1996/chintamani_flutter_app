import 'package:flutter_test/flutter_test.dart';

import 'package:chintamani/main.dart';

void main() {
  testWidgets('splash transitions to onboarding and can finish', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Personal Loans,'), findsOneWidget);
    expect(find.text('Made Simple'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Chintamani'), findsOneWidget);
  });
}
