import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/user_profile_repository.dart';
import 'profile_data.dart';
import 'profile_styles.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.fetchProfile});

  final Future<ProfileData> Function()? fetchProfile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<ProfileData> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = _fetchProfile();
  }

  Future<ProfileData> _fetchProfile() {
    return widget.fetchProfile?.call() ??
        UserProfileRepository().fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: _buildAppBar(context),
      body: FutureBuilder<ProfileData>(
        future: _profileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.blueChinta),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Unable to load profile'),
                  if (snapshot.error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _profileFuture = _fetchProfile();
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final profile = snapshot.requireData;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 16),
              vertical: AppDimensions.height(context, 14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildUserIdentityHeaderCard(context, profile),
                SizedBox(height: AppDimensions.height(context, 16)),
                _buildKycVerificationCard(context, profile),
                SizedBox(height: AppDimensions.height(context, 16)),
                _buildPersonalDetailsCard(context, profile),
                SizedBox(height: AppDimensions.height(context, 16)),
                _buildContactAndAddressCard(context, profile),
                SizedBox(height: AppDimensions.height(context, 16)),
                _buildSecurityAndPreferencesCard(context),
              ],
            ),
          );
        },
      ),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Container(
            width: AppDimensions.width(context, 36),
            height: AppDimensions.width(context, 36),
            decoration: ProfileStyles.appBarLogoBoxDecoration(context),
            child: Icon(
              Icons.account_balance_outlined,
              color: AppColors.white,
              size: AppDimensions.width(context, 19),
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Profile', style: ProfileStyles.appBarTitle(context)),
              Text(
                'CHINTAMANI FINLEASE',
                style: ProfileStyles.appBarSubtitle(context),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.notifications_none_outlined,
            color: AppColors.primaryText,
            size: AppDimensions.width(context, 22),
          ),
          onPressed: () {},
        ),
        SizedBox(width: AppDimensions.width(context, 8)),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.borderColor),
      ),
    );
  }

  // ==================== TOP PROFILE HERO CARD ====================
  Widget _buildUserIdentityHeaderCard(
    BuildContext context,
    ProfileData profile,
  ) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        children: [
          Container(
            width: AppDimensions.width(context, 74),
            height: AppDimensions.width(context, 74),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.badgeBackground,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.illustrationBackground,
                width: 3,
              ),
            ),
            child: profile.profilePicture.isEmpty
                ? Icon(
                    Icons.person,
                    size: AppDimensions.width(context, 40),
                    color: AppColors.blueChinta,
                  )
                : Image.network(
                    profile.profilePicture,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.person,
                      size: AppDimensions.width(context, 40),
                      color: AppColors.blueChinta,
                    ),
                  ),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            profile.fullName.isEmpty ? 'Profile' : profile.fullName,
            style: ProfileStyles.profileName(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),

          // Phone & Email Pills
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 14),
              vertical: AppDimensions.height(context, 6),
            ),
            decoration: ProfileStyles.neutralChipDecoration(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.phone_outlined,
                  size: AppDimensions.width(context, 14),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 6)),
                Text(
                  profile.phoneNumber.isEmpty
                      ? 'Not provided'
                      : profile.phoneNumber,
                  style: ProfileStyles.contactChipText(context),
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 14),
              vertical: AppDimensions.height(context, 6),
            ),
            decoration: ProfileStyles.neutralChipDecoration(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.mail_outline,
                  size: AppDimensions.width(context, 14),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 6)),
                Text(
                  profile.officialEmail.isEmpty
                      ? 'Not provided'
                      : profile.officialEmail,
                  style: ProfileStyles.contactChipText(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== IDENTITY DOCUMENTS CARD ====================
  Widget _buildKycVerificationCard(BuildContext context, ProfileData profile) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            icon: Icons.badge_outlined,
            title: 'Identity Documents',
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          _buildDocumentTile(
            context,
            icon: Icons.credit_card_outlined,
            label: 'PAN CARD',
            maskedNumber: profile.maskedPanNumber,
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          _buildDocumentTile(
            context,
            icon: Icons.badge_outlined,
            label: 'AADHAAR CARD',
            maskedNumber: profile.maskedAadhaarNumber,
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String maskedNumber,
  }) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 12)),
      decoration: ProfileStyles.innerTileDecoration(context),
      child: Row(
        children: [
          Container(
            width: AppDimensions.width(context, 36),
            height: AppDimensions.width(context, 36),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                AppDimensions.width(context, 9),
              ),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Icon(
              icon,
              size: AppDimensions.width(context, 18),
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: ProfileStyles.fieldEyebrow(context)),
                SizedBox(height: AppDimensions.height(context, 2)),
                Text(maskedNumber, style: ProfileStyles.maskedDocText(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== PERSONAL DETAILS CARD ====================
  Widget _buildPersonalDetailsCard(BuildContext context, ProfileData profile) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            icon: Icons.person_outline,
            title: 'Personal Details',
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          _buildTwoColumnFieldRow(
            context,
            leftLabel: 'FULL LEGAL NAME',
            leftValue: profile.fullName.isEmpty
                ? 'Not provided'
                : profile.fullName,
            rightLabel: 'DATE OF BIRTH',
            rightValue: profile.dateOfBirth.isEmpty
                ? 'Not provided'
                : profile.dateOfBirth,
          ),
        ],
      ),
    );
  }

  // ==================== CONTACT & ADDRESS CARD ====================
  Widget _buildContactAndAddressCard(
    BuildContext context,
    ProfileData profile,
  ) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            icon: Icons.contact_mail_outlined,
            title: 'Contact & Address',
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          _buildContactInfoBox(
            context,
            icon: Icons.smartphone_outlined,
            label: 'PRIMARY MOBILE',
            value: profile.phoneNumber,
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          _buildContactInfoBox(
            context,
            icon: Icons.mail_outline,
            label: 'OFFICIAL EMAIL',
            value: profile.officialEmail,
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Current Residential Address
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: ProfileStyles.innerTileDecoration(context),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURRENT RESIDENTIAL ADDRESS',
                        style: ProfileStyles.fieldEyebrow(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 4)),
                      Text(
                        profile.localAddress.isEmpty
                            ? 'Not provided'
                            : profile.localAddress,
                        style: ProfileStyles.fieldValue(context),
                      ),
                      if (profile.cityStatePin.isNotEmpty) ...[
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          profile.cityStatePin,
                          style: ProfileStyles.fieldSubValue(context),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfoBox(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 12)),
      decoration: ProfileStyles.innerTileDecoration(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: AppDimensions.width(context, 18),
            color: AppColors.blueChinta,
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: ProfileStyles.fieldEyebrow(context)),
                SizedBox(height: AppDimensions.height(context, 3)),
                Text(
                  value.isEmpty ? 'Not provided' : value,
                  style: ProfileStyles.fieldValue(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== SECURITY & PREFERENCES CARD ====================
  Widget _buildSecurityAndPreferencesCard(BuildContext context) {
    final items = [
      {
        'icon': Icons.shield_outlined,
        'title': 'Privacy Policy & KYC Terms',
        'subtitle': 'Data sharing policies and safety standards',
        'route': AppRoutes.privacyPolicy,
      },
      {
        'icon': Icons.description_outlined,
        'title': 'Terms & Conditions',
        'subtitle': 'End-user agreement and regulatory rights',
        'route': AppRoutes.termsAndConditions,
      },
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 34),
                height: AppDimensions.width(context, 34),
                decoration: ProfileStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.security_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Text(
                'Security & Preferences',
                style: ProfileStyles.sectionTitle(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          ...items.asMap().entries.map((entry) {
            final isLast = entry.key == items.length - 1;
            final item = entry.value;

            return Column(
              children: [
                InkWell(
                  onTap: () {
                    final route = item['route'] as String?;
                    if (route != null) {
                      Navigator.of(context).pushNamed(route);
                    }
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppDimensions.height(context, 10),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: AppDimensions.width(context, 36),
                          height: AppDimensions.width(context, 36),
                          decoration: ProfileStyles.sectionIconDecoration(
                            context,
                          ),
                          child: Icon(
                            item['icon'] as IconData,
                            size: AppDimensions.width(context, 18),
                            color: AppColors.blueChinta,
                          ),
                        ),
                        SizedBox(width: AppDimensions.width(context, 12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'] as String,
                                style: ProfileStyles.preferenceTitle(context),
                              ),
                              SizedBox(
                                height: AppDimensions.height(context, 2),
                              ),
                              Text(
                                item['subtitle'] as String,
                                style: ProfileStyles.preferenceSubtitle(
                                  context,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          size: AppDimensions.width(context, 20),
                          color: AppColors.secondaryText,
                        ),
                      ],
                    ),
                  ),
                ),
                if (!isLast) Divider(height: 1, color: AppColors.borderColor),
              ],
            );
          }),
        ],
      ),
    );
  }

  // Widget _buildFooterInfo(BuildContext context) {
  //   return Column(
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(
  //             Icons.account_balance_outlined,
  //             size: AppDimensions.width(context, 13),
  //             color: AppColors.secondaryText,
  //           ),
  //           SizedBox(width: AppDimensions.width(context, 5)),
  //           Text(
  //             'CHINTAMANI FINLEASE LTD',
  //             style: ProfileStyles.footerCompanyText(context),
  //           ),
  //         ],
  //       ),
  //       SizedBox(height: AppDimensions.height(context, 4)),
  //       Text(
  //         'RBI Regulated Non-Banking Financial Company (NBFC) • App\nVersion 2.4.1',
  //         textAlign: TextAlign.center,
  //         style: ProfileStyles.footerSubText(context),
  //       ),
  //     ],
  //   );
  // }

  // ==================== SHARED HELPERS ====================
  Widget _buildSectionHeader(
    BuildContext context, {
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          width: AppDimensions.width(context, 34),
          height: AppDimensions.width(context, 34),
          decoration: ProfileStyles.sectionIconDecoration(context),
          child: Icon(
            icon,
            size: AppDimensions.width(context, 18),
            color: AppColors.blueChinta,
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 10)),
        Expanded(
          child: Text(title, style: ProfileStyles.sectionTitle(context)),
        ),
      ],
    );
  }

  Widget _buildTwoColumnFieldRow(
    BuildContext context, {
    required String leftLabel,
    required String leftValue,
    required String rightLabel,
    required String rightValue,
  }) {
    Widget buildField(String label, String value) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: ProfileStyles.fieldEyebrow(context)),
          const SizedBox(height: 4),
          Text(value, style: ProfileStyles.fieldValue(context), softWrap: true),
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 320) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildField(leftLabel, leftValue),
              const SizedBox(height: 14),
              buildField(rightLabel, rightValue),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: buildField(leftLabel, leftValue)),
            const SizedBox(width: 12),
            Expanded(child: buildField(rightLabel, rightValue)),
          ],
        );
      },
    );
  }
}
