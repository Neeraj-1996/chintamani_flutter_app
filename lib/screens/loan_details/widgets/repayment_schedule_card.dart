import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_details_styles.dart';

class RepaymentScheduleCard extends StatelessWidget {
  const RepaymentScheduleCard({
    super.key,
    required this.firstEmiDate,
    required this.upcomingEmiAmount,
    required this.bankName,
    required this.maskedAccount,
    required this.repaymentFrequency,
  });

  final String firstEmiDate;
  final String upcomingEmiAmount;
  final String bankName;
  final String maskedAccount;
  final String repaymentFrequency;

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
                  Icons.calendar_month_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Text(
                'Repayment Schedule',
                style: LoanDetailsStyles.sectionTitle(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 14)),
            decoration: LoanDetailsStyles.subContainerDecoration(context),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'UPCOMING EMI',
                      style: LoanDetailsStyles.metricLabel(context),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.width(context, 9),
                        vertical: AppDimensions.height(context, 3),
                      ),
                      decoration: LoanDetailsStyles.statusPillDecoration(
                        context,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AppColors.blueChinta,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: AppDimensions.width(context, 5)),
                          Text(
                            'Auto-Debit Active',
                            style: LoanDetailsStyles.statusBadgeText(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.height(context, 12)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Due Date',
                          style: LoanDetailsStyles.subText(context),
                        ),
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          firstEmiDate,
                          style: LoanDetailsStyles.emiDateValue(context),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'EMI Amount',
                          style: LoanDetailsStyles.subText(context),
                        ),
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          upcomingEmiAmount,
                          style: LoanDetailsStyles.emiAmountValue(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: LoanDetailsStyles.subContainerDecoration(context),
            child: Row(
              children: [
                Container(
                  width: AppDimensions.width(context, 38),
                  height: AppDimensions.width(context, 38),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.width(context, 10),
                    ),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Icon(
                    Icons.account_balance_outlined,
                    color: AppColors.blueChinta,
                    size: AppDimensions.width(context, 19),
                  ),
                ),
                SizedBox(width: AppDimensions.width(context, 10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bankName,
                        style: LoanDetailsStyles.bankNameText(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 2)),
                      Text(
                        maskedAccount,
                        style: LoanDetailsStyles.subText(context),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 8),
                    vertical: AppDimensions.height(context, 4),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Text(
                    'E-NACH',
                    style: LoanDetailsStyles.regdText(context),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Repayment Frequency',
                style: LoanDetailsStyles.subText(context),
              ),
              Text(
                repaymentFrequency,
                style: LoanDetailsStyles.frequencyValueText(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
