import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_client.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/user_profile_repository.dart';
import '../user_profile/profile_data.dart';
import 'app_end_drawer_styles.dart';

class AppEndDrawer extends StatefulWidget {
  const AppEndDrawer({
    super.key,
    this.activeRoute = AppRoutes.home,
    this.userName,
    this.userPhone,
    this.profileCompletionText,
    this.activeLoansCount = 1,
    this.appVersion = 'v1.0.0',
    this.fetchProfile,
    this.onLogout,
  });

  final String activeRoute;
  final String? userName;
  final String? userPhone;
  final String? profileCompletionText;
  final int activeLoansCount;
  final String appVersion;
  final Future<ProfileData> Function()? fetchProfile;
  final Future<void> Function()? onLogout;

  @override
  State<AppEndDrawer> createState() => _AppEndDrawerState();
}

class _AppEndDrawerState extends State<AppEndDrawer> {
  late final Future<ProfileData> _profileFuture;

  String get activeRoute => widget.activeRoute;
  String? get userName => widget.userName;
  String? get userPhone => widget.userPhone;
  String? get profileCompletionText => widget.profileCompletionText;
  int get activeLoansCount => widget.activeLoansCount;
  String get appVersion => widget.appVersion;
  Future<void> Function()? get onLogout => widget.onLogout;

  @override
  void initState() {
    super.initState();
    _profileFuture =
        widget.fetchProfile?.call() ??
        UserProfileRepository().fetchUserProfile();
  }

