import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../review_model/loan_journey_app_bar.dart';
import '../kyc_verification_styles.dart';

class KycVerificationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const KycVerificationAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    return LoanJourneyAppBar(
      backIcon: Icons.arrow_back_ios_new,
      backIconColor: AppColors.primaryText,
      backIconSize: AppDimensions.width(context, 18),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kyc Verification',
            style: KycVerificationStyles.appBarTitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 2)),
          Row(
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 12),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 4)),
              Text(
                '256-Bit SSL Encrypted',
                style: KycVerificationStyles.appBarSubtitle(context),
              ),
            ],
          ),
        ],
      ),
      actions: [
        CircleAvatar(
          radius: AppDimensions.width(context, 17),
          backgroundColor: AppColors.blueChinta,
          child: Icon(
            Icons.person_outline,
            color: AppColors.white,
            size: AppDimensions.width(context, 18),
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 16)),
      ],
      showDivider: true,
    );
  }
}
