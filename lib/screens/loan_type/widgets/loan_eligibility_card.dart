import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';
import '../loan/loan_styles.dart';
import 'loan_asset_icon.dart';

class LoanEligibilityCard extends StatelessWidget {
  const LoanEligibilityCard({
    super.key,
    required this.criteria,
    this.note =
        'Note: Eligibility is subject to verification and credit assessment.',
  });

  final List<String> criteria;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 10)),
      decoration: LoanStyles.card(
        context,
        color: AppColors.illustrationBackground,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LoanAssetIcon(
                asset: 'eligibility.png',
                fallback: Icons.verified_user,
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Text('Eligibility Criteria', style: LoanStyles.label(context)),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          ...criteria.map(
            (item) => Padding(
              padding: EdgeInsets.only(
                bottom: AppDimensions.height(context, 8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: AppDimensions.fontSize(context, 20),
                    color: AppColors.blueChinta,
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Expanded(
                    child: Text(
                      item,
                      style: LoanStyles.body(context, size: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppDimensions.width(context, 10)),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(
                AppDimensions.width(context, 7),
              ),
            ),
            child: Text(
              note,
              style: TextStyle(
                fontFamily: AppFonts.family,
                color: AppColors.secondaryText,
                fontSize: AppDimensions.fontSize(context, 9),
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
