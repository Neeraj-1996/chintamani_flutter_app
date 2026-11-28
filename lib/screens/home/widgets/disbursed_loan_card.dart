import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class DisbursedLoanCard extends StatelessWidget {
  const DisbursedLoanCard({
    super.key,
    required this.referenceId,
    required this.onLoanDetailsTap,
  });

  final String referenceId;
  final VoidCallback onLoanDetailsTap;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);

    double h(double value) => AppDimensions.height(context, value);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(18)),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(w(20)),
        border: Border.all(color: AppColors.blueChinta.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: AppColors.blueChinta.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Success Icon
          Container(
            width: w(54),
            height: w(54),
            decoration: BoxDecoration(
              color: AppColors.blueChinta.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.account_balance_wallet_rounded,
              color: AppColors.blueChinta,
              size: w(27),
            ),
          ),

          SizedBox(height: h(16)),

          // Status
          Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: Colors.green,
                size: w(18),
              ),
              SizedBox(width: w(7)),
              Text(
                'LOAN DISBURSED',
                style: TextStyle(
                  color: Colors.green.shade700,
                  fontSize: w(11),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),

          SizedBox(height: h(10)),

          Text(
            'Congratulations!',
            style: TextStyle(
              color: AppColors.darkText,
              fontSize: w(22),
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: h(6)),

          Text(
            'Your loan amount has been disbursed successfully. '
            'You can now view your loan information and repayment details.',
            style: TextStyle(
              color: AppColors.darkText.withValues(alpha: 0.65),
              fontSize: w(13),
              height: 1.5,
            ),
          ),

          SizedBox(height: h(18)),

          // Reference ID
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: w(12), vertical: h(12)),
            decoration: BoxDecoration(
              color: AppColors.screenBackground,
              borderRadius: BorderRadius.circular(w(12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'APPLICATION REFERENCE',
                  style: TextStyle(
                    color: AppColors.darkText.withValues(alpha: 0.55),
                    fontSize: w(10),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: h(5)),
                Text(
                  referenceId,
                  style: TextStyle(
                    color: AppColors.darkText,
                    fontSize: w(14),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: h(18)),

          // Loan Details Button
          SizedBox(
            width: double.infinity,
            height: h(52),
            child: ElevatedButton(
              onPressed: onLoanDetailsTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blueChinta,
                foregroundColor: AppColors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(w(14)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Loan Details',
                    style: TextStyle(
                      fontSize: w(15),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: w(10)),
                  Icon(Icons.arrow_forward_rounded, size: w(20)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
