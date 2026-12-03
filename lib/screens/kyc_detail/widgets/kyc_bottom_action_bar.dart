import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../kyc_verification_styles.dart';

class KycBottomActionBar extends StatelessWidget {
  const KycBottomActionBar({
    super.key,
    required this.verifiedCount,
    required this.requiredCount,
    required this.isUploading,
    required this.onContinue,
  });

  final int verifiedCount;
  final int requiredCount;
  final bool isUploading;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final remaining = requiredCount - verifiedCount;
    final canContinue = remaining == 0 && !isUploading;

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 10),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: KycVerificationStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 7),
                      height: AppDimensions.width(context, 7),
                      decoration: const BoxDecoration(
                        color: AppColors.blueChinta,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Text(
                      '$verifiedCount of $requiredCount required documents verified',
                      style: KycVerificationStyles.bottomProgressText(context),
                    ),
                  ],
                ),
                Text(
                  remaining == 0 ? 'Ready' : '$remaining left',
                  style: KycVerificationStyles.bottomRemainingText(context),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 10)),
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: canContinue ? onContinue : null,
                style: KycVerificationStyles.primaryButtonStyle(
                  context,
                  isEnabled: canContinue,
                ),
                child: isUploading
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
                            'Continue',
                            style: KycVerificationStyles.ctaButtonText(context),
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
                  Icons.verified_user_outlined,
                  size: AppDimensions.width(context, 12),
                  color: AppColors.secondaryText,
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Text(
                  'RBI Regulated NBFC Partner • 256-Bit SSL Protection',
                  style: KycVerificationStyles.footerCaptionText(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
