import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../review_model/loan_journey_app_bar.dart';
import '../basic_details_styles.dart';

class BasicDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const BasicDetailsAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    return LoanJourneyAppBar(
      title: Text(
        'Loan Application\nFlow',
        style: BasicDetailsStyles.appBarTitle(context),
      ),
      backIcon: Icons.arrow_back,
      backIconColor: AppColors.primaryText,
      backIconSize: AppDimensions.width(context, 22),
      actions: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 10),
            vertical: AppDimensions.height(context, 5),
          ),
          decoration: BasicDetailsStyles.pillBadgeDecoration(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 14),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 4)),
              Text(
                '256-Bit\nSSL',
                style: BasicDetailsStyles.sslBadgeText(context),
              ),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 10)),
        CircleAvatar(
          radius: AppDimensions.width(context, 16),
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

class BasicDetailsProgressCard extends StatelessWidget {
  const BasicDetailsProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'CHINTAMANI',
                style: BasicDetailsStyles.brandTitle(context),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 7),
                  vertical: AppDimensions.height(context, 2),
                ),
                decoration: BasicDetailsStyles.tagBadgeDecoration(),
                child: Text(
                  'NBFC',
                  style: BasicDetailsStyles.nbfcTagText(context),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: BasicDetailsStyles.pillBadgeDecoration(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: AppDimensions.width(context, 12),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      'RBI Regd.',
                      style: BasicDetailsStyles.badgeLabelText(context),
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
              Text(
                'Step 4 of 6 • Basic Details',
                style: BasicDetailsStyles.stepLabelText(context),
              ),
              Text(
                '67% Completed',
                style: BasicDetailsStyles.stepPercentText(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: 4 / 6,
              minHeight: AppDimensions.height(context, 5),
              backgroundColor: AppColors.lightblue,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.blueChinta,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BasicDetailsIdentityBanner extends StatelessWidget {
  const BasicDetailsIdentityBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.bannerDecoration(context),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      size: AppDimensions.width(context, 14),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 5)),
                    Text(
                      'IDENTITY CHECK',
                      style: BasicDetailsStyles.bannerEyebrow(context),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.height(context, 6)),
                Text(
                  'Complete Your Profile',
                  style: BasicDetailsStyles.bannerHeading(context),
                ),
                SizedBox(height: AppDimensions.height(context, 6)),
                Text(
                  'Just a few structured points to fast-track your instant credit disbursement.',
                  style: BasicDetailsStyles.bannerSubtitle(context),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 12)),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: AppDimensions.width(context, 84),
                height: AppDimensions.width(context, 72),
                padding: EdgeInsets.all(AppDimensions.width(context, 10)),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.width(context, 14),
                  ),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 26),
                      height: AppDimensions.width(context, 34),
                      decoration: BoxDecoration(
                        color: AppColors.badgeBackground,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        Icons.person,
                        color: AppColors.blueChinta,
                        size: AppDimensions.width(context, 18),
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 5,
                            decoration: BoxDecoration(
                              color: AppColors.blueChinta,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            height: 4,
                            width: 24,
                            decoration: BoxDecoration(
                              color: AppColors.lightblue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            height: 4,
                            width: 18,
                            decoration: BoxDecoration(
                              color: AppColors.lightblue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: -4,
                bottom: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.blueChinta,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: AppColors.white,
                    size: AppDimensions.width(context, 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BasicDetailsSectionHeader extends StatelessWidget {
  const BasicDetailsSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppDimensions.width(context, 36),
          height: AppDimensions.width(context, 36),
          decoration: BasicDetailsStyles.sectionIconDecoration(context),
          child: Icon(
            icon,
            size: AppDimensions.width(context, 18),
            color: AppColors.blueChinta,
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: BasicDetailsStyles.sectionTitle(context)),
              SizedBox(height: AppDimensions.height(context, 2)),
              Text(
                subtitle,
                style: BasicDetailsStyles.sectionSubtitle(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
