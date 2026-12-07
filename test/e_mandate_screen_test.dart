import 'package:flutter/services.dart';
import 'package:chintamani/screens/e_mandate/e_mandate_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const launcherChannel = MethodChannel('plugins.flutter.io/url_launcher');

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

  testWidgets('support phone number opens the dialer', (
    WidgetTester tester,
  ) async {
    String? launchedUrl;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(launcherChannel, (call) async {
          expect(call.method, 'launch');
          launchedUrl =
              (call.arguments as Map<Object?, Object?>)['url'] as String;
          return true;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(launcherChannel, null),
    );

    await tester.pumpWidget(const MaterialApp(home: EMandateScreen()));
    final phoneNumber = find.text('9212132955');
    await tester.ensureVisible(phoneNumber);
    await tester.tap(phoneNumber);
    await tester.pump();

    expect(launchedUrl, 'tel:9212132955');
  });
}
