import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/app_page_header.dart';
import '../widgets/loan_about_card.dart';
import '../widgets/loan_benefits_card.dart';
import '../widgets/loan_bottom_button.dart';
import '../widgets/loan_documents_card.dart';
import '../widgets/loan_eligibility_card.dart';
import '../widgets/loan_facts_grid.dart';
import '../widgets/loan_hero_card.dart';
import '../widgets/loan_how_it_works_card.dart';
import '../widgets/loan_option_tile.dart';

class PersonalLoanScreen extends StatelessWidget {
  const PersonalLoanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppPageHeader(title: 'Loan Application Flow'),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.width(context, 16),
                  AppDimensions.height(context, 10),
                  AppDimensions.width(context, 16),
                  AppDimensions.height(context, 18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LoanHeroCard(
                      image: AppAssets.personalLoan,
                      badge: '🛡 Personal Financial Assistance',
                      title: 'Personal Loan',
                      description: 'Financial support for your personal needs with a simple and convenient application process.',
                      fallbackIcon: Icons.account_balance_wallet,
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanAboutCard(
                      description: 'Need funds to manage personal expenses? With Chintamani Finlease, salaried and self-employed professionals can apply for a Personal Loan for home renovation, education, travel, medical expenses, and other financial requirements.',
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanFactsGrid(
                      items: [
                        LoanFactData(
                          icon: 'rupee.png',
                          fallback: Icons.currency_rupee,
                          title: 'Loan Amount',
                          value: '₹50,000 –\n₹3,00,000',
                        ),
                        LoanFactData(
                          icon: 'calendar.png',
                          fallback: Icons.calendar_month,
                          title: 'Loan Tenure',
                          value: '6 – 15 Months',
                        ),
                        LoanFactData(
                          icon: 'employment.png',
                          fallback: Icons.work_outline,
                          title: 'Employment',
                          value: 'Salaried / Self-emp.',
                        ),
                        LoanFactData(
                          icon: 'income.png',
                          fallback: Icons.account_balance_wallet,
                          title: 'Minimum Income',
                          value: '₹30,000/month',
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanDocumentsCard(
                      subtitle: '4 mandatory items for instant processing',
                      documents: [
                        LoanDocumentData(
                          icon: 'salary_slip.png',
                          fallback: Icons.receipt_long,
                          text: 'Last Three-month Salary Slip from the date of Application.',
                        ),
                        LoanDocumentData(
                          icon: 'bank_statement.png',
                          fallback: Icons.account_balance,
                          text: 'Last Six-months Bank Statement.',
                        ),
                        LoanDocumentData(
                          icon: 'kyc.png',
                          fallback: Icons.badge,
                          text: 'KYC Documents (Aadhaar & PAN Card).',
                        ),
                        LoanDocumentData(
                          icon: 'address_proof.png',
                          fallback: Icons.location_on_outlined,
                          text: 'Utility Bill or Registered Rent Agreement.',
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanEligibilityCard(
                      criteria: [
                        'Minimum Age: 18 years and above',
                        'Employment Type: Salaried / Self-employed',
                        'Minimum Net Income: ₹30,000 per month',
                        'Work Experience (Salaried): Minimum 3–12 months in current employment',
                        'Business Tenure (Self-employed): Minimum business tenure of 3 years',
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanOptionTile(
                      icon: 'loan_amount.png',
                      fallback: Icons.credit_card,
                      title: 'Loan Amount',
                      value: '₹50,000 – ₹3,00,000',
                    ),
                    SizedBox(height: AppDimensions.height(context, 10)),
                    const LoanOptionTile(
                      icon: 'tenure.png',
                      fallback: Icons.history,
                      title: 'Tenure',
                      value: '6 to 15 months (Credit-based)',
                    ),
                    SizedBox(height: AppDimensions.height(context, 18)),
                    const LoanBenefitsCard(
                      title: 'Why Choose Us?',
                      items: [
                        LoanBenefit(
                          icon: 'simple_application.png',
                          fallback: Icons.touch_app,
                          title: 'Simple Application',
                          description: 'Easy-to-follow, 100% digital application process.',
                        ),
                        LoanBenefit(
                          icon: 'multiple_uses.png',
                          fallback: Icons.widgets_outlined,
                          title: 'Multiple Uses',
                          description: 'Suitable for diverse personal financial requirements.',
                        ),
                        LoanBenefit(
                          icon: 'flexible_tenure.png',
                          fallback: Icons.sync,
                          title: 'Flexible Tenure',
                          description: 'Repayment options structured on eligibility and credit terms.',
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 18)),
                    const LoanHowItWorksCard(
                      steps: [
                        (
                          'Select Personal Loan',
                          'Choose loan package catering to immediate requirements.',
                        ),
                        (
                          'Complete Application',
                          'Fill employment details and basic financial profiling.',
                        ),
                        (
                          'Submit Required Documents',
                          'Upload salary slip, bank statement, and KYC.',
                        ),
                        (
                          'Application Review and Decision',
                          'Rapid underwriting assessment followed by disbursement.',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            LoanBottomButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setString('loanType', 'personalLoan');
                if (context.mounted) {
                  Navigator.pushNamed(context, AppRoutes.login);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
