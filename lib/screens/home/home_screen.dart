import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../providers/auth_provider.dart';
import '../../repositories/loan_repository.dart';

import 'widgets/rejected_loan_card.dart';
import '../drawer/app_end_drawer.dart';

// Dashboard models
import 'home_dashboard_data.dart';
import '../user_profile/profile_data.dart';

// Dashboard widgets
import 'widgets/hero_loan_card.dart';
import 'widgets/loan_journey_card.dart';
import 'widgets/milestones_card.dart';
import 'widgets/documents_required_card.dart';
import 'widgets/need_help_card.dart';
import 'home_styles.dart';

// Bottom navigation
import 'widgets/custom_bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.fetchDashboard,
    this.fetchProfile,
    this.onUploadDocuments,
    this.onTalkToRm,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  final Future<HomeDashboardData> Function()? fetchDashboard;
  final Future<ProfileData> Function()? fetchProfile;
  final VoidCallback? onUploadDocuments;
  final VoidCallback? onTalkToRm;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNavIndex = 0;

  late Future<HomeDashboardData> _dashboardFuture;

  @override
  void initState() {
    super.initState();

    _dashboardFuture = _fetchDashboard();
  }

  Future<HomeDashboardData> _fetchDashboard() {
    return widget.fetchDashboard?.call() ??
        LoanRepository().fetchDashboardData();
  }

  Future<void> _refreshDashboard() async {
    final future = _fetchDashboard();
    setState(() {
      _dashboardFuture = future;
    });

    try {
      await future;
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to refresh dashboard')),
      );
    }
  }

  void _copyRefId(String refId) {
    Clipboard.setData(ClipboardData(text: refId));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied $refId'),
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

      // App Bar
      appBar: _buildAppBar(context, w),
      endDrawer: AppEndDrawer(
        fetchProfile: widget.fetchProfile,
        onLogout: () => context.read<AuthProvider>().logout(),
      ),

      // Dashboard Body
      body: FutureBuilder<HomeDashboardData>(
        future: _dashboardFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.blueChinta),
            );
          }

          if (snapshot.hasError && snapshot.data == null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 40, color: Colors.red),
                  const SizedBox(height: 10),
                  const Text('Unable to load dashboard'),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _dashboardFuture = _fetchDashboard();
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final data = snapshot.data ?? HomeDashboardData.mockFallback();
          final status = data.statusLabel.trim().toLowerCase();

          return RefreshIndicator(
            onRefresh: _refreshDashboard,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: w(16), vertical: h(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeroLoanCard(
                    data: data,
                    onCopyReference: () {
                      _copyRefId(data.referenceId);
                    },
                    onLoanDetailsTap: () {
                      Navigator.pushNamed(
                        context,
                        '/loan-details',
                        arguments: data,
                      );
                    },
                  ),

                  SizedBox(height: h(16)),

                  // LoanJourneyCard(data: data),
                  if (status == 'rejected')
                    RejectedLoanCard(data: data)
                  else
                    LoanJourneyCard(data: data),

                  if (status != 'disbursed' && status != 'rejected') ...[
                    SizedBox(height: h(16)),
                    MilestonesCard(data: data),
                    SizedBox(height: h(16)),
                  ],

                  if (status != 'rejected' && data.currentStep < 5) ...[
                    DocumentsRequiredCard(
                      data: data,
                      onUploadDocuments: widget.onUploadDocuments,
                    ),
                    SizedBox(height: h(16)),
                  ],

                  NeedHelpCard(onTalkToRm: widget.onTalkToRm),

                  SizedBox(height: h(20)),
                ],
              ),
            ),
          );
        },
      ),

      // Bottom Navigation
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedNavIndex,
        onItemSelected: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, '/e-mandate');
            return;
          }
          setState(() {
            _selectedNavIndex = index;
          });
        },
      ),
    );
  }

  // -------------------------------------------------------------------------
  // App Bar
  // -------------------------------------------------------------------------
  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    double Function(double) w,
  ) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,

      title: Text('Home', style: HomeStyles.appBarTitle(context)),

      actions: [
        IconButton(
          icon: Icon(
            Icons.notifications_none_rounded,
            color: AppColors.darkText,
            size: w(22),
          ),
          onPressed: widget.onNotificationsTap ?? () {},
        ),

        Padding(
          padding: EdgeInsets.only(right: w(16)),
          child: Builder(
            builder: (context) => GestureDetector(
              onTap:
                  widget.onProfileTap ??
                  () => Scaffold.of(context).openEndDrawer(),
              child: CircleAvatar(
                radius: w(16),
                backgroundColor: AppColors.primaryText,
                child: Icon(
                  Icons.person_outline,
                  color: AppColors.white,
                  size: w(18),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
