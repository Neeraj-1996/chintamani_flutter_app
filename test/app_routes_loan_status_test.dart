import 'package:chintamani/core/routes/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppRoutes.destinationForLoanStatus', () {
    test('routes incomplete personal details before other statuses', () {
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '0',
          'Company_Details': '0',
          'Loan_Status': 'Pending',
        }),
        AppRoutes.personalDetails,
      );
    });

    test('routes incomplete company details after personal details', () {
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '0',
          'Loan_Status': 'Pending',
        }),
        AppRoutes.companyDetails,
      );
    });

    test('routes recognized loan statuses home before later steps', () {
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '1',
          'Loan_Status': 'Rejected',
          'Basic_Details': '0',
          'kycDocuments': '0',
          'LoanDocuments': '0',
        }),
        AppRoutes.home,
      );
    });

    test('routes remaining incomplete steps in order', () {
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '1',
          'Basic_Details': '0',
          'kycDocuments': '0',
          'LoanDocuments': '0',
        }),
        AppRoutes.basicDetails,
      );
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '1',
          'Basic_Details': '1',
          'kycDocuments': '0',
          'LoanDocuments': '0',
        }),
        AppRoutes.kycVerification,
      );
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '1',
          'Basic_Details': '1',
          'kycDocuments': '1',
          'LoanDocuments': '0',
        }),
        AppRoutes.financialDocument,
      );
    });

    test('routes pending applications to the next incomplete step', () {
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '1',
          'Loan_Status': 'Pending',
          'Basic_Details': '1',
          'kycDocuments': '0',
          'LoanDocuments': '0',
        }),
        AppRoutes.kycVerification,
      );
    });

    test('uses the welcome route when status is absent or complete', () {
      expect(AppRoutes.destinationForLoanStatus(null), AppRoutes.welcome);
      expect(
        AppRoutes.destinationForLoanStatus({
          'Personal_Details': '1',
          'Company_Details': '1',
          'Basic_Details': '1',
          'kycDocuments': '1',
          'LoanDocuments': '1',
        }),
        AppRoutes.welcome,
      );
    });
  });
}
