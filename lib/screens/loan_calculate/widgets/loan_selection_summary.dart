import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_calculator_styles.dart';

class LoanSelectionSummary extends StatelessWidget {
  const LoanSelectionSummary({
    super.key,
    required this.amount,
    required this.tenureMonths,
    required this.isLapLoan,
    required this.formatCurrency,
  });

  final double amount;
  final int? tenureMonths;
  final bool isLapLoan;
  final String Function(double) formatCurrency;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Container(
      padding: EdgeInsets.all(w(14)),
      decoration: LoanCalculatorStyles.summaryBoxDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: w(17),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: w(8)),
              Text(
                'Your Loan Selection',
                style: LoanCalculatorStyles.sectionTitle(context),
              ),
            ],
          ),
          SizedBox(height: h(12)),
          _SummaryRow(
            icon: Icons.payments_outlined,
            label: 'Loan Amount',
            value: formatCurrency(amount),
            isHighlight: true,
          ),
          SizedBox(height: h(10)),
          _SummaryRow(
            icon: Icons.calendar_today_outlined,
            label: 'Repayment Tenure',
            value: tenureMonths != null
                ? '$tenureMonths Months'
                : 'Select tenure',
            isPlaceholder: tenureMonths == null,
          ),
          SizedBox(height: h(10)),
          _SummaryRow(
            icon: Icons.description_outlined,
            label: 'Loan Type',
            value: isLapLoan ? 'Loan Against Property' : 'Personal Loan',
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isHighlight = false,
    this.isPlaceholder = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isHighlight;
  final bool isPlaceholder;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);

    return Row(
      children: [
        Icon(icon, size: w(16), color: AppColors.secondaryText),
        SizedBox(width: w(8)),
        Text(label, style: LoanCalculatorStyles.summaryRowLabel(context)),
        const Spacer(),
        Text(
          value,
          style: LoanCalculatorStyles.summaryRowValue(
            context,
            isHighlight: isHighlight,
            isPlaceholder: isPlaceholder,
          ),
        ),
      ],
    );
  }
}
