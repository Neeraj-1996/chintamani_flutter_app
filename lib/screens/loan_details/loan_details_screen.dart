import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../home/home_dashboard_data.dart';
import 'loan_details_styles.dart';

class LoanDetailsScreen extends StatelessWidget {
  const LoanDetailsScreen({super.key, this.data});

  final HomeDashboardData? data;

  String get _loanType => data?.loanType ?? '—';
  String get _loanId => data?.referenceId ?? '—';
  String get _disbursedAmount => data?.loanAmount ?? '—';
  String get _applicationDate => data?.applicationDate ?? '—';
  String get _tenure => data != null && data!.tenureMonths > 0
      ? '${data!.tenureMonths} Months'
      : '—';
  String get _interestRate => data?.aprRate ?? '—';
  String get _processingFee => '—';
  String get _netDisbursed => '—';
  String get _totalRepayment => '—';
  String get _firstEmiDate => '—';
  String get _upcomingEmiAmount => data?.monthlyEmi ?? '—';
  String get _bankName => '—';
  String get _maskedAccount => '—';
  String get _repaymentFrequency => '—';

  void _copyLoanId(BuildContext context) {
    Clipboard.setData(ClipboardData(text: _loanId));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Loan ID $_loanId copied to clipboard'),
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
          vertical: AppDimensions.height(context, 16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDisbursedStatusHeader(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildDisbursedHeroCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildLoanBreakdownCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildRepaymentScheduleCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildLoanDocumentsCard(context),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionArea(context),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: AppColors.primaryText,
          size: AppDimensions.width(context, 22),
        ),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: Text(
        'Loan Details',
        style: LoanDetailsStyles.appBarTitle(context),
      ),
      // actions: [
      //   Stack(
      //     clipBehavior: Clip.none,
      //     children: [
      //       IconButton(
      //         icon: Icon(
      //           Icons.notifications_none_outlined,
      //           color: AppColors.primaryText,
      //           size: AppDimensions.width(context, 22),
      //         ),
      //         onPressed: () {},
      //       ),
      //       Positioned(
      //         right: 12,
      //         top: 12,
      //         child: Container(
      //           width: 7,
      //           height: 7,
      //           decoration: const BoxDecoration(
      //             color: AppColors.blueChinta,
      //             shape: BoxShape.circle,
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      //   CircleAvatar(
      //     radius: AppDimensions.width(context, 16),
      //     backgroundColor: AppColors.blueChinta,
      //     child: Icon(
      //       Icons.person_outline,
      //       color: AppColors.white,
      //       size: AppDimensions.width(context, 18),
      //     ),
      //   ),
      //   SizedBox(width: AppDimensions.width(context, 16)),
      // ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.borderColor),
      ),
    );
  }

  // ==================== TOP DISBURSED STATUS HEADER ====================
  Widget _buildDisbursedStatusHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 12),
            vertical: AppDimensions.height(context, 5),
          ),
        ),

        SizedBox(height: AppDimensions.height(context, 12)),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 12),
            vertical: AppDimensions.height(context, 5),
          ),
          decoration: LoanDetailsStyles.regdPillDecoration(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 12),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 5)),
              Text(
                'CHINTAMANI FINLEASE LTD • RBI REG. NBFC',
                style: LoanDetailsStyles.regdText(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== DISBURSED HERO CARD WITH PNG BACKGROUND ====================
  Widget _buildDisbursedHeroCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 18)),
      child: Container(
        decoration: LoanDetailsStyles.disbursedHeroCardDecoration(context),
        child: Stack(
          children: [
            // Background PNG watermark / artwork inside the disbursed card
            Positioned.fill(
              child: Opacity(
                opacity: 0.32,
                child: Image.asset(
                  AppAssets.loanDetailHalfCircle,
                  fit: BoxFit.contain,
                  alignment: Alignment.centerRight,
                ),
              ),
            ),

            // Card Foreground Content
            Padding(
              padding: EdgeInsets.all(AppDimensions.width(context, 18)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.width(context, 10),
                          vertical: AppDimensions.height(context, 4),
                        ),
                        decoration: LoanDetailsStyles.heroGlassPillDecoration(
                          context,
                        ),
                        child: Text(
                          _loanType,
                          style: LoanDetailsStyles.cardPillText(context),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _copyLoanId(context),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.width(context, 10),
                            vertical: AppDimensions.height(context, 4),
                          ),
                          decoration: LoanDetailsStyles.heroGlassPillDecoration(
                            context,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _loanId,
                                style: LoanDetailsStyles.cardPillText(context),
                              ),
                              SizedBox(width: AppDimensions.width(context, 5)),
                              Icon(
                                Icons.copy_rounded,
                                size: AppDimensions.width(context, 12),
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 18)),
                  Text(
                    'DISBURSED LOAN AMOUNT',
                    style: LoanDetailsStyles.cardEyebrow(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 4)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        _disbursedAmount,
                        style: LoanDetailsStyles.cardAmount(context),
                      ),
                      SizedBox(width: AppDimensions.width(context, 10)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check,
                            size: AppDimensions.width(context, 14),
                            color: AppColors.badgeBackground,
                          ),
                          SizedBox(width: AppDimensions.width(context, 3)),
                          Text(
                            'Disbursed',
                            style: LoanDetailsStyles.cardDisbursedTag(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 16)),
                  Divider(
                    height: 1,
                    color: AppColors.white.withValues(alpha: 0.16),
                  ),
                  SizedBox(height: AppDimensions.height(context, 14)),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'APPLICATION DATE',
                              style: LoanDetailsStyles.cardMetaLabel(context),
                            ),
                            SizedBox(height: AppDimensions.height(context, 3)),
                            Text(
                              _applicationDate,
                              style: LoanDetailsStyles.cardMetaValue(context),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TENURE',
                              style: LoanDetailsStyles.cardMetaLabel(context),
                            ),
                            SizedBox(height: AppDimensions.height(context, 3)),
                            Text(
                              _tenure,
                              style: LoanDetailsStyles.cardMetaValue(context),
                            ),
                          ],
                        ),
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

  // ==================== LOAN BREAKDOWN CARD ====================
  Widget _buildLoanBreakdownCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: LoanDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 34),
                height: AppDimensions.width(context, 34),
                decoration: LoanDetailsStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.analytics_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  'Loan Breakdown',
                  style: LoanDetailsStyles.sectionTitle(context),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: LoanDetailsStyles.regdPillDecoration(context),
                child: Text(
                  'VERIFIED',
                  style: LoanDetailsStyles.regdText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Row 1: Loan Amount & Interest Rate
          Row(
            children: [
              Expanded(
                child: _buildMetricTile(
                  context,
                  label: 'LOAN AMOUNT',
                  value: _disbursedAmount,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMetricTile(
                  context,
                  label: 'INTEREST RATE',
                  value: _interestRate,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Row 2: Processing Fee & Net Disbursed
          Row(
            children: [
              Expanded(
                child: _buildMetricTile(
                  context,
                  label: 'PROCESSING FEE',
                  value: _processingFee,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMetricTile(
                  context,
                  label: 'NET DISBURSED',
                  value: _netDisbursed,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Row 3: Total Repayment & First EMI Date
          Row(
            children: [
              Expanded(
                child: _buildMetricTile(
                  context,
                  label: 'TOTAL REPAYMENT',
                  value: _totalRepayment,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMetricTile(
                  context,
                  label: 'FIRST EMI DATE',
                  value: _firstEmiDate,
                  isAccent: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricTile(
    BuildContext context, {
    required String label,
    required String value,
    bool isAccent = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 12),
        vertical: AppDimensions.height(context, 11),
      ),
      decoration: LoanDetailsStyles.metricTileDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: LoanDetailsStyles.metricLabel(context)),
          SizedBox(height: AppDimensions.height(context, 4)),
          Text(
            value,
            style: LoanDetailsStyles.metricValue(context, isAccent: isAccent),
          ),
        ],
      ),
    );
  }

  // ==================== REPAYMENT SCHEDULE CARD ====================
  Widget _buildRepaymentScheduleCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: LoanDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 34),
                height: AppDimensions.width(context, 34),
                decoration: LoanDetailsStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.calendar_month_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Text(
                'Repayment Schedule',
                style: LoanDetailsStyles.sectionTitle(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Upcoming EMI Box
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 14)),
            decoration: LoanDetailsStyles.subContainerDecoration(context),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'UPCOMING EMI',
                      style: LoanDetailsStyles.metricLabel(context),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.width(context, 9),
                        vertical: AppDimensions.height(context, 3),
                      ),
                      decoration: LoanDetailsStyles.statusPillDecoration(
                        context,
                      ),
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
                            'Auto-Debit Active',
                            style: LoanDetailsStyles.statusBadgeText(context),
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Due Date',
                          style: LoanDetailsStyles.subText(context),
                        ),
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          _firstEmiDate,
                          style: LoanDetailsStyles.emiDateValue(context),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'EMI Amount',
                          style: LoanDetailsStyles.subText(context),
                        ),
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          _upcomingEmiAmount,
                          style: LoanDetailsStyles.emiAmountValue(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Bank e-NACH Box
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: LoanDetailsStyles.subContainerDecoration(context),
            child: Row(
              children: [
                Container(
                  width: AppDimensions.width(context, 38),
                  height: AppDimensions.width(context, 38),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.width(context, 10),
                    ),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Icon(
                    Icons.account_balance_outlined,
                    color: AppColors.blueChinta,
                    size: AppDimensions.width(context, 19),
                  ),
                ),
                SizedBox(width: AppDimensions.width(context, 10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _bankName,
                        style: LoanDetailsStyles.bankNameText(context),
                      ),
                      SizedBox(height: AppDimensions.height(context, 2)),
                      Text(
                        _maskedAccount,
                        style: LoanDetailsStyles.subText(context),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 8),
                    vertical: AppDimensions.height(context, 4),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Text(
                    'E-NACH',
                    style: LoanDetailsStyles.regdText(context),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Repayment Frequency',
                style: LoanDetailsStyles.subText(context),
              ),
              Text(
                _repaymentFrequency,
                style: LoanDetailsStyles.frequencyValueText(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== LOAN DOCUMENTS CARD ====================
  Widget _buildLoanDocumentsCard(BuildContext context) {
    final documents = [
      {'title': 'Sanction Letter', 'meta': 'PDF • 1.2 MB'},
      {'title': 'Loan Agreement', 'meta': 'PDF • 2.8 MB'},
      {'title': 'Repayment Schedule', 'meta': 'PDF • 840 KB'},
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: LoanDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 34),
                height: AppDimensions.width(context, 34),
                decoration: LoanDetailsStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.folder_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  'Loan Documents',
                  style: LoanDetailsStyles.sectionTitle(context),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: LoanDetailsStyles.statusPillDecoration(context),
                child: Text(
                  '${documents.length} Files Available',
                  style: LoanDetailsStyles.statusBadgeText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          ...documents.asMap().entries.map((entry) {
            final isLast = entry.key == documents.length - 1;
            final doc = entry.value;

            return Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppDimensions.height(context, 10),
              ),
              child: Container(
                padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                decoration: LoanDetailsStyles.pdfTileDecoration(context),
                child: Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 38),
                      height: AppDimensions.width(context, 38),
                      decoration: BoxDecoration(
                        color: AppColors.badgeBackground,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.width(context, 10),
                        ),
                      ),
                      child: Icon(
                        Icons.picture_as_pdf_outlined,
                        color: AppColors.blueChinta,
                        size: AppDimensions.width(context, 20),
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 12)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doc['title']!,
                            style: LoanDetailsStyles.docTitleText(context),
                          ),
                          SizedBox(height: AppDimensions.height(context, 2)),
                          Text(
                            doc['meta']!,
                            style: LoanDetailsStyles.docMetaText(context),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.visibility_outlined,
                        size: AppDimensions.width(context, 19),
                        color: AppColors.secondaryText,
                      ),
                      onPressed: () {},
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(AppDimensions.width(context, 6)),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.download_outlined,
                        size: AppDimensions.width(context, 19),
                        color: AppColors.blueChinta,
                      ),
                      onPressed: () {},
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(AppDimensions.width(context, 6)),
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

  // ==================== BOTTOM CTA & SUPPORT ====================
  Widget _buildBottomActionArea(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 12),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: LoanDetailsStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to detailed Repayment Schedule view
                },
                style: LoanDetailsStyles.primaryButtonStyle(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View Repayment Schedule',
                      style: LoanDetailsStyles.ctaButtonText(context),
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
            SizedBox(height: AppDimensions.height(context, 10)),
            GestureDetector(
              onTap: () {
                // Open Support screen or dialer
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.headset_mic_outlined,
                    size: AppDimensions.width(context, 14),
                    color: AppColors.blueChinta,
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Text(
                    'Need help with this loan? ',
                    style: LoanDetailsStyles.supportText(context),
                  ),
                  Text(
                    'Contact Support',
                    style: LoanDetailsStyles.supportLinkText(context),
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
