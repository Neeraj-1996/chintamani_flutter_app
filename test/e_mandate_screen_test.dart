import 'package:chintamani/screens/e_mandate/e_mandate_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'E-Mandate displays both authorization methods without selection',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: EMandateScreen()));

      expect(find.text('Net Banking'), findsOneWidget);
      expect(find.text('Debit Card'), findsOneWidget);
      expect(find.byIcon(Icons.radio_button_checked), findsNothing);
      expect(find.byIcon(Icons.radio_button_unchecked), findsNothing);
    },
  );
}
