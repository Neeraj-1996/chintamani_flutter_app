import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import 'app_update_styles.dart';

class AppUpdateScreen extends StatelessWidget {
  const AppUpdateScreen({
    super.key,
    this.installedVersion = 'v1.0.5',
    this.latestVersion = 'v1.2.0',
    this.isForceUpdate = false,
    this.onUpdateNow,
    this.onMaybeLater,
  });

  final String installedVersion;
  final String latestVersion;
  final bool isForceUpdate;
  final VoidCallback? onUpdateNow;
  final VoidCallback? onMaybeLater;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isForceUpdate,
      child: Scaffold(
        backgroundColor: AppColors.screenBackground,
        body: SafeArea(
          child: Column(
            children: [
              _buildTopHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 20),
                    vertical: AppDimensions.height(context, 12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeroIllustration(context),
                      SizedBox(height: AppDimensions.height(context, 18)),

                      // NEW VERSION AVAILABLE Pill
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.width(context, 12),
                          vertical: AppDimensions.height(context, 5),
                        ),
                        decoration: AppUpdateStyles.versionPillDecoration(
                          context,
                        ),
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
                              'NEW VERSION AVAILABLE',
                              style: AppUpdateStyles.eyebrowBadgeText(context),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppDimensions.height(context, 12)),

                      // Main Title & Subtitle
                      Text(
                        'Something Better Is Here!',
                        textAlign: TextAlign.center,
                        style: AppUpdateStyles.heroTitle(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 6)),
                      Text(
                        'Your Chintamani Finlease app just got better.',
                        textAlign: TextAlign.center,
                        style: AppUpdateStyles.heroHighlightSubtitle(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 8)),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.width(context, 8),
                        ),
                        child: Text(
                          "We've improved your experience with exciting enhancements, smoother performance, and important updates. Upgrade now to enjoy the latest version.",
                          textAlign: TextAlign.center,
                          style: AppUpdateStyles.heroBodyText(context),
                        ),
                      ),
                      SizedBox(height: AppDimensions.height(context, 18)),

                      // Installed vs New Version Comparison Card
                      _buildVersionComparisonCard(context),
                      SizedBox(height: AppDimensions.height(context, 20)),