  void _navigateTo(BuildContext context, String routeName) {
    Navigator.of(context).pop(); // Close the drawer first
    if (activeRoute == routeName) return;
    Navigator.of(context).pushNamed(routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.84,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _buildTopHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 16),
                vertical: AppDimensions.height(context, 16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ==================== MAIN NAVIGATION ====================
                  Padding(
                    padding: EdgeInsets.only(
                      left: AppDimensions.width(context, 6),
                      bottom: AppDimensions.height(context, 10),
                    ),
                    child: Text(
                      'MAIN NAVIGATION',
                      style: AppEndDrawerStyles.sectionLabel(context),
                    ),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.home_outlined,
                    title: 'Dashboard',
                    isActive: activeRoute == AppRoutes.home,
                    trailingBadge: activeRoute == AppRoutes.home
                        ? _buildActivePill(context, 'Active')
                        : null,
                    onTap: () => _navigateTo(context, AppRoutes.home),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.person_outline,
                    title: 'Profile',
                    isActive: activeRoute == AppRoutes.profile,
                    onTap: () => _navigateTo(context, AppRoutes.profile),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.credit_card_outlined,
                    title: 'My Loans',
                    isActive: false,
                    trailingBadge: activeLoansCount > 0
                        ? _buildSoftPill(context, '$activeLoansCount Active')
                        : null,
                    onTap: () => _navigateTo(context, AppRoutes.loanDetails),
                    // onTap: () {
                    //   Navigator.of(context).pop();
                    //   // Navigate to My Loans screen /loan-details

                    // },
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.verified_user_outlined,
                    title: 'E-Mandate',
                    isActive: activeRoute == AppRoutes.eMandate,
                    trailingBadge: _buildSoftPill(context, 'e-NACH'),
                    onTap: () => _navigateTo(context, AppRoutes.eMandate),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppDimensions.height(context, 12),
                    ),
                    child: Divider(height: 1, color: AppColors.borderColor),
                  ),

                  // ==================== INFORMATION & SUPPORT ====================
                  Padding(
                    padding: EdgeInsets.only(
                      left: AppDimensions.width(context, 6),
                      bottom: AppDimensions.height(context, 10),
                    ),
                    child: Text(
                      'INFORMATION & SUPPORT',
                      style: AppEndDrawerStyles.sectionLabel(context),
                    ),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.shield_outlined,
                    title: 'Privacy Policy',
                    isActive: activeRoute == AppRoutes.privacyPolicyDrawer,
                    onTap: () => _navigateTo(context, AppRoutes.privacyPolicy),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.description_outlined,
                    title: 'Terms Policy',
                    isActive: activeRoute == AppRoutes.termsAndConditions,
                    onTap: () =>
                        _navigateTo(context, AppRoutes.termsAndConditions),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.support_agent_outlined,
                    title: 'Contact Us',
                    isActive: activeRoute == AppRoutes.contactUs,
                    trailingBadge: _buildSoftPill(context, '24/7 RM'),
                    onTap: () => _navigateTo(context, AppRoutes.contactUs),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.chat_bubble_outline,
                    title: 'Grievance Redressal',
                    isActive: activeRoute == AppRoutes.grievance,
                    onTap: () => _navigateTo(context, AppRoutes.grievance),
                  ),

                  SizedBox(height: AppDimensions.height(context, 16)),

                  // ==================== RBI REGULATED NBFC CARD ====================
                  Container(
                    padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                    decoration: AppEndDrawerStyles.rbiCardDecoration(context),
                    child: Row(
                      children: [
                        Container(
                          width: AppDimensions.width(context, 36),
                          height: AppDimensions.width(context, 36),
                          decoration: BoxDecoration(
                            color: AppColors.badgeBackground,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.width(context, 10),
                            ),
                          ),
                          child: Icon(
                            Icons.verified_user_outlined,
                            color: AppColors.blueChinta,
                            size: AppDimensions.width(context, 19),
                          ),
                        ),
                        SizedBox(width: AppDimensions.width(context, 12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'RBI Regulated NBFC',
                                style: AppEndDrawerStyles.rbiTitleText(context),
                              ),
                              SizedBox(
                                height: AppDimensions.height(context, 2),
                              ),
                              Text(
                                'Chintamani Finlease Ltd',
                                style: AppEndDrawerStyles.rbiSubtitleText(
                                  context,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildBottomFooter(context),
        ],
      ),
    );
  }

  // ==================== BLUE HEADER ====================
  Widget _buildTopHeader(BuildContext context) {
    return FutureBuilder<ProfileData>(
      future: _profileFuture,
      builder: (context, snapshot) => _buildTopHeaderContent(
        context,
        profile: snapshot.data,
        isLoading: snapshot.connectionState == ConnectionState.waiting,
      ),
    );
  }

  Widget _buildTopHeaderContent(
    BuildContext context, {
    required ProfileData? profile,
    required bool isLoading,
  }) {
    final name = userName ?? profile?.fullName;
    final phone = userPhone ?? profile?.phoneNumber;

    return Container(
      decoration: AppEndDrawerStyles.headerGradientDecoration(),
      child: Stack(
        children: [
          // Decorative subtle concentric rings in top-right
          Positioned(
            top: -24,
            right: -24,
            child: Container(
              width: AppDimensions.width(context, 130),
              height: AppDimensions.width(context, 130),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.1),
                  width: 1.5,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -24,
            left: -24,
            child: Container(
              width: AppDimensions.width(context, 76),
              height: AppDimensions.width(context, 76),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.1),
                  width: 1.5,
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.width(context, 18),
                AppDimensions.height(context, 12),
                AppDimensions.width(context, 18),
                AppDimensions.height(context, 18),
              ),
              child: Column(
                children: [
                  // Top Bar: Close Button + Brand Name
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: AppDimensions.width(context, 34),
                          height: AppDimensions.width(context, 34),
                          decoration:
                              AppEndDrawerStyles.headerGlassCircleDecoration(),
                          child: Icon(
                            Icons.close,
                            color: AppColors.white,
                            size: AppDimensions.width(context, 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 18)),

                  // User profile
                  Row(
                    children: [
                      Container(
                        width: AppDimensions.width(context, 54),
                        height: AppDimensions.width(context, 54),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: AppColors.badgeBackground,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.white, width: 2),
                        ),
                        child: profile?.profilePicture.isNotEmpty == true
                            ? Image.network(
                                profile!.profilePicture,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(
                                      Icons.person,
                                      color: AppColors.blueChinta,
                                      size: AppDimensions.width(context, 30),
                                    ),
                              )
                            : Icon(
                                Icons.person,
                                color: AppColors.blueChinta,
                                size: AppDimensions.width(context, 30),
                              ),
                      ),
                      SizedBox(width: AppDimensions.width(context, 14)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, Welcome!',
                              style: AppEndDrawerStyles.greetingText(context),
                            ),
                            SizedBox(height: AppDimensions.height(context, 2)),
                            if (name?.isNotEmpty == true)
                              Text(
                                name!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppEndDrawerStyles.userNameText(context),
                              )
                            else if (isLoading)
                              SizedBox(
                                width: AppDimensions.width(context, 18),
                                height: AppDimensions.width(context, 18),
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.white,
                                ),
                              )
                            else
                              Text(
                                'Profile unavailable',
                                style: AppEndDrawerStyles.userNameText(context),
                              ),
                            if (phone?.isNotEmpty == true) ...[
                              SizedBox(
                                height: AppDimensions.height(context, 2),
                              ),
                              Text(
                                phone!,
                                style: AppEndDrawerStyles.userPhoneText(
                                  context,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 16)),
                  Divider(
                    height: 1,
                    color: AppColors.white.withValues(alpha: 0.16),
                  ),
                  SizedBox(height: AppDimensions.height(context, 12)),

                  // View profile pill
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (profileCompletionText != null)
                        Row(
                          children: [
                            Container(
                              width: AppDimensions.width(context, 7),
                              height: AppDimensions.width(context, 7),
                              decoration: const BoxDecoration(
                                color: AppColors.badgeBackground,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: AppDimensions.width(context, 7)),
                            Text(
                              profileCompletionText!,
                              style: AppEndDrawerStyles.profileStatusText(
                                context,
                              ),
                            ),
                          ],
                        ),
                      if (profileCompletionText == null) const Spacer(),
                      GestureDetector(
                        onTap: () => _navigateTo(context, AppRoutes.profile),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.width(context, 11),
                            vertical: AppDimensions.height(context, 6),
                          ),
                          decoration:
                              AppEndDrawerStyles.viewProfileButtonDecoration(
                                context,
                              ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View Profile',
                                style: AppEndDrawerStyles.viewProfileText(
                                  context,
                                ),
                              ),
                              SizedBox(width: AppDimensions.width(context, 3)),
                              Icon(
                                Icons.chevron_right,
                                size: AppDimensions.width(context, 15),
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== NAVIGATION ITEM ROW ====================
  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isActive,
    Widget? trailingBadge,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.height(context, 6)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 12),
            vertical: AppDimensions.height(context, 11),
          ),
          decoration: isActive
              ? AppEndDrawerStyles.activeMenuItemDecoration(context)
              : null,
          child: Row(
            children: [
              Container(
                width: AppDimensions.width(context, 36),
                height: AppDimensions.width(context, 36),
                decoration: AppEndDrawerStyles.menuIconBoxDecoration(
                  context,
                  isActive: isActive,
                ),
                child: Icon(
                  icon,
                  size: AppDimensions.width(context, 19),
                  color: isActive
                      ? AppColors.blueChinta
                      : AppColors.secondaryText,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Text(
                  title,
                  style: AppEndDrawerStyles.menuItemTitle(
                    context,
                    isActive: isActive,
                  ),
                ),
              ),
              if (trailingBadge != null) ...[
                trailingBadge,
                SizedBox(width: AppDimensions.width(context, 6)),
              ],
              if (!isActive)
                Icon(
                  Icons.chevron_right,
                  size: AppDimensions.width(context, 19),
                  color: AppColors.secondaryText,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivePill(BuildContext context, String label) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 4),
      ),
      decoration: AppEndDrawerStyles.activePillDecoration(context),
      child: Text(label, style: AppEndDrawerStyles.activePillText(context)),
    );
  }

  Widget _buildSoftPill(BuildContext context, String label) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 4),
      ),
      decoration: AppEndDrawerStyles.softPillDecoration(context),
      child: Text(label, style: AppEndDrawerStyles.softPillText(context)),
    );
  }

  Future<void> _confirmAndLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    if (onLogout != null) {
      await onLogout!();
    } else {
      ApiClient.instance.setTokens(accessToken: '', refreshToken: '');
      final preferences = await SharedPreferences.getInstance();
      await preferences.clear();
    }

    if (!context.mounted) return;
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
  }

  // ==================== LOGOUT & APP VERSION FOOTER ====================
  Widget _buildBottomFooter(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () => _confirmAndLogout(context),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 24),
                  vertical: AppDimensions.height(context, 14),
                ),
                child: Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 36),
                      height: AppDimensions.width(context, 36),
                      decoration: AppEndDrawerStyles.logoutIconBoxDecoration(
                        context,
                      ),
                      child: Icon(
                        Icons.logout_rounded,
                        size: AppDimensions.width(context, 19),
                        color: Colors.red,
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 12)),
                    Expanded(
                      child: Text(
                        'Logout',
                        style: AppEndDrawerStyles.logoutText(context),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      size: AppDimensions.width(context, 19),
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
            ),
            Divider(height: 1, color: AppColors.borderColor),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: AppDimensions.height(context, 12),
              ),
              child: Column(
                children: [
                  Text(
                    'Chintamani Finlease Ltd',
                    style: AppEndDrawerStyles.footerCompanyText(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 2)),
                  Text(
                    'App Version: $appVersion',
                    style: AppEndDrawerStyles.footerVersionText(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
