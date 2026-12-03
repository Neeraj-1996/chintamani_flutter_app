import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/selected_loan_card.dart';
import '../loan_calculator_styles.dart';

class LoanCalculatorHeader extends StatelessWidget {
  const LoanCalculatorHeader({
    super.key,
    required this.isLapLoan,
    required this.onLoanTypeTap,
  });

  final bool isLapLoan;
  final VoidCallback onLoanTypeTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Loan Calculator', style: LoanCalculatorStyles.pageTitle(context)),
        SizedBox(height: AppDimensions.height(context, 4)),
        Text(
          'Choose the loan amount that works for you.',
          style: LoanCalculatorStyles.pageSubtitle(context),
        ),
        SizedBox(height: AppDimensions.height(context, 16)),
        GestureDetector(
          onTap: onLoanTypeTap,
          child: SelectedLoanCard(isLapLoan: isLapLoan),
        ),
      ],
    );
  }
}
