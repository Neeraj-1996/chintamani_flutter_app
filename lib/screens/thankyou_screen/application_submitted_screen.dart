import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import 'application_submitted_styles.dart';
import '../../core/constants/app_assets.dart';

class ApplicationSubmittedScreen extends StatefulWidget {
  const ApplicationSubmittedScreen({
    super.key,
    this.applicationReferenceId,
    this.successIconAsset = AppAssets.rightSuccessIcon,
    this.onGoHome,
    this.onDownloadPdf,
  });

  final String? applicationReferenceId;
  final String successIconAsset;
  final VoidCallback? onGoHome;
  final VoidCallback? onDownloadPdf;

  @override
  State<ApplicationSubmittedScreen> createState() =>
      _ApplicationSubmittedScreenState();
}

class _ApplicationSubmittedScreenState
    extends State<ApplicationSubmittedScreen> {
  String _applicationReferenceId = '';

  @override
  void initState() {
    super.initState();
    _applicationReferenceId = widget.applicationReferenceId ?? '';
    if (_applicationReferenceId.isEmpty) {
      _loadSavedOrderId();
    }
  }

  Future<void> _loadSavedOrderId() async {
    final preferences = await SharedPreferences.getInstance();
    final savedOrderId = preferences.getString('orderId');
    if (!mounted || savedOrderId == null || savedOrderId.isEmpty) return;
    setState(() => _applicationReferenceId = savedOrderId);
  }

  /// Formats reference ID to match the visual two-line wrap (e.g., CFL-2025-8\n94102)
  String _formattedReferenceId(String rawId) {
    if (rawId.length > 10 && !rawId.contains('\n')) {
      return '${rawId.substring(0, 10)}\n${rawId.substring(10)}';
    }
    return rawId;
  }

  void _copyReferenceId(BuildContext context) {
    Clipboard.setData(ClipboardData(text: _applicationReferenceId));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reference ID copied: $_applicationReferenceId'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: _buildAppBar(context, w),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: w(16),
                  vertical: h(14),
                ),
                child: Column(
                  children: [
                    // Top Status Pill
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: w(14),
                        vertical: h(7),
                      ),
                      decoration: ApplicationSubmittedStyles.pillDecoration(
                        context,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: w(7),
                            height: w(7),
                            decoration: const BoxDecoration(
                              color: ApplicationSubmittedStyles.successGreen,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: w(8)),
                          Text(
                            'APPLICATION SUCCESSFULLY SUBMITTED',
                            style: ApplicationSubmittedStyles.statusPillText(
                              context,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: h(18)),

                    // PNG Center Success Icon
                    Image.asset(
                      widget.successIconAsset,
                      width: w(112),
                      height: w(112),
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: h(14)),

                    // Congratulations Title & Subtitle
                    Text(
                      'Congratulations!',
                      style: ApplicationSubmittedStyles.heroTitle(context),
                    ),
                    SizedBox(height: h(6)),
                    Text(
                      'Your application has been successfully submitted.',
                      textAlign: TextAlign.center,
                      style: ApplicationSubmittedStyles.heroSubtitle(context),
                    ),

                    SizedBox(height: h(14)),

                    // Thank You Trust Pill
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: w(14),
                        vertical: h(7),
                      ),
                      decoration: ApplicationSubmittedStyles.pillDecoration(
                        context,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            size: w(15),
                            color: ApplicationSubmittedStyles.successGreen,
                          ),
                          SizedBox(width: w(6)),
                          Text(
                            'Thank you for choosing Chintamani Finlease',
                            style: ApplicationSubmittedStyles.trustPillText(
                              context,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: h(20)),

                    // Application Reference ID Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(w(14)),
                      decoration:
                          ApplicationSubmittedStyles.outerCardDecoration(
                            context,
                          ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Card Header Row
                          Row(
                            children: [
                              Icon(
                                Icons.description_outlined,
                                size: w(16),
                                color: AppColors.primaryText,
                              ),
                              SizedBox(width: w(6)),
                              Text(
                                'APPLICATION REFERENCE ID',
                                style:
                                    ApplicationSubmittedStyles.cardHeaderLabel(
                                      context,
                                    ),
                              ),
                              const Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w(10),
                                  vertical: h(4),
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      ApplicationSubmittedStyles.successGreenBg,
                                  borderRadius: BorderRadius.circular(w(20)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.check,
                                      size: w(12),
                                      color: ApplicationSubmittedStyles
                                          .successGreen,
                                    ),
                                    SizedBox(width: w(4)),
                                    Text(
                                      'Verified',
                                      style:
                                          ApplicationSubmittedStyles.verifiedBadgeText(
                                            context,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: h(12)),

                          // Inner White Reference Box
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: w(14),
                              vertical: h(12),
                            ),
                            decoration:
                                ApplicationSubmittedStyles.innerWhiteBoxDecoration(
                                  context,
                                ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Application Reference',
                                        style:
                                            ApplicationSubmittedStyles.referenceSubLabel(
                                              context,
                                            ),
                                      ),
                                      SizedBox(height: h(4)),
                                      Text(
                                        _formattedReferenceId(
                                          _applicationReferenceId,
                                        ),
                                        style:
                                            ApplicationSubmittedStyles.referenceIdText(
                                              context,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () => _copyReferenceId(context),
                                  borderRadius: BorderRadius.circular(w(10)),
                                  child: Container(
                                    width: w(38),
                                    height: w(38),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightblue,
                                      borderRadius: BorderRadius.circular(
                                        w(10),
                                      ),
                                      border: Border.all(
                                        color: AppColors.borderColor,
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.copy_rounded,
                                      size: w(18),
                                      color: AppColors.primaryText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: h(10)),

                          // Helper Info Note
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: w(14),
                                color: AppColors.primaryText,
                              ),
                              SizedBox(width: w(6)),
                              Text(
                                'Save this number for future reference.',
                                style:
                                    ApplicationSubmittedStyles.helperNoteText(
                                      context,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: h(14)),

                    // What's Next Timeline Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(w(16)),
                      decoration:
                          ApplicationSubmittedStyles.whiteCardDecoration(
                            context,
                          ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.timeline_rounded,
                                size: w(18),
                                color: AppColors.primaryText,
                              ),
                              SizedBox(width: w(8)),
                              Text(
                                "What's Next?",
                                style:
                                    ApplicationSubmittedStyles.sectionHeading(
                                      context,
                                    ),
                              ),
                            ],
                          ),
                          SizedBox(height: h(16)),
                          _buildTimelineStep(
                            context,
                            w: w,
                            h: h,
                            isCompleted: true,
                            showConnector: true,
                            icon: Icons.check,
                            title: 'Application Received',
                            subtitle: 'Your application has been successfully submitted and logged.',
                          ),
                          _buildTimelineStep(
                            context,
                            w: w,
                            h: h,
                            isCompleted: false,
                            showConnector: false,
                            icon: Icons.verified_user_outlined,
                            title: 'Verification',
                            subtitle: 'Our customer service team may contact you to verify your details.',
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: h(14)),

                    // NBFC Trust Box
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: w(16),
                        vertical: h(12),
                      ),
                      decoration:
                          ApplicationSubmittedStyles.outerCardDecoration(
                            context,
                          ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.verified_outlined,
                                size: w(15),
                                color: AppColors.primaryText,
                              ),
                              SizedBox(width: w(6)),
                              Text(
                                'CHINTAMANI FINLEASE LTD.',
                                style: ApplicationSubmittedStyles.nbfcTitle(
                                  context,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: h(3)),
                          Text(
                            '(RBI Approved NBFC)',
                            style: ApplicationSubmittedStyles.nbfcSubtitle(
                              context,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Fixed Bottom Action Area
            Container(
              padding: EdgeInsets.fromLTRB(w(16), h(10), w(16), h(14)),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border(
                  top: BorderSide(color: AppColors.borderColor, width: 1),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: h(50),
                    child: ElevatedButton(
                      onPressed:
                          widget.onGoHome ??
                          () => Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.home,
                            (route) => false,
                          ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryText,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(w(12)),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.home_outlined,
                            size: w(19),
                            color: AppColors.white,
                          ),
                          SizedBox(width: w(8)),
                          Text(
                            'Go to Home',
                            style: ApplicationSubmittedStyles.primaryButtonText(
                              context,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: h(10)),
                  InkWell(
                    onTap: widget.onDownloadPdf ?? () {},
                    borderRadius: BorderRadius.circular(w(8)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w(12),
                        vertical: h(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    double Function(double) w,
  ) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: AppColors.primaryText, size: w(20)),
        onPressed: () => Navigator.maybePop(context),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          // Container(
          //   // width: w(28),
          //   // height: w(28),
          //   // decoration: BoxDecoration(
          //   //   color: AppColors.primaryText,
          //   //   borderRadius: BorderRadius.circular(w(7)),
          //   // ),
          //   // child: Icon(
          //   //   Icons.account_balance,
          //   //   size: w(16),
          //   //   color: AppColors.white,
          //   // ),
          // ),
          // SizedBox(width: w(10)),
          // Text(
          //   'Chintamani Finlease',
          //   style: ApplicationSubmittedStyles.appBarTitle(context),
          // ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(
    BuildContext context, {
    required double Function(double) w,
    required double Function(double) h,
    required bool isCompleted,
    required bool showConnector,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: w(28),
                height: w(28),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppColors.primaryText
                      : AppColors.illustrationBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: w(15),
                  color: isCompleted
                      ? AppColors.white
                      : AppColors.secondaryText,
                ),
              ),
              if (showConnector)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: EdgeInsets.symmetric(vertical: h(4)),
                    color: AppColors.borderColor,
                  ),
                ),
            ],
          ),
          SizedBox(width: w(12)),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: showConnector ? h(16) : 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: ApplicationSubmittedStyles.stepTitle(context),
                  ),
                  SizedBox(height: h(3)),
                  Text(
                    subtitle,
                    style: ApplicationSubmittedStyles.stepSubtitle(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
