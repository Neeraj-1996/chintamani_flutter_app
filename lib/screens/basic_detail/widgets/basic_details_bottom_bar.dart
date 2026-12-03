import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../basic_details_styles.dart';

class BasicDetailsBottomBar extends StatelessWidget {
  const BasicDetailsBottomBar({
    super.key,
    required this.isEnabled,
    required this.isSubmitting,
    required this.onContinue,
  });

  final bool isEnabled;
  final bool isSubmitting;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 12),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: BasicDetailsStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: isEnabled && !isSubmitting ? onContinue : null,
                style: BasicDetailsStyles.primaryButtonStyle(
                  context,
                  isEnabled: isEnabled && !isSubmitting,
                ),
                child: isSubmitting
                    ? SizedBox(
                        width: AppDimensions.width(context, 20),
                        height: AppDimensions.width(context, 20),
                        child: const CircularProgressIndicator(
                          color: AppColors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Continue to KYC',
                            style: BasicDetailsStyles.ctaButtonText(context),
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
            SizedBox(height: AppDimensions.height(context, 8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.lock_outline,
                  size: AppDimensions.width(context, 12),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Text(
                  'Encrypted 256-bit SSL • Data protected under IT Act 2000',
                  style: BasicDetailsStyles.helperText(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
