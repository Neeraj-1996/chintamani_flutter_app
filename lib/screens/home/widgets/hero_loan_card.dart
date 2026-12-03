import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_dimensions.dart';
import '../home_dashboard_data.dart';
import '../home_styles.dart';

class HeroLoanCard extends StatelessWidget {
  final HomeDashboardData data;
  final VoidCallback onCopyReference;
  final VoidCallback? onLoanDetailsTap;

  const HeroLoanCard({
    super.key,
    required this.data,
    required this.onCopyReference,
    this.onLoanDetailsTap,
  });

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    final bool isDisbursed =
        data.statusLabel.trim().toLowerCase() == 'disbursed';
    final bool isRejected = data.statusLabel.trim().toLowerCase() == 'rejected';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(18)),
      decoration: HomeStyles.heroGradientCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Loan Type and Reference ID
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: w(10),
                  vertical: h(5),
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(w(20)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: w(6),
                      height: w(6),
                      decoration: const BoxDecoration(
                        color: AppColors.badgeBackground,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: w(6)),
                    Text(
                      data.loanType.toUpperCase(),
                      style: HomeStyles.heroBadgeText(context),
                    ),
                  ],
                ),
              ),

              GestureDetector(
                onTap: onCopyReference,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      data.referenceId,
                      style: HomeStyles.heroRefIdText(context),
                    ),
                    SizedBox(width: w(5)),
                    Icon(
                      Icons.copy_rounded,
                      size: w(13),
                      color: AppColors.white.withValues(alpha: 0.85),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: h(8)),

          Text(
            'Applied on ${data.applicationDate}',
            style: HomeStyles.heroMetaText(context),
          ),

          SizedBox(height: h(16)),

          // Loan Amount
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LOAN AMOUNT',
                      // isDisbursed ? 'DISBURSED AMOUNT' : 'LOAN AMOUNT',
                      style: HomeStyles.heroCaptionText(context),
                    ),
                    SizedBox(height: h(4)),
                    Text(
                      data.loanAmount,
                      style: HomeStyles.heroAmountText(context),
                    ),
                  ],
                ),
              ),

              Container(
                width: w(46),
                height: w(46),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  border: Border.all(
                    color: AppColors.badgeBackground.withValues(alpha: 0.45),
                    width: 1.5,
                  ),
                ),
                child: OverflowBox(
                  maxWidth: w(100),
                  maxHeight: w(100),
                  child: Image.asset(
                    AppAssets.circleLogo,
                    width: w(80),
                    height: w(80),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: h(16)),

          // Tenure and EMI
          Container(
            padding: EdgeInsets.symmetric(horizontal: w(12), vertical: h(9)),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(w(10)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: w(14),
                  color: AppColors.badgeBackground,
                ),
                SizedBox(width: w(6)),
                Text(
                  data.tenureMonths > 0 ? '${data.tenureMonths} Months' : '—',
                  style: HomeStyles.heroMetaText(context),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: w(10)),
                  child: Text('•', style: HomeStyles.heroMetaText(context)),
                ),

                Icon(
                  Icons.currency_rupee_rounded,
                  size: w(14),
                  color: AppColors.badgeBackground,
                ),
                SizedBox(width: w(3)),
                Expanded(
                  child: Text(
                    'EMI: ${data.monthlyEmi}',
                    style: HomeStyles.heroMetaText(context),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: h(12)),

          // Loan Status
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: w(12),
                    vertical: h(9),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(w(20)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isDisbursed ? Icons.check_circle_rounded : Icons.circle,
                        size: w(13),
                        color: isDisbursed
                            ? Colors.greenAccent
                            : AppColors.white,
                      ),
                      SizedBox(width: w(8)),
                      Expanded(
                        child: Text(
                          isDisbursed
                              ? 'LOAN DISBURSED'
                              : isRejected
                              ? 'LOAN REJECTED'
                              : '${data.statusLabel} '
                                    '(Step ${data.currentStep} '
                                    'of ${data.totalSteps})',
                          style: HomeStyles.heroStatusText(context),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(width: w(10)),

              Text(
                'RATE: ${data.aprRate}',
                style: HomeStyles.heroCaptionText(context),
              ),
            ],
          ),

          // Loan Details Button - Disbursed Only
          if (isDisbursed) ...[
            SizedBox(height: h(16)),

            SizedBox(
              width: double.infinity,
              height: h(48),
              child: ElevatedButton(
                onPressed: onLoanDetailsTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.blueChinta,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(w(12)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Loan Details',
                      style: TextStyle(
                        fontSize: w(14),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: w(8)),
                    Icon(Icons.arrow_forward_rounded, size: w(19)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
