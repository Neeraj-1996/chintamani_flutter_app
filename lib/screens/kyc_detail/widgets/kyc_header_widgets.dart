import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../kyc_verification_styles.dart';

class KycStepProgressHeader extends StatelessWidget {
  const KycStepProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 10),
                vertical: AppDimensions.height(context, 5),
              ),
              decoration: KycVerificationStyles.stepPillDecoration(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppDimensions.width(context, 6),
                    height: AppDimensions.width(context, 6),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Text(
                    'STEP 5 OF 6 • KYC VERIFICATION',
                    style: KycVerificationStyles.stepBadgeText(context),
                  ),
                ],
              ),
            ),
            Text(
              '75% Complete',
              style: KycVerificationStyles.stepPercentText(context),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 10)),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: 0.75,
            minHeight: AppDimensions.height(context, 5),
            backgroundColor: AppColors.badgeBackground,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.blueChinta,
            ),
          ),
        ),
      ],
    );
  }
}

class KycHeroBanner extends StatelessWidget {
  const KycHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Let’s isYour\nIdentity',
                style: KycVerificationStyles.heroTitle(context),
              ),
              SizedBox(height: AppDimensions.height(context, 8)),
              Text(
                'Just a few documents and you\'re ready to receive instant disbursal.',
                style: KycVerificationStyles.heroSubtitle(context),
              ),
              SizedBox(height: AppDimensions.height(context, 12)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 6),
                ),
                decoration: KycVerificationStyles.securityPillDecoration(
                  context,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: AppDimensions.width(context, 14),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Text(
                      'Safe & Encrypted (256-Bit SSL)',
                      style: KycVerificationStyles.securityPillText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 12)),
        Container(
          width: AppDimensions.width(context, 96),
          height: AppDimensions.width(context, 96),
          padding: EdgeInsets.all(AppDimensions.width(context, 12)),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(
              AppDimensions.width(context, 18),
            ),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: AppDimensions.width(context, 56),
                  height: AppDimensions.width(context, 42),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.illustrationBackground,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.badgeBackground),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 20,
                        decoration: BoxDecoration(
                          color: AppColors.blueChinta,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 12,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(height: 3, color: AppColors.blueChinta),
                            const SizedBox(height: 3),
                            Container(
                              height: 3,
                              color: AppColors.badgeBackground,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 2,
                right: 2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.blueChinta,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield,
                    size: 11,
                    color: AppColors.white,
                  ),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.badgeBackground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    size: 12,
                    color: AppColors.blueChinta,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
