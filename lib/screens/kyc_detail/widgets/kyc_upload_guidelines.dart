import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../kyc_verification_styles.dart';

class KycUploadGuidelines extends StatelessWidget {
  const KycUploadGuidelines({super.key});

  static const _guidelines = [
    _UploadGuideline(
      icon: Icons.center_focus_strong_outlined,
      title: 'Clear Details',
      subtitle: 'Avoid blur &\nglares',
    ),
    _UploadGuideline(
      icon: Icons.crop_free_outlined,
      title: 'Full Frame',
      subtitle: 'All 4 corners\nvisible',
    ),
    _UploadGuideline(
      icon: Icons.wb_sunny_outlined,
      title: 'Good Light',
      subtitle: 'No heavy\nshadows',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: KycVerificationStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: AppDimensions.width(context, 18),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 6)),
              Text(
                'Quick Upload Guidelines',
                style: KycVerificationStyles.sectionHeading(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Row(
            children: _guidelines.asMap().entries.map((entry) {
              final index = entry.key;
              final guideline = entry.value;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < _guidelines.length - 1
                        ? AppDimensions.width(context, 8)
                        : 0,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: AppDimensions.height(context, 12),
                      horizontal: AppDimensions.width(context, 6),
                    ),
                    decoration: KycVerificationStyles.guidelineBoxDecoration(
                      context,
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            guideline.icon,
                            size: AppDimensions.width(context, 16),
                            color: AppColors.blueChinta,
                          ),
                        ),
                        SizedBox(height: AppDimensions.height(context, 8)),
                        Text(
                          guideline.title,
                          textAlign: TextAlign.center,
                          style: KycVerificationStyles.guidelineTitle(context),
                        ),
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          guideline.subtitle,
                          textAlign: TextAlign.center,
                          style: KycVerificationStyles.guidelineSubtitle(
                            context,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _UploadGuideline {
  const _UploadGuideline({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

class KycUidaiPrivacyBanner extends StatelessWidget {
  const KycUidaiPrivacyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: KycVerificationStyles.privacyNoticeDecoration(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lock_person_outlined,
            size: AppDimensions.width(context, 20),
            color: AppColors.blueChinta,
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Expanded(
            child: Text(
              'Your Aadhaar details are masked as per UIDAI norms. We store your data with bank-grade encryption exclusively for your loan sanctioning.',
              style: KycVerificationStyles.privacyText(context),
            ),
          ),
        ],
      ),
    );
  }
}
