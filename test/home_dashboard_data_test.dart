import 'package:flutter_test/flutter_test.dart';

import 'package:chintamani/screens/home/home_dashboard_data.dart';

void main() {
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
}
