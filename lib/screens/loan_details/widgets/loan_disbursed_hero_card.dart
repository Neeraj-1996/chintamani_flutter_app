import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_details_styles.dart';

class LoanDisbursedHeroCard extends StatelessWidget {
  const LoanDisbursedHeroCard({
    super.key,
    required this.loanType,
    required this.loanId,
    required this.disbursedAmount,
    required this.applicationDate,
    required this.tenure,
    required this.onCopyLoanId,
  });

  final String loanType;
  final String loanId;
  final String disbursedAmount;
  final String applicationDate;
  final String tenure;
  final VoidCallback onCopyLoanId;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 18)),
      child: Container(
        decoration: LoanDetailsStyles.disbursedHeroCardDecoration(context),
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.32,
                child: Image.asset(
                  AppAssets.loanDetailHalfCircle,
                  fit: BoxFit.contain,
                  alignment: Alignment.centerRight,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppDimensions.width(context, 18)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.width(context, 10),
                          vertical: AppDimensions.height(context, 4),
                        ),
                        decoration: LoanDetailsStyles.heroGlassPillDecoration(
                          context,
                        ),
                        child: Text(
                          loanType,
                          style: LoanDetailsStyles.cardPillText(context),
                        ),
                      ),
                      GestureDetector(
                        onTap: onCopyLoanId,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.width(context, 10),
                            vertical: AppDimensions.height(context, 4),
                          ),
                          decoration:
                              LoanDetailsStyles.heroGlassPillDecoration(
                                context,
                              ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                loanId,
                                style: LoanDetailsStyles.cardPillText(context),
                              ),
                              SizedBox(width: AppDimensions.width(context, 5)),
                              Icon(
                                Icons.copy_rounded,
                                size: AppDimensions.width(context, 12),
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 18)),
                  Text(
                    'DISBURSED LOAN AMOUNT',
                    style: LoanDetailsStyles.cardEyebrow(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 4)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        disbursedAmount,
                        style: LoanDetailsStyles.cardAmount(context),
                      ),
                      SizedBox(width: AppDimensions.width(context, 10)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check,
                            size: AppDimensions.width(context, 14),
                            color: AppColors.badgeBackground,
                          ),
                          SizedBox(width: AppDimensions.width(context, 3)),
                          Text(
                            'Disbursed',
                            style: LoanDetailsStyles.cardDisbursedTag(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 16)),
                  Divider(
                    height: 1,
                    color: AppColors.white.withValues(alpha: 0.16),
                  ),
                  SizedBox(height: AppDimensions.height(context, 14)),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'APPLICATION DATE',
                              style: LoanDetailsStyles.cardMetaLabel(context),
                            ),
                            SizedBox(height: AppDimensions.height(context, 3)),
                            Text(
                              applicationDate,
                              style: LoanDetailsStyles.cardMetaValue(context),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TENURE',
                              style: LoanDetailsStyles.cardMetaLabel(context),
                            ),
                            SizedBox(height: AppDimensions.height(context, 3)),
                            Text(
                              tenure,
                              style: LoanDetailsStyles.cardMetaValue(context),
                            ),
                          ],
                        ),
                      ),
                    ],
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
