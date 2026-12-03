import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/loan_repository.dart';
import 'widgets/loan_amount_section.dart';
import 'widgets/loan_calculator_app_bar.dart';
import 'widgets/loan_calculator_header.dart';
import 'widgets/loan_calculator_submit_section.dart';
import 'widgets/loan_selection_summary.dart';
import 'widgets/loan_tenure_section.dart';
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
  static const double _minAmount = 50000;
  static const double _stepAmount = 25000;

  final LoanRepository _loanRepository = LoanRepository();
  final List<double> _quickAmounts = [50000, 100000, 250000];

  late bool _isLapLoan;
  double _selectedAmount = _minAmount;
  int? _selectedTenureMonths;
  bool _isSubmitting = false;
  bool _isDraggingArc = false;

  double get _maxAmount => _isLapLoan ? 1000000 : 500000;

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

      final requestData = {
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

      final preferences = await SharedPreferences.getInstance();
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
      appBar: const LoanCalculatorAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: _isDraggingArc
              ? const NeverScrollableScrollPhysics()
              : const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: w(16), vertical: h(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoanCalculatorHeader(
                isLapLoan: _isLapLoan,
                onLoanTypeTap: () {
                  setState(() {
                    _isLapLoan = !_isLapLoan;
                    if (_selectedAmount > _maxAmount) {
                      _selectedAmount = _maxAmount;
                    }
                  });
                },
              ),
              SizedBox(height: h(16)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(w(16)),
                decoration: LoanCalculatorStyles.mainCardDecoration(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LoanAmountSection(
                      amount: _selectedAmount,
                      minAmount: _minAmount,
                      maxAmount: _maxAmount,
                      stepAmount: _stepAmount,
                      quickAmounts: _quickAmounts,
                      formatCurrency: _formatIndianCurrency,
                      onAmountChanged: _updateAmount,
                      onDraggingChanged: (isDragging) {
                        setState(() => _isDraggingArc = isDragging);
                      },
                    ),
                    LoanTenureSection(
                      selectedMonths: _selectedTenureMonths,
                      onSelected: (months) {
                        setState(() => _selectedTenureMonths = months);
                      },
                    ),
                    LoanSelectionSummary(
                      amount: _selectedAmount,
                      tenureMonths: _selectedTenureMonths,
                      isLapLoan: _isLapLoan,
                      formatCurrency: _formatIndianCurrency,
                    ),
                    SizedBox(height: h(20)),
                    LoanCalculatorSubmitSection(
                      isEnabled: _selectedTenureMonths != null,
                      isLoading: _isSubmitting,
                      onSubmit: _submitApplication,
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
}
