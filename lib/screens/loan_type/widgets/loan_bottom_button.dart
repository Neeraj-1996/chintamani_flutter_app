import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';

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
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(
            Icons.arrow_forward,
            size: AppDimensions.fontSize(context, 17),
          ),
          label: Text(
            label,
            style: TextStyle(
              fontFamily: AppFonts.family,
              fontSize: AppDimensions.fontSize(context, 12),
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueChinta,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppDimensions.width(context, 9),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
