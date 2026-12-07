import 'package:chintamani/core/routes/app_routes.dart';
import 'package:chintamani/screens/drawer/app_end_drawer.dart';
import 'package:chintamani/screens/user_profile/profile_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final entry in {
    'Contact Us': ('Contact Us', AppRoutes.contactUs),
    'Grievance Redressal': ('Grievance', AppRoutes.grievance),
  }.entries) {
    testWidgets('${entry.key} drawer item opens its screen', (tester) async {
      final scaffoldKey = GlobalKey<ScaffoldState>();

      await tester.pumpWidget(
        MaterialApp(
          onGenerateRoute: AppRoutes.onGenerateRoute,
          home: Scaffold(
            key: scaffoldKey,
            endDrawer: AppEndDrawer(fetchProfile: _fetchProfile),
            body: const SizedBox.expand(),
          ),
        ),
      );

      scaffoldKey.currentState!.openEndDrawer();
      await tester.pumpAndSettle();
      final drawerItem = find.text(entry.key);
      await tester.ensureVisible(drawerItem);
      await tester.tap(drawerItem);
      await tester.pumpAndSettle();

      expect(find.text(entry.value.$1), findsOneWidget);
    });
  }
}

Future<ProfileData> _fetchProfile() async => const ProfileData(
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