                      // What's New Section
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "WHAT'S NEW IN THIS UPDATE?",
                          style: AppUpdateStyles.sectionLabel(context),
                        ),
                      ),
                      SizedBox(height: AppDimensions.height(context, 12)),

                      _buildFeatureItem(
                        context,
                        icon: Icons.bolt_rounded,
                        title: 'Better Performance',
                        description:
                            'Enjoy a faster and smoother app experience.',
                      ),
                      SizedBox(height: AppDimensions.height(context, 10)),
                      _buildFeatureItem(
                        context,
                        icon: Icons.auto_awesome_outlined,
                        title: 'Improved Experience',
                        description: 'A cleaner and more convenient way to explore our services.',
                      ),
                      SizedBox(height: AppDimensions.height(context, 10)),
                      _buildFeatureItem(
                        context,
                        icon: Icons.verified_user_outlined,
                        title: 'Important Improvements',
                        description: 'Enhancements and fixes for a more reliable experience.',
                      ),
                      SizedBox(height: AppDimensions.height(context, 16)),
                    ],
                  ),
                ),
              ),
              _buildBottomActions(context),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== TOP HEADER ====================
  Widget _buildTopHeader(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 20),
        vertical: AppDimensions.height(context, 12),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.width(context, 36),
            height: AppDimensions.width(context, 36),
            decoration: AppUpdateStyles.brandCircleDecoration(),
            alignment: Alignment.center,
            child: Text(
              'CF',
              style: AppUpdateStyles.brandLogoInitials(context),
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('CHINTAMANI', style: AppUpdateStyles.brandNameText(context)),
              Text(
                'FINLEASE LTD.',
                style: AppUpdateStyles.brandSubText(context),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 11),
              vertical: AppDimensions.height(context, 5),
            ),
            decoration: AppUpdateStyles.optionalBadgeDecoration(context),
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
                  isForceUpdate ? 'Required Update' : 'Optional Update',
                  style: AppUpdateStyles.statusPillText(context),
                ),
                if (!isForceUpdate) ...[
                  SizedBox(width: AppDimensions.width(context, 3)),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: AppDimensions.width(context, 15),
                    color: AppColors.blueChinta,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== HERO ILLUSTRATION WITH FLOATING CHIPS ====================
  Widget _buildHeroIllustration(BuildContext context) {
    return SizedBox(
      width: AppDimensions.width(context, 220),
      height: AppDimensions.width(context, 154),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft Outer Circular Halo
          Container(
            width: AppDimensions.width(context, 144),
            height: AppDimensions.width(context, 144),
            decoration: AppUpdateStyles.heroOuterHaloDecoration(),
          ),

          // Center Rounded App Update Card
          Container(
            width: AppDimensions.width(context, 94),
            height: AppDimensions.width(context, 94),
            decoration: AppUpdateStyles.heroInnerCardDecoration(context),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: AppDimensions.width(context, 56),
                  height: AppDimensions.width(context, 56),
                  decoration: BoxDecoration(
                    color: AppColors.illustrationBackground,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.width(context, 16),
                    ),
                  ),
                  child: Icon(
                    Icons.system_update_rounded,
                    size: AppDimensions.width(context, 30),
                    color: AppColors.blueChinta,
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    width: AppDimensions.width(context, 20),
                    height: AppDimensions.width(context, 20),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.north_east_rounded,
                      size: AppDimensions.width(context, 12),
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Top-Right Floating Version Pill
          Positioned(
            top: AppDimensions.height(context, 10),
            right: AppDimensions.width(context, 12),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 10),
                vertical: AppDimensions.height(context, 4),
              ),
              decoration: AppUpdateStyles.floatingChipDecoration(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 5)),
                  Text(
                    latestVersion,
                    style: AppUpdateStyles.floatingChipText(context),
                  ),
                ],
              ),
            ),
          ),

          // Bottom-Left Floating Trust Pill
          Positioned(
            bottom: AppDimensions.height(context, 10),
            left: AppDimensions.width(context, 8),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 10),
                vertical: AppDimensions.height(context, 4),
              ),
              decoration: AppUpdateStyles.floatingChipDecoration(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: AppDimensions.width(context, 14),
                    color: AppColors.blueChinta,
                  ),
                  SizedBox(width: AppDimensions.width(context, 4)),
                  Text(
                    'Fast & Secure',
                    style: AppUpdateStyles.floatingChipText(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== VERSION COMPARISON CARD ====================
  Widget _buildVersionComparisonCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 18),
        vertical: AppDimensions.height(context, 16),
      ),
      decoration: AppUpdateStyles.versionCompareCardDecoration(context),
      child: Row(
        children: [
          // Installed Column
          Expanded(
            child: Column(
              children: [
                Text(
                  'INSTALLED',
                  style: AppUpdateStyles.versionColumnEyebrow(context),
                ),
                SizedBox(height: AppDimensions.height(context, 5)),
                Text(
                  installedVersion,
                  style: AppUpdateStyles.installedVersionText(context),
                ),
                SizedBox(height: AppDimensions.height(context, 4)),
                Text(
                  'Previous',
                  style: AppUpdateStyles.previousSubLabel(context),
                ),
              ],
            ),
          ),

          // Center Arrow Circle
          Container(
            width: AppDimensions.width(context, 34),
            height: AppDimensions.width(context, 34),
            decoration: AppUpdateStyles.arrowCircleDecoration(),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: AppDimensions.width(context, 17),
              color: AppColors.blueChinta,
            ),
          ),

          // New Version Column
          Expanded(
            child: Column(
              children: [
                Text(
                  'NEW VERSION',
                  style: AppUpdateStyles.versionColumnEyebrow(context),
                ),
                SizedBox(height: AppDimensions.height(context, 5)),
                Text(
                  latestVersion,
                  style: AppUpdateStyles.newVersionText(context),
                ),
                SizedBox(height: AppDimensions.height(context, 5)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 10),
                    vertical: AppDimensions.height(context, 2.5),
                  ),
                  decoration: AppUpdateStyles.latestSolidPillDecoration(
                    context,
                  ),
                  child: Text(
                    'LATEST',
                    style: AppUpdateStyles.latestPillText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== FEATURE HIGHLIGHT CARD ====================
  Widget _buildFeatureItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: AppUpdateStyles.featureCardDecoration(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: AppDimensions.width(context, 42),
            height: AppDimensions.width(context, 42),
            decoration: AppUpdateStyles.featureIconBoxDecoration(context),
            child: Icon(
              icon,
              size: AppDimensions.width(context, 21),
              color: AppColors.blueChinta,
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppUpdateStyles.featureTitle(context)),
                SizedBox(height: AppDimensions.height(context, 3)),
                Text(
                  description,
                  style: AppUpdateStyles.featureDescription(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BOTTOM CTA & MAYBE LATER ====================
  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 20),
        AppDimensions.height(context, 12),
        AppDimensions.width(context, 20),
        AppDimensions.height(context, 16),
      ),
      decoration: AppUpdateStyles.bottomActionBarDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: AppDimensions.height(context, 52),
            child: ElevatedButton(
              onPressed:
                  onUpdateNow ??
                  () {
                    // Launch Play Store / App Store URL via url_launcher
                  },
              style: AppUpdateStyles.updateButtonStyle(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.download_rounded,
                    size: AppDimensions.width(context, 20),
                    color: AppColors.white,
                  ),
                  SizedBox(width: AppDimensions.width(context, 8)),
                  Text(
                    'Update App Now',
                    style: AppUpdateStyles.updateCtaText(context),
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: AppDimensions.width(context, 20),
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
          if (!isForceUpdate) ...[
            SizedBox(height: AppDimensions.height(context, 12)),
            GestureDetector(
              onTap: onMaybeLater ?? () => Navigator.maybePop(context),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppDimensions.height(context, 4),
                  horizontal: AppDimensions.width(context, 16),
                ),
                child: Text(
                  'Maybe Later',
                  style: AppUpdateStyles.maybeLaterText(context),
                ),
              ),
            ),
          ],
          SizedBox(height: AppDimensions.height(context, 6)),
          Text(
            'Update now to continue with the best experience.',
            textAlign: TextAlign.center,
            style: AppUpdateStyles.footerHintText(context),
          ),
        ],
      ),
    );
  }
}
