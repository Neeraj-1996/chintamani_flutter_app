import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_button.dart';

class LoanBottomButton extends StatelessWidget {
  const LoanBottomButton({
    super.key,
    this.label = 'Proceed Securely',
    this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 10),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 14),
      ),
      decoration: BoxDecoration(
        color: AppColors.screenBackground,
        boxShadow: [
          BoxShadow(
            color: const Color(0x14000000),
            blurRadius: AppDimensions.width(context, 8),
            offset: Offset(0, -AppDimensions.height(context, 3)),
          ),
        ],
      ),
      child: SizedBox(
        height: AppDimensions.height(context, 50),
        width: double.infinity,
        child: AppButton(
          label: label,
          onPressed: onPressed,
          showArrow: true,
          backgroundColor: AppColors.blueChinta,
          foregroundColor: AppColors.white,
          minimumHeight: 50,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
