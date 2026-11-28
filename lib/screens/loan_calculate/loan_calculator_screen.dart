import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/widgets/app_button.dart';
import '../review_model/loan_journey_app_bar.dart';
import '../../core/widgets/selected_loan_card.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/loan_repository.dart';

import 'loan_calculator_styles.dart';

class LoanCalculatorScreen extends StatefulWidget {
  const LoanCalculatorScreen({
    super.key,
    this.initialIsLapLoan = false,
    this.companyData,
  });

  final bool initialIsLapLoan;
  final Map<String, dynamic>? companyData;

  @override
  State<LoanCalculatorScreen> createState() => _LoanCalculatorScreenState();
}

class _LoanCalculatorScreenState extends State<LoanCalculatorScreen> {
  final LoanRepository _loanRepository = LoanRepository();

  late bool _isLapLoan;
  double _selectedAmount = 50000;
  int? _selectedTenureMonths;
  bool _isSubmitting = false;

  static const double _minAmount = 50000;
  static const double _stepAmount = 25000;

  double get _maxAmount => _isLapLoan ? 1000000 : 500000;

  final List<double> _quickAmounts = [50000, 100000, 250000];

  final List<Map<String, Object>> _tenureOptions = [
    {'tag': 'Fast Payoff', 'months': 6, 'subtitle': 'Short-term'},
    {'tag': 'Balanced Plan', 'months': 9, 'subtitle': 'Moderate'},
    {'tag': 'Most Popular', 'months': 12, 'subtitle': 'Recommended'},
    {'tag': 'Lowest EMI', 'months': 18, 'subtitle': 'Flexible span'},
  ];

  bool _isDraggingArc = false;

  @override
  void initState() {
    super.initState();
    _isLapLoan = widget.initialIsLapLoan;
  }

  String _formatIndianCurrency(double amount) {
    int value = amount.round();
    String str = value.toString();
    if (str.length <= 3) return '₹$str';
    String lastThree = str.substring(str.length - 3);
    String rest = str.substring(0, str.length - 3);
    final reg = RegExp(r'(\d+?)(?=(\d\d)+$)', multiLine: true);
    rest = rest.replaceAllMapped(reg, (match) => '${match[1]},');
    return '₹$rest,$lastThree';
  }

  void _updateAmount(double newAmount) {
    final clamped = newAmount.clamp(_minAmount, _maxAmount);
    // Snap to nearest 25,000 step
    final snapped =
        ((clamped - _minAmount) / _stepAmount).round() * _stepAmount +
        _minAmount;
    setState(() {
      _selectedAmount = snapped.clamp(_minAmount, _maxAmount);
    });
  }

  Future<void> _submitApplication() async {
    final tenure = _selectedTenureMonths;

    debugPrint('========== SUBMIT APPLICATION START ==========');

    if (tenure == null || _isSubmitting) {
      debugPrint('❌ Submission cancelled');
      debugPrint('Selected Tenure: $tenure');
      debugPrint('Is Submitting: $_isSubmitting');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final companyData = widget.companyData;

      debugPrint('📌 Company Data: $companyData');

      if (companyData == null) {
        throw ApiException('Company details are missing. Please try again.');
      }

      final preferences = await SharedPreferences.getInstance();
      final phone = preferences.getString('phoneNo') ?? '';

      debugPrint('📱 Phone: $phone');

      if (phone.isEmpty) {
        throw ApiException(
          'Phone number is missing. Please verify your number.',
        );
      }

      final requestData = {
        'phone': phone,
        'company_name': companyData['companyName'] ?? '',
        'company_address': companyData['companyAddress'] ?? '',
        'working_years': companyData['workingYears'] ?? '',
        'emp_type': companyData['empType'] ?? '',
        'salary': companyData['salary'] ?? '',
        'salary_type': companyData['salaryMode'] ?? '',
        'work_email': companyData['workingEmail'] ?? '',
        'company_address_state': companyData['companyState'] ?? '',
        'company_address_city': companyData['companyCity'] ?? '',
        'company_pin_code': companyData['companyPinCode'] ?? '',
        'loan_amount': _selectedAmount.round(),
        'tenure': tenure,
      };

      debugPrint('========== API REQUEST DATA ==========');
      requestData.forEach((key, value) {
        debugPrint('$key : $value');
      });
      debugPrint('======================================');

      debugPrint('🚀 Calling submitCompanyDetails API...');

      final response = await _loanRepository.submitCompanyDetails(requestData);

      debugPrint('========== API SUCCESS ==========');
      debugPrint('API Response: $response');
      debugPrint('=================================');

      final orderId = response['order_id']?.toString();
      if (orderId == null || orderId.isEmpty) {
        throw ApiException(
          'Application was submitted, but the server did not return an order ID.',
        );
      }

      await preferences.setString('orderId', orderId);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        AppRoutes.applicationSubmitted,
        arguments: orderId,
      );
    } catch (error, stackTrace) {
      debugPrint('========== API ERROR ==========');
      debugPrint('Error: $error');
      debugPrint('Stack Trace: $stackTrace');
      debugPrint('================================');

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }

