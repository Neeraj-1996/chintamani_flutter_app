import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_details_styles.dart';

class LoanDetailsBottomBar extends StatelessWidget {
  const LoanDetailsBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 12),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: LoanDetailsStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: () {},
                style: LoanDetailsStyles.primaryButtonStyle(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View Repayment Schedule',
                      style: LoanDetailsStyles.ctaButtonText(context),
                    ),
                    SizedBox(width: AppDimensions.width(context, 8)),
                    Icon(
                      Icons.arrow_forward,
                      size: AppDimensions.width(context, 18),
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: AppDimensions.height(context, 10)),
            GestureDetector(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.headset_mic_outlined,
                    size: AppDimensions.width(context, 14),
                    color: AppColors.blueChinta,
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Text(
                    'Need help with this loan? ',
                    style: LoanDetailsStyles.supportText(context),
                  ),
                  Text(
                    'Contact Support',
                    style: LoanDetailsStyles.supportLinkText(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
