import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/helper/phone_dialer.dart';
import 'e_mandate_styles.dart';

class EMandateScreen extends StatefulWidget {
  const EMandateScreen({super.key});

  @override
  State<EMandateScreen> createState() => _EMandateScreenState();
}

class _EMandateScreenState extends State<EMandateScreen> {
  final _orderIdController = TextEditingController();

  final List<String> _recentOrders = ['CFL-77055', 'CFL-68210'];
  final List<String> _mandateStates = [
    'Ready',
    'Processing',
    'Active / Live',
    'Failed',
  ];

  String _selectedMandateState = 'Ready';
  bool _isFetching = false;

  @override
  void dispose() {
    _orderIdController.dispose();
    super.dispose();
  }

  void _fetchMandateDetails() {
    final orderId = _orderIdController.text.trim();
    if (orderId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter or select a Loan Order ID'),
          backgroundColor: AppColors.blueChinta,
        ),
      );
      return;
    }

    setState(() => _isFetching = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() {
        _isFetching = false;
        _selectedMandateState = 'Ready';
      });
    });
  }

  void _proceedToMandate() {
    final orderId = _orderIdController.text.trim();
    if (orderId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your Order ID before proceeding'),
          backgroundColor: AppColors.blueChinta,
        ),
      );
      return;
    }
    // Trigger e-NACH SDK / WebView authorization gateway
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
            _buildStepHeaderRow(context),
            SizedBox(height: AppDimensions.height(context, 14)),
            _buildHeroBannerCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildOrderIdLookupCard(context),
            SizedBox(height: AppDimensions.height(context, 14)),
            _buildMandateStateCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildWhyMandateRequiredCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildAuthorizeMandateCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildNeedHelpCard(context),
            SizedBox(height: AppDimensions.height(context, 24)),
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
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: AppColors.primaryText,
          size: AppDimensions.width(context, 21),
        ),
        onPressed: () => Navigator.maybePop(context),
      ),
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'E Nach / E Mandate',
            style: EMandateStyles.appBarTitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 2)),
          Text(
            'Register your repayment mandate',
            style: EMandateStyles.appBarSubtitle(context),
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.borderColor),
      ),
    );
  }

  // ==================== STEP 4 INDICATOR ROW ====================
  Widget _buildStepHeaderRow(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppDimensions.width(context, 22),
          height: AppDimensions.width(context, 22),
          decoration: const BoxDecoration(
            color: AppColors.blueChinta,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text('4', style: EMandateStyles.heroBadgeText(context)),
        ),
        SizedBox(width: AppDimensions.width(context, 8)),
        Text(
          'Repayment Setup',
          style: EMandateStyles.stepIndicatorLabel(context),
        ),
        const Spacer(),
        Row(
          children: List.generate(5, (index) {
            final isCompleted = index < 4;
            return Container(
              width: AppDimensions.width(context, index == 3 ? 22 : 14),
              height: AppDimensions.height(context, 4),
              margin: EdgeInsets.only(left: AppDimensions.width(context, 4)),
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppColors.blueChinta
                    : AppColors.badgeBackground,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  // ==================== HERO BANNER WITH PNG BACKGROUND ====================
  Widget _buildHeroBannerCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 18)),
      child: Container(
        decoration: EMandateStyles.heroCardDecoration(context),
        child: Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerRight,
                child: Opacity(
                  opacity: 0.18,
                  child: Image.asset(
                    AppAssets.eMandateCircle,
                    width: AppDimensions.width(context, 170),
                    height: AppDimensions.width(context, 170),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppDimensions.width(context, 18)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.width(context, 10),
                      vertical: AppDimensions.height(context, 4),
                    ),
                    decoration: EMandateStyles.heroGlassPillDecoration(context),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: AppDimensions.width(context, 12),
                          color: AppColors.white,
                        ),
                        SizedBox(width: AppDimensions.width(context, 5)),
                        Text(
                          'DIGITAL & RBI REGULATED E-MANDATE',
                          style: EMandateStyles.heroBadgeText(context),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppDimensions.height(context, 12)),
                  Text(
                    'Set Up Your E-Mandate',
                    style: EMandateStyles.heroTitle(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 6)),
                  Text(
                    'Authorize your bank account securely for automated, hassle-free loan repayments.',
                    style: EMandateStyles.heroSubtitle(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 14)),
                  Divider(
                    height: 1,
                    color: AppColors.white.withValues(alpha: 0.16),
                  ),
                  SizedBox(height: AppDimensions.height(context, 10)),
                  Row(
                    children: [
                      Icon(
                        Icons.lock_outline,
                        size: AppDimensions.width(context, 13),
                        color: AppColors.white,
                      ),
                      SizedBox(width: AppDimensions.width(context, 5)),
                      Text(
                        '256-Bit Encrypted',
                        style: EMandateStyles.heroFooterText(context),
                      ),
                      SizedBox(width: AppDimensions.width(context, 16)),
                      Icon(
                        Icons.bolt_outlined,
                        size: AppDimensions.width(context, 14),
                        color: AppColors.white,
                      ),
                      SizedBox(width: AppDimensions.width(context, 4)),
                      Text(
                        'Instant Verification',
                        style: EMandateStyles.heroFooterText(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== ENTER YOUR ORDER ID CARD ====================
  Widget _buildOrderIdLookupCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: EMandateStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Enter Your Order ID',
                style: EMandateStyles.sectionTitle(context),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 3),
                ),
                decoration: EMandateStyles.stepBadgeDecoration(context),
                child: Text(
                  'Step 1 of 2',
                  style: EMandateStyles.stepChipText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 4)),
          Text(
            'Enter your loan application Order ID to fetch and cross-verify mandate specifics.',
            style: EMandateStyles.sectionSubtitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Order ID Input Box (Starts empty with placeholder)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 12),
              vertical: AppDimensions.height(context, 8),
            ),
            decoration: EMandateStyles.orderInputBoxDecoration(context),
            child: Row(
              children: [
                Container(
                  width: AppDimensions.width(context, 36),
                  height: AppDimensions.width(context, 36),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.width(context, 10),
                    ),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Icon(
                    Icons.receipt_long_outlined,
                    size: AppDimensions.width(context, 18),
                    color: AppColors.blueChinta,
                  ),
                ),
                SizedBox(width: AppDimensions.width(context, 10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LOAN ORDER ID',
                        style: EMandateStyles.inputEyebrow(context),
                      ),
                      TextField(
                        controller: _orderIdController,
                        textCapitalization: TextCapitalization.characters,
                        style: EMandateStyles.orderIdInputText(context),
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'e.g. CFL-77055',
                          hintStyle: EMandateStyles.sectionSubtitle(context),
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: AppDimensions.height(context, 2),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ],
                  ),
                ),
                if (_orderIdController.text.isNotEmpty)
                  GestureDetector(
                    onTap: () => setState(() => _orderIdController.clear()),
                    child: Icon(
                      Icons.cancel_outlined,
                      size: AppDimensions.width(context, 19),
                      color: AppColors.secondaryText,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 6)),
          Text(
            'Chintamani Finlease unique loan mandate identifier',
            style: EMandateStyles.helperText(context),
          ),
          // SizedBox(height: AppDimensions.height(context, 14)),
          SizedBox(height: AppDimensions.height(context, 12)),

          SizedBox(
            width: double.infinity,
            height: AppDimensions.height(context, 50),
            child: ElevatedButton(
              onPressed: _proceedToMandate,
              style: EMandateStyles.primaryButtonStyle(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Proceed to E-Mandate',
                    style: EMandateStyles.ctaButtonText(context),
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
        ],
      ),
    );
  }

  // ==================== MANDATE STATE CARD ====================
  Widget _buildMandateStateCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: EMandateStyles.mandateStateCardDecoration(context),
      child: Column(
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
                    'MANDATE STATE',
                    style: EMandateStyles.inputEyebrow(context),
                  ),
                ],
              ),
              Text(
                'Updated Just Now',
                style: EMandateStyles.helperText(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: EMandateStyles.mandateInnerBoxDecoration(context),
            child: Row(
              children: [
                Container(
                  width: AppDimensions.width(context, 36),
                  height: AppDimensions.width(context, 36),
                  decoration: BoxDecoration(
                    color: AppColors.illustrationBackground,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.width(context, 10),
                    ),
                  ),
                  child: Icon(
                    Icons.account_balance_wallet_outlined,
                    size: AppDimensions.width(context, 18),
                    color: AppColors.blueChinta,
                  ),
                ),
                SizedBox(width: AppDimensions.width(context, 10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ready to Authorize',
                        style: EMandateStyles.innerCardTitle(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 2)),
                      Text(
                        'Awaiting biometric or net banking authentication',
                        style: EMandateStyles.innerCardSubtitle(context),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.check_circle_outline,
                  size: AppDimensions.width(context, 19),
                  color: AppColors.blueChinta,
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: _mandateStates.map((stateLabel) {
              final isSelected = _selectedMandateState == stateLabel;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 2.5),
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: AppDimensions.height(context, 6),
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.blueChinta
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.blueChinta
                            : AppColors.borderColor,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      stateLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EMandateStyles.statusChipText(
                        context,
                        isSelected: isSelected,
                      ),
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

  // ==================== WHY IS E-MANDATE REQUIRED CARD ====================
  Widget _buildWhyMandateRequiredCard(BuildContext context) {
    final reasons = [
      {
        'icon': Icons.event_available_outlined,
        'title': 'Never Miss an EMI Payment',
        'subtitle': 'Automatic on-time repayment shields your CIBIL score from negative delays.',
      },
      {
        'icon': Icons.money_off_csred_outlined,
        'title': 'Zero Late Penalties & Bounce Fees',
        'subtitle': 'Avoid penal cheque bounce charges or steep delinquent processing overhead.',
      },
      {
        'icon': Icons.verified_user_outlined,
        'title': '100% Paperless & NPCI Governed',
        'subtitle': 'Authenticated safely through your bank’s official NetBanking or Debit Card gateway.',
      },
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: EMandateStyles.benefitSectionCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 38),
                height: AppDimensions.width(context, 38),
                decoration: BoxDecoration(
                  color: AppColors.blueChinta,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.width(context, 11),
                  ),
                ),
                child: Icon(
                  Icons.shield_outlined,
                  color: AppColors.white,
                  size: AppDimensions.width(context, 20),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Why is E-Mandate Required?',
                      style: EMandateStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 2)),
                    Text(
                      'RBI authorized seamless direct auto-debit',
                      style: EMandateStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          ...reasons.asMap().entries.map((entry) {
            final isLast = entry.key == reasons.length - 1;
            final item = entry.value;
            return Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppDimensions.height(context, 10),
              ),
              child: Container(
                padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                decoration: EMandateStyles.benefitInnerItemDecoration(context),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: AppDimensions.width(context, 34),
                      height: AppDimensions.width(context, 34),
                      decoration: BoxDecoration(
                        color: AppColors.illustrationBackground,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.width(context, 9),
                        ),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        size: AppDimensions.width(context, 17),
                        color: AppColors.blueChinta,
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'] as String,
                            style: EMandateStyles.innerCardTitle(context),
                          ),
                          SizedBox(height: AppDimensions.height(context, 3)),
                          Text(
                            item['subtitle'] as String,
                            style: EMandateStyles.innerCardSubtitle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ==================== AUTHORIZE YOUR E-MANDATE CARD ====================
  Widget _buildAuthorizeMandateCard(BuildContext context) {
    final methods = [
      {
        'label': 'Net Banking',
        'subtitle': 'Fastest Approval',
        'icon': Icons.account_balance_outlined,
      },
      {
        'label': 'Debit Card',
        'subtitle': 'OTP via Mobile',
        'icon': Icons.credit_card_outlined,
      },
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: EMandateStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Authorize Your E-Mandate',
            style: EMandateStyles.sectionTitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 3)),
          Text(
            'Available verification methods for setting up your automated mandate.',
            style: EMandateStyles.sectionSubtitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Available verification methods
          Row(
            children: methods.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final label = item['label'] as String;

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == 0 ? AppDimensions.width(context, 10) : 0,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(AppDimensions.width(context, 14)),
                    decoration: EMandateStyles.authMethodCardDecoration(
                      context,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: AppDimensions.width(context, 34),
                          height: AppDimensions.width(context, 34),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.width(context, 9),
                            ),
                          ),
                          child: Icon(
                            item['icon'] as IconData,
                            size: AppDimensions.width(context, 18),
                            color: AppColors.primaryText,
                          ),
                        ),
                        SizedBox(height: AppDimensions.height(context, 12)),
                        Text(label, style: EMandateStyles.methodTitle(context)),
                        SizedBox(height: AppDimensions.height(context, 2)),
                        Text(
                          item['subtitle'] as String,
                          style: EMandateStyles.helperText(context),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // NPCI | DigiLocker | 256-Bit SSL Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTrustItem(context, Icons.verified_outlined, 'NPCI eNACH'),
              _buildTrustItem(
                context,
                Icons.folder_shared_outlined,
                'DigiLocker',
              ),
              _buildTrustItem(context, Icons.lock_outline, '256-Bit SSL'),
            ],
          ),

          SizedBox(height: AppDimensions.height(context, 8)),
          Center(
            child: Text(
              'You will be redirected safely to your bank’s authentication gateway',
              textAlign: TextAlign.center,
              style: EMandateStyles.helperText(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrustItem(BuildContext context, IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: AppDimensions.width(context, 13),
          color: AppColors.blueChinta,
        ),
        SizedBox(width: AppDimensions.width(context, 4)),
        Text(label, style: EMandateStyles.trustBadgeText(context)),
      ],
    );
  }

  // ==================== NEED HELP FOOTER CARD ====================
  Widget _buildNeedHelpCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: EMandateStyles.helpCardDecoration(context),
      child: Column(
        children: [
          Container(
            width: AppDimensions.width(context, 44),
            height: AppDimensions.width(context, 44),
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.headset_mic_outlined,
              size: AppDimensions.width(context, 22),
              color: AppColors.blueChinta,
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Text(
            'Need Help With Your E-\nMandate?',
            textAlign: TextAlign.center,
            style: EMandateStyles.helpHeading(context),
          ),
          SizedBox(height: AppDimensions.height(context, 6)),
          Text(
            'Our loan authorization desks are available\nMonday to Saturday (9:00 AM - 7:00 PM).',
            textAlign: TextAlign.center,
            style: EMandateStyles.sectionSubtitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Contact Support Row
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: AppDimensions.height(context, 11),
            ),
            decoration: EMandateStyles.helpActionPillDecoration(context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.chat_bubble_outline,
                  size: AppDimensions.width(context, 16),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 8)),
                Text(
                  'Contact Support',
                  style: EMandateStyles.helpActionText(context),
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 8)),

          // Toll-Free Number Row
          InkWell(
            onTap: () async {
              await dialPhoneNumber(context, supportPhoneNumber);
            },
            borderRadius: BorderRadius.circular(
              AppDimensions.width(context, 12),
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                vertical: AppDimensions.height(context, 11),
              ),
              decoration: EMandateStyles.helpActionPillDecoration(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.phone_in_talk_outlined,
                    size: AppDimensions.width(context, 16),
                    color: AppColors.blueChinta,
                  ),
                  SizedBox(width: AppDimensions.width(context, 8)),
                  Text(
                    supportPhoneNumber,
                    style: EMandateStyles.helpActionText(context),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          Text(
            'RBI Registered NBFC • Chintamani Finlease Ltd\nCIN: U65921DL1996PLC081905 • NPCI Partnered Bank Network',
            textAlign: TextAlign.center,
            style: EMandateStyles.legalFooterText(context),
          ),
        ],
      ),
    );
  }
}
