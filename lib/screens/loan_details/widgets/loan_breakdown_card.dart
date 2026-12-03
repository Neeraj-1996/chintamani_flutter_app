import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_details_styles.dart';

class LoanBreakdownCard extends StatelessWidget {
  const LoanBreakdownCard({
    super.key,
    required this.loanAmount,
    required this.interestRate,
    required this.processingFee,
    required this.netDisbursed,
    required this.totalRepayment,
    required this.firstEmiDate,
  });

  final String loanAmount;
  final String interestRate;
  final String processingFee;
  final String netDisbursed;
  final String totalRepayment;
  final String firstEmiDate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: LoanDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 34),
                height: AppDimensions.width(context, 34),
                decoration: LoanDetailsStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.analytics_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  'Loan Breakdown',
                  style: LoanDetailsStyles.sectionTitle(context),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: LoanDetailsStyles.regdPillDecoration(context),
                child: Text(
                  'VERIFIED',
                  style: LoanDetailsStyles.regdText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Row(
            children: [
              Expanded(
                child: _MetricTile(label: 'LOAN AMOUNT', value: loanAmount),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _MetricTile(label: 'INTEREST RATE', value: interestRate),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'PROCESSING FEE',
                  value: processingFee,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _MetricTile(label: 'NET DISBURSED', value: netDisbursed),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'TOTAL REPAYMENT',
                  value: totalRepayment,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _MetricTile(
                  label: 'FIRST EMI DATE',
                  value: firstEmiDate,
                  isAccent: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    this.isAccent = false,
  });

  final String label;
  final String value;
  final bool isAccent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 12),
        vertical: AppDimensions.height(context, 11),
      ),
      decoration: LoanDetailsStyles.metricTileDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: LoanDetailsStyles.metricLabel(context)),
          SizedBox(height: AppDimensions.height(context, 4)),
          Text(
            value,
            style: LoanDetailsStyles.metricValue(context, isAccent: isAccent),
          ),
        ],
      ),
    );
  }
}
