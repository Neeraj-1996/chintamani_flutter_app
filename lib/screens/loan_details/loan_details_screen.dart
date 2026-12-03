import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../home/home_dashboard_data.dart';
import 'widgets/loan_breakdown_card.dart';
import 'widgets/loan_details_app_bar.dart';
import 'widgets/loan_details_bottom_bar.dart';
import 'widgets/loan_details_status_header.dart';
import 'widgets/loan_documents_card.dart';
import 'widgets/loan_disbursed_hero_card.dart';
import 'widgets/repayment_schedule_card.dart';

class LoanDetailsScreen extends StatelessWidget {
  const LoanDetailsScreen({super.key, this.data});

  final HomeDashboardData? data;

  String get _loanType => data?.loanType ?? '—';
  String get _loanId => data?.referenceId ?? '—';
  String get _disbursedAmount => data?.loanAmount ?? '—';
  String get _applicationDate => data?.applicationDate ?? '—';
  String get _tenure => data != null && data!.tenureMonths > 0
      ? '${data!.tenureMonths} Months'
      : '—';
  String get _interestRate => data?.aprRate ?? '—';
  String get _upcomingEmiAmount => data?.monthlyEmi ?? '—';

  void _copyLoanId(BuildContext context) {
    Clipboard.setData(ClipboardData(text: _loanId));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Loan ID $_loanId copied to clipboard'),
        backgroundColor: AppColors.blueChinta,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: const LoanDetailsAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.width(context, 16),
          vertical: AppDimensions.height(context, 16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const LoanDetailsStatusHeader(),
            SizedBox(height: AppDimensions.height(context, 16)),
            LoanDisbursedHeroCard(
              loanType: _loanType,
              loanId: _loanId,
              disbursedAmount: _disbursedAmount,
              applicationDate: _applicationDate,
              tenure: _tenure,
              onCopyLoanId: () => _copyLoanId(context),
            ),
            SizedBox(height: AppDimensions.height(context, 16)),
            LoanBreakdownCard(
              loanAmount: _disbursedAmount,
              interestRate: _interestRate,
              processingFee: '—',
              netDisbursed: '—',
              totalRepayment: '—',
              firstEmiDate: '—',
            ),
            SizedBox(height: AppDimensions.height(context, 16)),
            RepaymentScheduleCard(
              firstEmiDate: '—',
              upcomingEmiAmount: _upcomingEmiAmount,
              bankName: '—',
              maskedAccount: '—',
              repaymentFrequency: '—',
            ),
            SizedBox(height: AppDimensions.height(context, 16)),
            const LoanDocumentsCard(),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
      bottomNavigationBar: const LoanDetailsBottomBar(),
    );
  }
}