      debugPrint('========== SUBMIT APPLICATION END ==========');
    }
  }

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: _buildAppBar(context, w, h),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: _isDraggingArc
              ? const NeverScrollableScrollPhysics()
              : const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: w(16), vertical: h(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Title & Subtitle
              Text(
                'Loan Calculator',
                style: LoanCalculatorStyles.pageTitle(context),
              ),
              SizedBox(height: h(4)),
              Text(
                'Choose the loan amount that works for you.',
                style: LoanCalculatorStyles.pageSubtitle(context),
              ),
              SizedBox(height: h(16)),

              // Provided SelectedLoanCard widget (tap to toggle loan type if desired)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isLapLoan = !_isLapLoan;
                    if (_selectedAmount > _maxAmount) {
                      _selectedAmount = _maxAmount;
                    }
                  });
                },
                child: SelectedLoanCard(isLapLoan: _isLapLoan),
              ),
              SizedBox(height: h(16)),

              // Main White Container Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(w(16)),
                decoration: LoanCalculatorStyles.mainCardDecoration(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section 1: Choose Loan Amount
                    Row(
                      children: [
                        Icon(
                          Icons.payments_outlined,
                          size: w(18),
                          color: AppColors.blueChinta,
                        ),
                        SizedBox(width: w(8)),
                        Text(
                          'Choose Loan Amount',
                          style: LoanCalculatorStyles.sectionTitle(context),
                        ),
                      ],
                    ),
                    SizedBox(height: h(16)),

                    // Circular Arc Gauge
                    _buildArcSlider(context, w, h),

                    SizedBox(height: h(8)),

                    // Min & Max Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '↓ Min: ${_formatIndianCurrency(_minAmount)}',
                          style: LoanCalculatorStyles.minMaxLabel(context),
                        ),
                        Text(
                          'Max: ${_formatIndianCurrency(_maxAmount)} ↑',
                          style: LoanCalculatorStyles.minMaxLabel(context),
                        ),
                      ],
                    ),
                    SizedBox(height: h(14)),

                    // Quick Select Amount Chips
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _quickAmounts.map((amt) {
                        final isSelected = _selectedAmount == amt;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: w(4)),
                            child: GestureDetector(
                              onTap: () => _updateAmount(amt),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: h(10)),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.illustrationBackground
                                      : AppColors.white,
                                  borderRadius: BorderRadius.circular(w(10)),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.badgeBackground
                                        : Colors.transparent,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _formatIndianCurrency(amt),
                                  style: LoanCalculatorStyles.chipText(
                                    context,
                                    isSelected: isSelected,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    SizedBox(height: h(24)),

                    // Section 2: Choose Repayment Tenure
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: w(18),
                          color: AppColors.blueChinta,
                        ),
                        SizedBox(width: w(8)),
                        Text(
                          'Choose Repayment Tenure',
                          style: LoanCalculatorStyles.sectionTitle(context),
                        ),
                      ],
                    ),
                    SizedBox(height: h(4)),
                    Text(
                      'Select your preferred tenure.',
                      style: LoanCalculatorStyles.sectionSubtitle(context),
                    ),
                    SizedBox(height: h(14)),

                    // 2x2 Tenure Grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _tenureOptions.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: w(12),
                        mainAxisSpacing: h(12),
                        childAspectRatio: 1.48,
                      ),
                      itemBuilder: (context, index) {
                        final item = _tenureOptions[index];
                        final int months = item['months']! as int;
                        final bool isSelected = _selectedTenureMonths == months;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedTenureMonths = months;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(w(12)),
                            decoration:
                                LoanCalculatorStyles.tenureCardDecoration(
                                  context,
                                  isSelected: isSelected,
                                ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      item['tag']! as String,
                                      style: LoanCalculatorStyles.tenureTag(
                                        context,
                                        isSelected: isSelected,
                                      ),
                                    ),
                                    Container(
                                      width: w(16),
                                      height: w(16),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? AppColors.blueChinta
                                            : AppColors.white,
                                        border: Border.all(
                                          color: isSelected
                                              ? AppColors.blueChinta
                                              : AppColors.borderColor,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: isSelected
                                          ? Icon(
                                              Icons.check,
                                              size: w(10),
                                              color: AppColors.white,
                                            )
                                          : null,
                                    ),
                                  ],
                                ),
                                Text(
                                  '$months Months',
                                  style: LoanCalculatorStyles.tenureDuration(
                                    context,
                                    isSelected: isSelected,
                                  ),
                                ),
                                Text(
                                  item['subtitle']! as String,
                                  style: LoanCalculatorStyles.tenureSubTag(
                                    context,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: h(20)),

                    // Section 3: Your Loan Selection Summary Box
                    Container(
                      padding: EdgeInsets.all(w(14)),
                      decoration: LoanCalculatorStyles.summaryBoxDecoration(
                        context,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.receipt_long_outlined,
                                size: w(17),
                                color: AppColors.blueChinta,
                              ),
                              SizedBox(width: w(8)),
                              Text(
                                'Your Loan Selection',
                                style: LoanCalculatorStyles.sectionTitle(
                                  context,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: h(12)),
                          _buildSummaryRow(
                            context,
                            w: w,
                            icon: Icons.payments_outlined,
                            label: 'Loan Amount',
                            value: _formatIndianCurrency(_selectedAmount),
                            isHighlight: true,
                          ),
                          SizedBox(height: h(10)),
                          _buildSummaryRow(
                            context,
                            w: w,
                            icon: Icons.calendar_today_outlined,
                            label: 'Repayment Tenure',
                            value: _selectedTenureMonths != null
                                ? '$_selectedTenureMonths Months'
                                : 'Select tenure',
                            isPlaceholder: _selectedTenureMonths == null,
                          ),
                          SizedBox(height: h(10)),
                          _buildSummaryRow(
                            context,
                            w: w,
                            icon: Icons.description_outlined,
                            label: 'Loan Type',
                            value: _isLapLoan
                                ? 'Loan Against Property'
                                : 'Personal Loan',
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: h(20)),

                    // Submit Application Button
                    AppButton(
                      label: 'Submit Application',
                      onPressed: _selectedTenureMonths == null
                          ? null
                          : _submitApplication,
                      isLoading: _isSubmitting,
                      showArrow: true,
                      minimumHeight: 50,
                      fontSize: 16,
                      backgroundColor: AppColors.primaryText,
                    ),

                    SizedBox(height: h(12)),

                    // Security Footer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.lock,
                          size: w(12),
                          color: AppColors.primaryText,
                        ),
                        SizedBox(width: w(4)),
                        Text(
                          '256-Bit SSL Encrypted',
                          style: LoanCalculatorStyles.footerSecurityText(
                            context,
                          ),
                        ),
                        SizedBox(width: w(14)),
                        Icon(
                          Icons.verified_user,
                          size: w(12),
                          color: AppColors.primaryText,
                        ),
                        SizedBox(width: w(4)),
                        Text(
                          'RBI Regulated NBFC',
                          style: LoanCalculatorStyles.footerSecurityText(
                            context,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: h(4)),
                    Center(
                      child: Text(
                        'Chintamani Finlease Limited',
                        style: LoanCalculatorStyles.footerSecurityText(context),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: h(20)),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    double Function(double) w,
    double Function(double) h,
  ) {
    return LoanJourneyAppBar(
      backIcon: Icons.arrow_back,
      backIconColor: AppColors.darkText,
      backIconSize: w(20),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CHINTAMANI FINLEASE LIMITED',
            style: LoanCalculatorStyles.appBarSubtitle(context),
          ),
          Text(
            'Loan Calculator',
            style: LoanCalculatorStyles.appBarTitle(context),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.help_outline,
            color: AppColors.secondaryText,
            size: w(22),
          ),
          onPressed: () {},
        ),
        Padding(
          padding: EdgeInsets.only(right: w(14)),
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
      ],
    );
  }

  Widget _buildArcSlider(
    BuildContext context,
    double Function(double) w,
    double Function(double) h,
  ) {
    final progress =
        ((_selectedAmount - _minAmount) / (_maxAmount - _minAmount)).clamp(
          0.0,
          1.0,
        );
    final visualProgress = 0.22 + (progress * 0.78);

    return SizedBox(
      height: h(195),
      width: double.infinity,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, h(195));
          return Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (event) {
              if (_isTouchNearArc(event.localPosition, size)) {
                setState(() => _isDraggingArc = true);
                _handleArcTouch(event.localPosition, size);
              }
            },
            onPointerMove: (event) {
              if (_isDraggingArc) {
                _handleArcTouch(event.localPosition, size);
              }
            },
            onPointerUp: (_) {
              if (_isDraggingArc) {
                setState(() => _isDraggingArc = false);
              }
            },
            onPointerCancel: (_) {
              if (_isDraggingArc) {
                setState(() => _isDraggingArc = false);
              }
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: size,
                  painter: _LoanArcPainter(
                    progress: visualProgress,
                    activeColor: AppColors.blueChinta,
                    trackColor: AppColors.illustrationBackground,
                  ),
                ),
                Positioned(
                  top: h(56),
                  child: Column(
                    children: [
                      Text(
                        'SELECTED PRINCIPAL',
                        style: LoanCalculatorStyles.principalLabel(context),
                      ),
                      SizedBox(height: h(4)),
                      Text(
                        _formatIndianCurrency(_selectedAmount),
                        style: LoanCalculatorStyles.principalAmount(context),
                      ),
                      SizedBox(height: h(8)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildCircleStepButton(
                            w: w,
                            icon: Icons.remove,
                            onTap: () =>
                                _updateAmount(_selectedAmount - _stepAmount),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: w(12)),
                            child: Text(
                              '± ₹25,000',
                              style: LoanCalculatorStyles.stepHint(context),
                            ),
                          ),
                          _buildCircleStepButton(
                            w: w,
                            icon: Icons.add,
                            onTap: () =>
                                _updateAmount(_selectedAmount + _stepAmount),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Ensures touches on the inner +/- buttons aren't hijacked by the arc slider
  bool _isTouchNearArc(Offset position, Size size) {
    final center = Offset(size.width / 2, size.height * 0.72);
    final radius = math.min(size.width * 0.38, size.height * 0.62);
    final distance = (position - center).distance;
    return (distance - radius).abs() <= 32.0;
  }

  void _handleArcTouch(Offset position, Size size) {
    final center = Offset(size.width / 2, size.height * 0.72);
    final dx = position.dx - center.dx;
    final dy = position.dy - center.dy;
    double angle = math.atan2(dy, dx);

    const startAngle = math.pi * 0.97;
    const sweepAngle = math.pi * 1.06;

    // Normalize angle into [0, 2π) relative to startAngle
    double relativeAngle = (angle - startAngle) % (2 * math.pi);
    if (relativeAngle < 0) relativeAngle += 2 * math.pi;

    // Clamp touches slightly past either end of the arc
    if (relativeAngle > sweepAngle) {
      final midDeadZone = sweepAngle + (2 * math.pi - sweepAngle) / 2;
      relativeAngle = relativeAngle < midDeadZone ? sweepAngle : 0.0;
    }

    // Account for the 0.22 visual offset at minimum amount
    final visualProgress = (relativeAngle / sweepAngle).clamp(0.22, 1.0);
    final normalized = ((visualProgress - 0.22) / 0.78).clamp(0.0, 1.0);

    final rawAmount = _minAmount + normalized * (_maxAmount - _minAmount);
    _updateAmount(rawAmount);
  }

  // Widget _buildArcSlider(
  //   BuildContext context,
  //   double Function(double) w,
  //   double Function(double) h,
  // ) {
  //   final progress =
  //       ((_selectedAmount - _minAmount) / (_maxAmount - _minAmount)).clamp(
  //         0.0,
  //         1.0,
  //       );
  //   // Display visual minimum arc progress (e.g. ~22%) at min amount like mockup
  //   final visualProgress = 0.22 + (progress * 0.78);

  //   return SizedBox(
  //     height: h(195),
  //     width: double.infinity,
  //     child: LayoutBuilder(
  //       builder: (context, constraints) {
  //         final size = Size(constraints.maxWidth, h(195));
  //         return GestureDetector(
  //           onPanUpdate: (details) =>
  //               _handleArcTouch(details.localPosition, size),
  //           onTapDown: (details) =>
  //               _handleArcTouch(details.localPosition, size),
  //           child: Stack(
  //             alignment: Alignment.center,
  //             children: [
  //               CustomPaint(
  //                 size: size,
  //                 painter: _LoanArcPainter(
  //                   progress: visualProgress,
  //                   activeColor: AppColors.blueChinta,
  //                   trackColor: AppColors.illustrationBackground,
  //                 ),
  //               ),
  //               Positioned(
  //                 top: h(56),
  //                 child: Column(
  //                   children: [
  //                     Text(
  //                       'SELECTED PRINCIPAL',
  //                       style: LoanCalculatorStyles.principalLabel(context),
  //                     ),
  //                     SizedBox(height: h(4)),
  //                     Text(
  //                       _formatIndianCurrency(_selectedAmount),
  //                       style: LoanCalculatorStyles.principalAmount(context),
  //                     ),
  //                     SizedBox(height: h(8)),
  //                     Row(
  //                       mainAxisSize: MainAxisSize.min,
  //                       children: [
  //                         _buildCircleStepButton(
  //                           w: w,
  //                           icon: Icons.remove,
  //                           onTap: () =>
  //                               _updateAmount(_selectedAmount - _stepAmount),
  //                         ),
  //                         Padding(
  //                           padding: EdgeInsets.symmetric(horizontal: w(12)),
  //                           child: Text(
  //                             '± ₹25,000',
  //                             style: LoanCalculatorStyles.stepHint(context),
  //                           ),
  //                         ),
  //                         _buildCircleStepButton(
  //                           w: w,
  //                           icon: Icons.add,
  //                           onTap: () =>
  //                               _updateAmount(_selectedAmount + _stepAmount),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  // void _handleArcTouch(Offset position, Size size) {
  //   final center = Offset(size.width / 2, size.height * 0.72);
  //   final dx = position.dx - center.dx;
  //   final dy = position.dy - center.dy;
  //   double angle = math.atan2(dy, dx);

  //   // Map angle from [-pi, 0] (top semicircle) to [0, 1]
  //   if (angle > 0) {
  //     angle = dx < 0 ? -math.pi : 0;
  //   }
  //   final normalized = ((angle + math.pi) / math.pi).clamp(0.0, 1.0);
  //   final rawAmount = _minAmount + normalized * (_maxAmount - _minAmount);
  //   _updateAmount(rawAmount);
  // }

  Widget _buildCircleStepButton({
    required double Function(double) w,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: w(30),
        height: w(30),
        decoration: const BoxDecoration(
          color: AppColors.illustrationBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: w(16), color: AppColors.blueChinta),
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context, {
    required double Function(double) w,
    required IconData icon,
    required String label,
    required String value,
    bool isHighlight = false,
    bool isPlaceholder = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: w(16), color: AppColors.secondaryText),
        SizedBox(width: w(8)),
        Text(label, style: LoanCalculatorStyles.summaryRowLabel(context)),
        const Spacer(),
        Text(
          value,
          style: LoanCalculatorStyles.summaryRowValue(
            context,
            isHighlight: isHighlight,
            isPlaceholder: isPlaceholder,
          ),
        ),
      ],
    );
  }
}

class _LoanArcPainter extends CustomPainter {
  _LoanArcPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.72);
    final radius = math.min(size.width * 0.38, size.height * 0.62);
    const strokeWidth = 10.0;

    // Arc spans from 175 degrees to 365 degrees (slightly below horizontal)
    const startAngle = math.pi * 0.97;
    const sweepAngle = math.pi * 1.06;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Draw background track
    canvas.drawArc(rect, startAngle, sweepAngle, false, trackPaint);

    // Draw tick dots along the track
    final dotPaint = Paint()
      ..color = const Color(0xFFB8C4D9)
      ..style = PaintingStyle.fill;

    for (final fraction in [0.5, 0.75, 1.0]) {
      final dotAngle = startAngle + (sweepAngle * fraction);
      final dotOffset = Offset(
        center.dx + radius * math.cos(dotAngle),
        center.dy + radius * math.sin(dotAngle),
      );
      canvas.drawCircle(dotOffset, 2.2, dotPaint);
    }

    // Draw active arc
    final activeSweep = sweepAngle * progress.clamp(0.0, 1.0);
    canvas.drawArc(rect, startAngle, activeSweep, false, activePaint);

    // Draw thumb handle at active end
    final thumbAngle = startAngle + activeSweep;
    final thumbCenter = Offset(
      center.dx + radius * math.cos(thumbAngle),
      center.dy + radius * math.sin(thumbAngle),
    );

    canvas.drawCircle(thumbCenter, 9, Paint()..color = AppColors.white);
    canvas.drawCircle(
      thumbCenter,
      9,
      Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5,
    );
  }

  @override
  bool shouldRepaint(covariant _LoanArcPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
