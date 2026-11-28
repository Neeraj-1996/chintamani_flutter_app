import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_fonts.dart';

class SelectedLoanCard extends StatelessWidget {
  const SelectedLoanCard({super.key, required this.isLapLoan});

  final bool isLapLoan;

  @override
  Widget build(BuildContext context) {
    final loanName = isLapLoan ? 'Loan Against Property' : 'Personal Loan';

    final loanAmount = isLapLoan ? '₹10,00,000' : '₹5,00,000';

    double w(double value) => AppDimensions.width(context, value);

    double h(double value) => AppDimensions.height(context, value);

    TextStyle textStyle({
      double size = 13,
      FontWeight weight = FontWeight.w400,
      Color color = AppColors.darkText,
    }) {
      return TextStyle(
        fontFamily: AppFonts.family,
        fontSize: AppDimensions.fontSize(context, size),
        fontWeight: weight,
        color: color,
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(10)),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(w(20)),
        border: Border.all(color: AppColors.borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.025),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: w(40),
            width: w(40),
            decoration: BoxDecoration(
              color: AppColors.illustrationBackground,
              borderRadius: BorderRadius.circular(w(12)),
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.account_balance_wallet_outlined,
              size: w(22),
              color: AppColors.blueChinta,
            ),
          ),

          SizedBox(width: w(10)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SELECTED LOAN',
                  style: textStyle(
                    size: 10,
                    weight: FontWeight.w500,
                    color: AppColors.secondaryText,
                  ),
                ),

                SizedBox(height: h(3)),

                Text(
                  loanName,
                  style: textStyle(
                    size: 13,
                    weight: FontWeight.w700,
                    color: AppColors.darkText,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: w(4)),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '• Up to',
                style: textStyle(size: 12, color: AppColors.blueChinta),
              ),

              Text(
                loanAmount,
                style: textStyle(
                  size: 13,
                  weight: FontWeight.w600,
                  color: AppColors.blueChinta,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
