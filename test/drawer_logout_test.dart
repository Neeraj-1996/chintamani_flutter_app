import 'package:chintamani/core/routes/app_routes.dart';
import 'package:chintamani/providers/auth_provider.dart';
import 'package:chintamani/screens/drawer/app_end_drawer.dart';
import 'package:chintamani/screens/user_profile/profile_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('confirmed drawer logout clears data and opens Login', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'accessToken': 'access-token',
      'refreshToken': 'refresh-token',
      'phoneNo': '9876543210',
      'loanType': 'personalLoan',
    });

    final scaffoldKey = GlobalKey<ScaffoldState>();
    var logoutCallbackCalled = false;
    const profile = ProfileData(
      firstName: 'Test',
      lastName: 'User',
      phoneNumber: '1234567890',
      dateOfBirth: '',
      officialEmail: '',
      addressState: '',
      addressCity: '',
      localAddress: '',
      pinCode: '',
      panNumber: '',
      aadhaarNumber: '',
      profilePicture: '',
    );
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              key: scaffoldKey,
              endDrawer: AppEndDrawer(
                fetchProfile: () async => profile,
                onLogout: () async {
                  logoutCallbackCalled = true;
                  await context.read<AuthProvider>().logout();
                },
              ),
              body: Center(
                child: ElevatedButton(
                  onPressed: () => scaffoldKey.currentState?.openEndDrawer(),
                  child: const Text('Open drawer'),
                ),
              ),
            ),
          ),
          routes: {
            AppRoutes.login: (_) =>
                const Scaffold(body: Center(child: Text('LOGIN SCREEN'))),
          },
        ),
      ),
    );

    await tester.tap(find.text('Open drawer'));
    await tester.pumpAndSettle();
    expect(find.text('Test User'), findsOneWidget);
    expect(find.text('1234567890'), findsOneWidget);
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Are you sure you want to logout?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Logout'));
    await tester.pumpAndSettle();

    expect(logoutCallbackCalled, isTrue);
    expect(find.text('LOGIN SCREEN'), findsOneWidget);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getKeys(), isEmpty);
  });
}
