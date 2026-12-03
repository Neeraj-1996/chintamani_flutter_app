import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_calculator_styles.dart';
import 'loan_amount_arc_slider.dart';

class LoanAmountSection extends StatelessWidget {
  const LoanAmountSection({
    super.key,
    required this.amount,
    required this.minAmount,
    required this.maxAmount,
    required this.stepAmount,
    required this.quickAmounts,
    required this.formatCurrency,
    required this.onAmountChanged,
    required this.onDraggingChanged,
  });

  final double amount;
  final double minAmount;
  final double maxAmount;
  final double stepAmount;
  final List<double> quickAmounts;
  final String Function(double) formatCurrency;
  final ValueChanged<double> onAmountChanged;
  final ValueChanged<bool> onDraggingChanged;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.payments_outlined, size: w(18), color: AppColors.blueChinta),
            SizedBox(width: w(8)),
            Text(
              'Choose Loan Amount',
              style: LoanCalculatorStyles.sectionTitle(context),
            ),
          ],
        ),
        SizedBox(height: h(16)),
        LoanAmountArcSlider(
          amount: amount,
          minAmount: minAmount,
          maxAmount: maxAmount,
          stepAmount: stepAmount,
          formatCurrency: formatCurrency,
          onAmountChanged: onAmountChanged,
          onDraggingChanged: onDraggingChanged,
        ),
        SizedBox(height: h(8)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '↓ Min: ${formatCurrency(minAmount)}',
              style: LoanCalculatorStyles.minMaxLabel(context),
            ),
            Text(
              'Max: ${formatCurrency(maxAmount)} ↑',
              style: LoanCalculatorStyles.minMaxLabel(context),
            ),
          ],
        ),
        SizedBox(height: h(14)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: quickAmounts.map((quickAmount) {
            final isSelected = amount == quickAmount;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: w(4)),
                child: GestureDetector(
                  onTap: () => onAmountChanged(quickAmount),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: h(10)),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.illustrationBackground
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(w(10)),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.badgeBackground
                            : Colors.transparent,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      formatCurrency(quickAmount),
                      style: LoanCalculatorStyles.chipText(
                        context,
                        isSelected: isSelected,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: h(24)),
      ],
    );
  }
}
