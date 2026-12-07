import 'dart:async';

import 'package:chintamani/screens/drawer/app_end_drawer.dart';
import 'package:chintamani/screens/user_profile/profile_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows a loader while drawer profile data is loading', (
    tester,
  ) async {
    final profileFuture = Completer<ProfileData>();
    final scaffoldKey = GlobalKey<ScaffoldState>();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          key: scaffoldKey,
          endDrawer: AppEndDrawer(fetchProfile: () => profileFuture.future),
          body: const SizedBox.expand(),
        ),
      ),
    );

    scaffoldKey.currentState!.openEndDrawer();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Loading profile...'), findsNothing);

    profileFuture.complete(
      const ProfileData(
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
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Test User'), findsOneWidget);
  });
}
