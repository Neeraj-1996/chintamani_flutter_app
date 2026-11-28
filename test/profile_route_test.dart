import 'package:chintamani/core/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('profile route opens ProfileScreen', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: AppRoutes.profile,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );

    expect(find.text('CHINTAMANI FINLEASE'), findsOneWidget);
  });
}
