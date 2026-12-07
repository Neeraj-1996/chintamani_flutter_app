import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:chintamani/screens/home/widgets/need_help_card.dart';

void main() {
  const launcherChannel = MethodChannel('plugins.flutter.io/url_launcher');

  testWidgets('Talk opens the dialer with the RM phone number', (tester) async {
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

    await tester.pumpWidget(MaterialApp(home: Scaffold(body: NeedHelpCard())));

    expect(find.textContaining('Dedicated RM:'), findsNothing);
    await tester.tap(find.byType(OutlinedButton));
    await tester.pump();

    expect(launchedUrl, 'tel:9212132955');
  });

  testWidgets('shows feedback if the phone launcher is unavailable', (
    tester,
  ) async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(launcherChannel, (call) async {
          throw PlatformException(code: 'channel-error');
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(launcherChannel, null),
    );

    await tester.pumpWidget(MaterialApp(home: Scaffold(body: NeedHelpCard())));
    await tester.tap(find.byType(OutlinedButton));
    await tester.pumpAndSettle();

    expect(
      find.text('Could not open the dialer. Restart the app and try again.'),
      findsOneWidget,
    );
  });
}
