import 'package:material_ui/material_ui.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/app_update/app_update_screen.dart';
import '../../screens/loan_type/loan_type_screen.dart';
import '../../screens/loan_type/loan/loan_against_property_screen.dart';
import '../../screens/loan_type/loan/personal_loan_screen.dart';
import '../../screens/personal_details/personal_details_screen.dart';
import '../../screens/company_detail/company_details_screen.dart';
import '../../screens/loan_calculate/loan_calculator_screen.dart';
import '../../screens/thankyou_screen/application_submitted_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/home/home_dashboard_data.dart';
import '../../screens/loan_details/loan_details_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/basic_detail/basic_details_screen.dart';
import '../../screens/kyc_detail/kyc_verification_screen.dart';
import '../../screens/financial_document/financial_document.dart';
import '../../screens/e_mandate/e_mandate_screen.dart';
import '../../screens/contact_us/contact_us_screen.dart';
import '../../screens/grievance/grievance_screen.dart';
import '../../screens/user_profile/profile_screen.dart';
import '../../screens/legal/terms_and_condition/terms_and_conditions_screen.dart';
import '../../screens/legal/privacy_policy/privacy_policy_screen.dart';
import '../../screens/splash/splash_screen.dart';

import '../../screens/drawer/privacy_policy/privacy_policy_screen_drawer.dart';
import '../../screens/drawer/terms_and_conditions/terms_and_conditions_screen_drawer.dart';

// import '../../screens/drawer/privacy_policy/privacy_policy_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String loanType = '/loan-type';
  static const String personalLoan = '/personal-loan';
  static const String loanAgainstProperty = '/loan-against-property';
  static const String login = '/login';
  static const String personalDetails = '/personal-details';
  static const String companyDetails = '/company-details';
  static const String loanCalculator = '/loan-calculator';
  static const String applicationSubmitted = '/application-submitted';
  static const String home = '/home';
  static const String welcome = '/welcome';
  static const String profile = '/profile';
  static const String loanDetails = '/loan-details';
  static const String basicDetails = '/basic-details';
  static const String kycVerification = '/kyc-verification';
  static const String financialDocument = '/financial-document';
  static const String eMandate = '/e-mandate';
  static const String contactUs = '/contact-us';
  static const String grievance = '/grievance';
  static const String termsAndConditions = '/terms-and-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String splash = '/splash';
  static const String privacyPolicyDrawer = '/privacy-policy-drawer';
  static const String termsAndConditionsDrawer = '/terms-and-conditions-drawer';
  static const String appUpdate = '/app-update';

  static String destinationForLoanStatus(Map<String, dynamic>? status) {
    if (status == null) return welcome;

    String value(String key) => status[key]?.toString() ?? '';

    if (value('Personal_Details') == '0') {
      return personalDetails;
    }
    if (value('Company_Details') == '0') {
      return companyDetails;
    }
    const homeStatuses = {
      'Verify',
      'Pending',
      'Processing',
      'sent_fi',
      'Approved',
      'Sanction',
      'Disbursed',
      'Rejected',
    };
    final loanStatus = value('Loan_Status');
    if (loanStatus != 'Pending' && homeStatuses.contains(loanStatus)) {
      return home;
    }
    if (value('Basic_Details') == '0') {
      return basicDetails;
    }
    if (value('kycDocuments') == '0') {
      return kycVerification;
    }
    if (value('LoanDocuments') == '0') {
      return financialDocument;
    }
    if (homeStatuses.contains(loanStatus)) {
      return home;
    }
    return welcome;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case loanType:
        return MaterialPageRoute<void>(
          builder: (_) => const LoanTypeScreen(),
          settings: settings,
        );
      case personalLoan:
        return MaterialPageRoute<void>(
          builder: (_) => const PersonalLoanScreen(),
          settings: settings,
        );
      case loanAgainstProperty:
        return MaterialPageRoute<void>(
          builder: (_) => const LoanAgainstPropertyScreen(),
          settings: settings,
        );
      case login:
        return MaterialPageRoute<void>(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case appUpdate:
        return MaterialPageRoute<void>(
          builder: (_) => const AppUpdateScreen(),
          settings: settings,
        );
      case personalDetails:
        return MaterialPageRoute<void>(
          builder: (_) => const PersonalDetailsScreen(),
          settings: settings,
        );
      case companyDetails:
        return MaterialPageRoute<void>(
          builder: (_) => const CompanyDetailsScreen(),
          settings: settings,
        );
      case loanCalculator:
        final arguments = settings.arguments;
        final companyData = arguments is Map
            ? Map<String, dynamic>.from(arguments)
            : null;
        return MaterialPageRoute<void>(
          builder: (_) => LoanCalculatorScreen(
            companyData: companyData,
            initialIsLapLoan: companyData?['loanType'] == 'LAPLoan',
          ),
          settings: settings,
        );
      case applicationSubmitted:
        final orderId = settings.arguments;
        return MaterialPageRoute<void>(
          builder: (_) => orderId is String && orderId.isNotEmpty
              ? ApplicationSubmittedScreen(applicationReferenceId: orderId)
              : const ApplicationSubmittedScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute<void>(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case welcome:
        return MaterialPageRoute<void>(
          builder: (context) => OnboardingScreen(
            onGetStarted: () {
              Navigator.of(context).pushReplacementNamed(loanType);
            },
          ),
          settings: settings,
        );
      case profile:
        return MaterialPageRoute<void>(
          builder: (_) => const ProfileScreen(),
          settings: settings,
        );
      case loanDetails:
        final arguments = settings.arguments;
        return MaterialPageRoute<void>(
          builder: (_) => LoanDetailsScreen(
            data: arguments is HomeDashboardData ? arguments : null,
          ),
          settings: settings,
        );
      case basicDetails:
        return MaterialPageRoute<void>(
          builder: (_) => const BasicDetailsScreen(),
          settings: settings,
        );
      case kycVerification:
        return MaterialPageRoute<void>(
          builder: (_) => const KycVerificationScreen(),
          settings: settings,
        );
      case financialDocument:
        return MaterialPageRoute<void>(
          builder: (_) => const FinancialDocumentScreen(),
          settings: settings,
        );
      case eMandate:
        return MaterialPageRoute<void>(
          builder: (_) => const EMandateScreen(),
          settings: settings,
        );
      case contactUs:
        return MaterialPageRoute<void>(
          builder: (_) => const ContactUsScreen(),
          settings: settings,
        );
      case grievance:
        return MaterialPageRoute<void>(
          builder: (_) => const GrievanceScreen(),
          settings: settings,
        );
      case termsAndConditions:
        return MaterialPageRoute<void>(
          builder: (_) => const TermsAndConditionsScreen(),
          settings: settings,
        );
      case privacyPolicy:
        return MaterialPageRoute<void>(
          builder: (_) => const PrivacyPolicyScreen(),
          settings: settings,
        );
      case termsAndConditionsDrawer:
        return MaterialPageRoute<void>(
          builder: (_) => const TermsAndConditionsScreenDrawer(),
          settings: settings,
        );
      case privacyPolicyDrawer:
        return MaterialPageRoute<void>(
          builder: (_) => const PrivacyPolicyScreenDrawer(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
          settings: settings,
        );
    }
  }
}
