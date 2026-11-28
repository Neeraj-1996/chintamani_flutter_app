import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import 'profile_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Dummy user profile data
  static const String _fullName = 'Rahul Sharma';
  static const String _customerId = 'CFL-CUST-883920';
  static const String _primaryMobile = '+91 98765 43210';
  static const String _alternateMobile = '+91 98111 22334';
  static const String _email = 'rahul.sharma@gmail.com';
  static const String _panMasked = 'ABCDE••••F';
  static const String _aadhaarMasked = '•••• •••• 8912';
  static const String _kycVerifiedDate = '16 Oct 2024';
  static const String _dobWithAge = '14 Aug 1991 (33 Yrs)';
  static const String _gender = 'Male';
  static const String _fatherName = 'Suresh Sharma';
  static const String _motherName = 'Sunita Sharma';
  static const String _maritalStatus = 'Married';
  static const String _addressLine =
      'Flat 402, Tower B, Green Meadows, Sector 62';
  static const String _cityPin = 'Noida, Uttar Pradesh • PIN 201301';
  static const String _registrationDate = '12 Jan 2023';
  static const String _assignedBranch = 'Connaught Place, ND';

  void _copyCustomerId(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: _customerId));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Customer ID $_customerId copied'),
        backgroundColor: AppColors.blueChinta,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.width(context, 16),
          vertical: AppDimensions.height(context, 14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildUserIdentityHeaderCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildKycVerificationCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildPersonalDetailsCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildContactAndAddressCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildAccountDetailsCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildSecurityAndPreferencesCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            // _buildFooterInfo(context),
            // SizedBox(height: AppDimensions.height(context, 24)),
          ],
        ),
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
  Widget _buildUserIdentityHeaderCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: AppDimensions.width(context, 74),
                height: AppDimensions.width(context, 74),
                decoration: BoxDecoration(
                  color: AppColors.badgeBackground,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.illustrationBackground,
                    width: 3,
                  ),
                ),
                child: Icon(
                  Icons.person,
                  size: AppDimensions.width(context, 40),
                  color: AppColors.blueChinta,
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: AppDimensions.width(context, 22),
                  height: AppDimensions.width(context, 22),
                  decoration: BoxDecoration(
                    color: AppColors.blueChinta,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                  child: Icon(
                    Icons.check,
                    size: AppDimensions.width(context, 12),
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(_fullName, style: ProfileStyles.profileName(context)),
          SizedBox(height: AppDimensions.height(context, 4)),

          // Customer ID + Copy Icon
          GestureDetector(
            onTap: () => _copyCustomerId(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Customer ID: ',
                  style: ProfileStyles.customerIdLabel(context),
                ),
                Text(
                  _customerId,
                  style: ProfileStyles.customerIdValue(context),
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Icon(
                  Icons.copy_rounded,
                  size: AppDimensions.width(context, 13),
                  color: AppColors.secondaryText,
                ),
              ],
            ),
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
                  _primaryMobile,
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
                Text(_email, style: ProfileStyles.contactChipText(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== KYC & VERIFICATION CARD ====================
  Widget _buildKycVerificationCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: ProfileStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 36),
                height: AppDimensions.width(context, 36),
                decoration: ProfileStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.verified_user_outlined,
                  size: AppDimensions.width(context, 19),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'KYC & Verification',
                      style: ProfileStyles.sectionTitle(context),
                    ),
                    Text(
                      'RBI Regulated NBFC Direct Match',
                      style: ProfileStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: ProfileStyles.softPillDecoration(context),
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
                      'FULLY\nVERIFIED',
                      style: ProfileStyles.statusChipText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // PAN Card Tile
          _buildVerifiedDocTile(
            context,
            icon: Icons.credit_card_outlined,
            label: 'PAN CARD',
            maskedNumber: _panMasked,
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Aadhaar Card Tile
          _buildVerifiedDocTile(
            context,
            icon: Icons.badge_outlined,
            label: 'AADHAAR CARD',
            maskedNumber: _aadhaarMasked,
          ),
          SizedBox(height: AppDimensions.height(context, 12)),

          // e-KYC UIDAI Banner
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: ProfileStyles.uidaiBannerDecoration(context),
            child: Row(
              children: [
                Icon(
                  Icons.account_balance_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'e-KYC (UIDAI) • Verified on $_kycVerifiedDate',
                        style: ProfileStyles.uidaiTitleText(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 2)),
                      Text(
                        'DigiLocker Certified',
                        style: ProfileStyles.sectionSubtitle(context),
                      ),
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

  Widget _buildVerifiedDocTile(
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
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 9),
              vertical: AppDimensions.height(context, 4),
            ),
            decoration: ProfileStyles.verifiedBadgeDecoration(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: AppDimensions.width(context, 13),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 4)),
                Text('Verified', style: ProfileStyles.statusChipText(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== PERSONAL DETAILS CARD ====================
  Widget _buildPersonalDetailsCard(BuildContext context) {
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
            leftValue: _fullName,
            rightLabel: 'DATE OF BIRTH',
            rightValue: _dobWithAge,
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          _buildTwoColumnFieldRow(
            context,
            leftLabel: 'GENDER',
            leftValue: _gender,
            rightLabel: 'FATHER\'S NAME',
            rightValue: _fatherName,
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          _buildTwoColumnFieldRow(
            context,
            leftLabel: 'MOTHER\'S NAME',
            leftValue: _motherName,
            rightLabel: 'MARITAL STATUS',
            rightValue: _maritalStatus,
          ),
        ],
      ),
    );
  }

  // ==================== CONTACT & ADDRESS CARD ====================
  Widget _buildContactAndAddressCard(BuildContext context) {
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

          // Primary Mobile
          _buildContactInfoBox(
            context,
            icon: Icons.smartphone_outlined,
            label: 'PRIMARY MOBILE',
            value: _primaryMobile,
            badgeText: 'Primary Verified',
            showCheckIcon: true,
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Alternate Contact
          _buildContactInfoBox(
            context,
            icon: Icons.phone_outlined,
            label: 'ALTERNATE CONTACT',
            value: _alternateMobile,
            badgeText: 'Secondary',
            showCheckIcon: false,
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Official Email
          _buildContactInfoBox(
            context,
            icon: Icons.mail_outline,
            label: 'OFFICIAL EMAIL',
            value: _email,
            badgeText: 'Verified',
            showCheckIcon: true,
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
                        _addressLine,
                        style: ProfileStyles.fieldValue(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 3)),
                      Text(
                        _cityPin,
                        style: ProfileStyles.fieldSubValue(context),
                      ),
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
    required String badgeText,
    required bool showCheckIcon,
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
                Text(value, style: ProfileStyles.fieldValue(context)),
                SizedBox(height: AppDimensions.height(context, 6)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 9),
                    vertical: AppDimensions.height(context, 3),
                  ),
                  decoration: ProfileStyles.verifiedBadgeDecoration(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showCheckIcon) ...[
                        Icon(
                          Icons.check_circle_outline,
                          size: AppDimensions.width(context, 12),
                          color: AppColors.blueChinta,
                        ),
                        SizedBox(width: AppDimensions.width(context, 4)),
                      ],
                      Text(
                        badgeText,
                        style: ProfileStyles.statusChipText(context),
                      ),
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

  // ==================== ACCOUNT DETAILS CARD ====================
  Widget _buildAccountDetailsCard(BuildContext context) {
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
                  Icons.account_box_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Text(
                'Account Details',
                style: ProfileStyles.sectionTitle(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                  decoration: ProfileStyles.innerTileDecoration(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ACCOUNT IDENTIFIER',
                        style: ProfileStyles.fieldEyebrow(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 4)),
                      Text(
                        _customerId,
                        style: ProfileStyles.fieldValue(
                          context,
                          isAccent: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                  decoration: ProfileStyles.innerTileDecoration(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CUSTOMER STATUS',
                        style: ProfileStyles.fieldEyebrow(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 6)),
                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: AppColors.blueChinta,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: AppDimensions.width(context, 6)),
                          Text(
                            'Active',
                            style: ProfileStyles.fieldValue(
                              context,
                              isAccent: true,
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
          SizedBox(height: AppDimensions.height(context, 10)),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                  decoration: ProfileStyles.innerTileDecoration(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'REGISTRATION DATE',
                        style: ProfileStyles.fieldEyebrow(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 4)),
                      Text(
                        _registrationDate,
                        style: ProfileStyles.fieldValue(context),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                  decoration: ProfileStyles.innerTileDecoration(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ASSIGNED BRANCH',
                        style: ProfileStyles.fieldEyebrow(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 4)),
                      Text(
                        _assignedBranch,
                        style: ProfileStyles.fieldValue(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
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
