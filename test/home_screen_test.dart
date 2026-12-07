import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chintamani/screens/home/home_dashboard_data.dart';
import 'package:chintamani/screens/home/home_screen.dart';
import 'package:chintamani/screens/user_profile/profile_data.dart';

void main() {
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

  testWidgets('hides the milestone timeline for rejected loans', (
    tester,
  ) async {
    final data = HomeDashboardData.fromLoanStatusResponse({
      'Loan_Status': 'Rejected',
    }, loanType: 'personalLoan');

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          fetchDashboard: () async => data,
          fetchProfile: () async => profile,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Milestones Timeline'), findsNothing);
  });

  testWidgets('pull-to-refresh updates the dashboard to rejected status', (
    tester,
  ) async {
    var fetchCount = 0;
    final refreshedData = Completer<HomeDashboardData>();
    final pendingData = HomeDashboardData.fromLoanStatusResponse({
      'Loan_Status': 'Pending',
    }, loanType: 'personalLoan');
    final rejectedData = HomeDashboardData.fromLoanStatusResponse({
      'Loan_Status': 'Rejected',
    }, loanType: 'personalLoan');

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          fetchProfile: () async => profile,
          fetchDashboard: () async {
            fetchCount++;
            return fetchCount == 1 ? pendingData : refreshedData.future;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(fetchCount, 1);
    expect(find.text('3-Month Bank Statement (PDF)'), findsOneWidget);
    expect(find.text('Milestones Timeline'), findsOneWidget);

    final scrollViewTopLeft = tester.getTopLeft(
      find.byType(SingleChildScrollView),
    );
    await tester.dragFrom(
      scrollViewTopLeft + const Offset(100, 40),
      const Offset(0, 500),
    );
    for (var i = 0; i < 10 && fetchCount == 1; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(fetchCount, 2);
    expect(find.text('3-Month Bank Statement (PDF)'), findsOneWidget);

    refreshedData.complete(rejectedData);
    await tester.pumpAndSettle();

    expect(find.text('3-Month Bank Statement (PDF)'), findsNothing);
    expect(find.text('PDF, JPEG ≤ 10MB'), findsNothing);
    expect(find.text('Milestones Timeline'), findsNothing);
  });
}
