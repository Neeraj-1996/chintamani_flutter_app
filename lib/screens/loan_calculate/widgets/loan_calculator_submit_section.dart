import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_button.dart';
import '../loan_calculator_styles.dart';

class LoanCalculatorSubmitSection extends StatelessWidget {
  const LoanCalculatorSubmitSection({
    super.key,
    required this.isEnabled,
    required this.isLoading,
    required this.onSubmit,
  });

  final bool isEnabled;
  final bool isLoading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Column(
      children: [
        AppButton(
          label: 'Submit Application',
          onPressed: isEnabled ? onSubmit : null,
          isLoading: isLoading,
          showArrow: true,
          minimumHeight: 50,
          fontSize: 16,
          backgroundColor: AppColors.primaryText,
        ),
        SizedBox(height: h(12)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: w(12), color: AppColors.primaryText),
            SizedBox(width: w(4)),
            Text(
              '256-Bit SSL Encrypted',
              style: LoanCalculatorStyles.footerSecurityText(context),
            ),
            SizedBox(width: w(14)),
            Icon(
              Icons.verified_user,
              size: w(12),
              color: AppColors.primaryText,
            ),
            SizedBox(width: w(4)),
            Text(
              'RBI Regulated NBFC',
              style: LoanCalculatorStyles.footerSecurityText(context),
            ),
          ],
        ),
        SizedBox(height: h(4)),
        Center(
          child: Text(
            'Chintamani Finlease Limited',
            style: LoanCalculatorStyles.footerSecurityText(context),
          ),
        ),
      ],
    );
  }
}
