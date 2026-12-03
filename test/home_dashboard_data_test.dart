import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chintamani/screens/home/home_dashboard_data.dart';
import 'package:chintamani/screens/home/widgets/documents_required_card.dart';

void main() {
  test('maps HomeStatus response fields to dashboard data', () {
    final data = HomeDashboardData.fromLoanStatusResponse({
      'status': 200,
      'loan_amount': '500000',
      'tenure_month': '36',
      'created_at': '2026-11-30T07:21:44.000000Z',
      'interest_rate': 26,
      'Order_ID': 'CFL-77192',
      'Loan_Status': 'Rejected',
      'LoanDocuments': 0,
    }, loanType: 'personalLoan');

    expect(data.loanAmount, '₹ 500000');
    expect(data.tenureMonths, 36);
    expect(data.applicationDate, '30 Nov 2026');
    expect(data.aprRate, '26%');
    expect(data.referenceId, 'CFL-77192');
    expect(data.statusLabel, 'Rejected');
    expect(data.documentsUploaded, isFalse);
  });

  group('HomeDashboardData EMI progress', () {
    test(
      'calculates the paid EMI percentage from the loan status response',
      () {
        final data = HomeDashboardData.fromLoanStatusResponse({
          'Loan_Status': 'Disbursed',
          'tenure_month': 24,
          'paid_emi_count': 6,
        }, loanType: 'personalLoan');

        expect(data.emiCompletionPercentage, 25);
      },
    );

    test('leaves EMI progress unavailable when paid count is missing', () {
      final data = HomeDashboardData.fromLoanStatusResponse({
        'Loan_Status': 'Disbursed',
        'tenure_month': 24,
      }, loanType: 'personalLoan');

      expect(data.emiCompletionPercentage, isNull);
    });
  });

  group('Home upload documents button', () {
    Future<void> pumpDocumentsCard(
      WidgetTester tester, {
      required String status,
      required int loanDocuments,
    }) async {
      final data = HomeDashboardData.fromLoanStatusResponse({
        'Loan_Status': status,
        'LoanDocuments': loanDocuments,
      }, loanType: 'personalLoan');

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: DocumentsRequiredCard(data: data)),
        ),
      );
    }

    testWidgets('shows only while Pending and documents are incomplete', (
      tester,
    ) async {
      await pumpDocumentsCard(tester, status: 'Pending', loanDocuments: 0);
      expect(find.text('Upload Documents'), findsOneWidget);

      await pumpDocumentsCard(tester, status: 'Processing', loanDocuments: 0);
      expect(find.text('Upload Documents'), findsNothing);

      await pumpDocumentsCard(tester, status: 'Pending', loanDocuments: 1);
      expect(find.text('Upload Documents'), findsNothing);
    });
  });
}
