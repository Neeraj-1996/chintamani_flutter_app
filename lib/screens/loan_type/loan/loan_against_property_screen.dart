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

class LoanAgainstPropertyScreen extends StatelessWidget {
  const LoanAgainstPropertyScreen({super.key});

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
                      image: AppAssets.loanAgainstProperty,
                      badge: '🏢 Property-Backed Financing',
                      title: 'Loan Against Property',
                      description: 'Unlock the financial value of your property and access funds for your personal or business requirements.',
                      fallbackIcon: Icons.home_work_outlined,
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanAboutCard(
                      description: 'Managing large expenses while retaining ownership of your property can be a smart financial move. With Chintamani Finlease, you can avail a Loan Against Property (LAP) to unlock the value of your residential or commercial property.',
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanFactsGrid(
                      items: [
                        LoanFactData(
                          icon: 'rupee.png',
                          fallback: Icons.currency_rupee,
                          title: 'Loan Amount',
                          value: '₹2L – ₹10L',
                        ),
                        LoanFactData(
                          icon: 'calendar.png',
                          fallback: Icons.calendar_month,
                          title: 'Loan Tenure',
                          value: 'Up to 5 Years',
                        ),
                        LoanFactData(
                          icon: 'property.png',
                          fallback: Icons.apartment,
                          title: 'Property Type',
                          value: 'Res. / Comm.',
                        ),
                        LoanFactData(
                          icon: 'security.png',
                          fallback: Icons.verified_user,
                          title: 'Loan Security',
                          value: 'Property',
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanDocumentsCard(
                      subtitle: '6 items for verification & legal check',
                      documents: [
                        LoanDocumentData(
                          icon: 'property_documents.png',
                          fallback: Icons.folder_open,
                          text: 'Full set of Property Papers, including Link Documents',
                        ),
                        LoanDocumentData(
                          icon: 'salary_slip.png',
                          fallback: Icons.receipt_long,
                          text: 'Last Three-month Salary Slip (for salaried)',
                        ),
                        LoanDocumentData(
                          icon: 'itr.png',
                          fallback: Icons.receipt,
                          text: 'Three-years Income Tax Return (for self-employed)',
                        ),
                        LoanDocumentData(
                          icon: 'bank_statement.png',
                          fallback: Icons.account_balance,
                          text: 'Last Three-months Bank Statement',
                        ),
                        LoanDocumentData(
                          icon: 'kyc.png',
                          fallback: Icons.badge,
                          text: 'KYC Documents (Aadhaar & PAN Card)',
                        ),
                        LoanDocumentData(
                          icon: 'address_proof.png',
                          fallback: Icons.electric_meter_outlined,
                          text: 'Utility Bill for the Property offered as Security',
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanEligibilityCard(
                      criteria: [
                        'Must provide Address Proof (Aadhaar Card or Passport)',
                        '3 Years ITR / Salary Slip (if required)',
                        'GST Returns (if applicable)',
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 14)),
                    const LoanOptionTile(
                      icon: 'loan_amount.png',
                      fallback: Icons.currency_rupee,
                      title: 'Loan Amount',
                      value: '₹2,00,000 – ₹10,00,000',
                    ),
                    SizedBox(height: AppDimensions.height(context, 10)),
                    const LoanOptionTile(
                      icon: 'tenure.png',
                      fallback: Icons.history,
                      title: 'Tenure',
                      value: 'Up to 5 years (Credit & Property based)',
                    ),
                    SizedBox(height: AppDimensions.height(context, 18)),
                    const LoanBenefitsCard(
                      title: 'Why Choose Loan Against Property?',
                      items: [
                        LoanBenefit(
                          icon: 'property_value.png',
                          fallback: Icons.key_outlined,
                          title: 'Unlock Property Value',
                          description:
                              'Access financing against eligible property.',
                        ),
                        LoanBenefit(
                          icon: 'ownership.png',
                          fallback: Icons.security,
                          title: 'Retain Ownership',
                          description: 'Continue owning your property, subject to loan terms.',
                        ),
                        LoanBenefit(
                          icon: 'multiple_uses.png',
                          fallback: Icons.account_balance_wallet_outlined,
                          title: 'Multiple Financial Needs',
                          description: 'Funding options for personal or business requirements.',
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 18)),
                    const LoanHowItWorksCard(
                      steps: [
                        (
                          'Select Loan Against Property',
                          'Choose LAP package catering to immediate property-backed requirements.',
                        ),
                        (
                          'Submit Property and Personal Details',
                          'Fill property location, ownership details, and applicant profile.',
                        ),
                        (
                          'Complete Document Verification',
                          'Upload title deeds, link documents, tax receipts, and KYC.',
                        ),
                        (
                          'Property Assessment and Decision',
                          'Technical and legal verification followed by loan approval.',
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
                await prefs.setString('loanType', 'LAPLoan');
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
