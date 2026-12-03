import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_calculator_styles.dart';

class LoanTenureSection extends StatelessWidget {
  const LoanTenureSection({
    super.key,
    required this.selectedMonths,
    required this.onSelected,
  });

  final int? selectedMonths;
  final ValueChanged<int> onSelected;

  static const _tenureOptions = [
    _TenureOption(tag: 'Fast Payoff', months: 6, subtitle: 'Short-term'),
    _TenureOption(tag: 'Balanced Plan', months: 9, subtitle: 'Moderate'),
    _TenureOption(tag: 'Most Popular', months: 12, subtitle: 'Recommended'),
    _TenureOption(tag: 'Lowest EMI', months: 18, subtitle: 'Flexible span'),
  ];

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.access_time, size: w(18), color: AppColors.blueChinta),
            SizedBox(width: w(8)),
            Text(
              'Choose Repayment Tenure',
              style: LoanCalculatorStyles.sectionTitle(context),
            ),
          ],
        ),
        SizedBox(height: h(4)),
        Text(
          'Select your preferred tenure.',
          style: LoanCalculatorStyles.sectionSubtitle(context),
        ),
        SizedBox(height: h(14)),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _tenureOptions.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: w(12),
            mainAxisSpacing: h(12),
            childAspectRatio: 1.48,
          ),
          itemBuilder: (context, index) {
            final item = _tenureOptions[index];
            final isSelected = selectedMonths == item.months;

            return GestureDetector(
              onTap: () => onSelected(item.months),
              child: Container(
                padding: EdgeInsets.all(w(12)),
                decoration: LoanCalculatorStyles.tenureCardDecoration(
                  context,
                  isSelected: isSelected,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.tag,
                          style: LoanCalculatorStyles.tenureTag(
                            context,
                            isSelected: isSelected,
                          ),
                        ),
                        Container(
                          width: w(16),
                          height: w(16),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? AppColors.blueChinta
                                : AppColors.white,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.blueChinta
                                  : AppColors.borderColor,
                              width: 1.5,
                            ),
                          ),
                          child: isSelected
                              ? Icon(
                                  Icons.check,
                                  size: w(10),
                                  color: AppColors.white,
                                )
                              : null,
                        ),
                      ],
                    ),
                    Text(
                      '${item.months} Months',
                      style: LoanCalculatorStyles.tenureDuration(
                        context,
                        isSelected: isSelected,
                      ),
                    ),
                    Text(
                      item.subtitle,
                      style: LoanCalculatorStyles.tenureSubTag(context),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        SizedBox(height: h(20)),
      ],
    );
  }
}

class _TenureOption {
  const _TenureOption({
    required this.tag,
    required this.months,
    required this.subtitle,
  });

  final String tag;
  final int months;
  final String subtitle;
}
