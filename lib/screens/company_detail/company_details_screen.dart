import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_form_field.dart';
import '../../core/widgets/app_dropdown_form_field.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/selected_loan_card.dart';
import '../review_model/loan_journey_app_bar.dart';
import 'company_details_styles.dart';

class CompanyDetailsScreen extends StatefulWidget {
  const CompanyDetailsScreen({super.key, this.onContinue});

  final VoidCallback? onContinue;

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _companyController = TextEditingController();
  final _emailController = TextEditingController();
  final _officeAddressController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _salaryController = TextEditingController();
  final _turnoverController = TextEditingController();

  String? _tenure;
  String? _employmentType = 'Salaried';
  String? _salaryMethod;

  bool _emailVerified = true;
  bool _isLapLoan = false;
  bool _isFetchingPincode = false;
  bool _allowManualLocation = true;
  String? _lastQueriedPincode;
  int _pincodeRequestId = 0;

  bool get _canContinue {
    final email = _emailController.text.trim();
    final salary = double.tryParse(
      _salaryController.text.replaceAll(',', '').trim(),
    );
    final employmentDetailsComplete = _employmentType == 'Salaried'
        ? salary != null && salary >= 20000 && _salaryMethod != null
        : _turnoverController.text.trim().isNotEmpty;

    return _companyController.text.trim().isNotEmpty &&
        RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(email) &&
        _tenure != null &&
        RegExp(r'^\d{6}$').hasMatch(_pincodeController.text.trim()) &&
        _cityController.text.trim().isNotEmpty &&
        _stateController.text.trim().isNotEmpty &&
        _officeAddressController.text.trim().isNotEmpty &&
        employmentDetailsComplete &&
        !_isFetchingPincode;
  }

  final List<String> _tenures = const [
    'Less than 1 Year',
    '1 - 2 Years',
    '2 - 3 Years',
    '3 - 5 Years',
    '5 - 10 Years',
    'More than 10 Years',
  ];

  final List<String> _salaryMethods = const [
    'Direct Bank Transfer (NEFT/IMPS)',
    'Cash',
    'Cheque',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _loadLoanType();
  }

  Future<void> _loadLoanType() async {
    final prefs = await SharedPreferences.getInstance();
    final loanType = prefs.getString('loanType');
    if (!mounted) return;
    setState(() {
      _isLapLoan = loanType == 'LAPLoan';
    });
  }

  double w(BuildContext context, double value) =>
      AppDimensions.width(context, value);

  double h(BuildContext context, double value) =>
      AppDimensions.height(context, value);

  @override
  void dispose() {
    _companyController.dispose();
    _emailController.dispose();
    _officeAddressController.dispose();
    _pincodeController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _salaryController.dispose();
    _turnoverController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Work email is required';
    }

    final regex = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');

    if (!regex.hasMatch(value.trim())) {
      return 'Enter a valid work email';
    }

    return null;
  }

  String? _pincodeValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Pincode is required';
    }

    if (!RegExp(r'^\d{6}$').hasMatch(value.trim())) {
      return 'Enter a valid 6-digit pincode';
    }

    return null;
  }

  Future<void> _fetchPinCodeDetails(String pin) async {
    if (!RegExp(r'^\d{6}$').hasMatch(pin) || _lastQueriedPincode == pin) {
      return;
    }

    _lastQueriedPincode = pin;
    final requestId = ++_pincodeRequestId;
    setState(() {
      _isFetchingPincode = true;
      _stateController.clear();
      _cityController.clear();
    });

    try {
      final response = await http.get(
        Uri.parse('https://api.postalpincode.in/pincode/$pin'),
      );
      if (!mounted || requestId != _pincodeRequestId) return;
      if (response.statusCode != 200) {
        throw const FormatException('Pincode lookup failed.');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is List && decoded.isNotEmpty && decoded.first is Map) {
        final result = Map<String, dynamic>.from(decoded.first as Map);
        final postOffices = result['PostOffice'];
        if (result['Status'] == 'Success' &&
            postOffices is List &&
            postOffices.isNotEmpty &&
            postOffices.first is Map) {
          final firstOffice = Map<String, dynamic>.from(
            postOffices.first as Map,
          );
          final district = firstOffice['District']?.toString();
          final state = firstOffice['State']?.toString();
          if (district != null &&
              district.isNotEmpty &&
              state != null &&
              state.isNotEmpty) {
            setState(() {
              _cityController.text = district;
              _stateController.text = state;
              _allowManualLocation = false;
            });
            return;
          }
        }
      }

      _enableManualLocation(
        'Location not found. Please enter State and City manually.',
      );
    } catch (_) {
      if (!mounted || requestId != _pincodeRequestId) return;
      _enableManualLocation(
        'Unable to fetch location. Please enter State and City manually.',
      );
    } finally {
      if (mounted && requestId == _pincodeRequestId) {
        setState(() => _isFetchingPincode = false);
      }
    }
  }

  void _enableManualLocation(String message) {
    if (!mounted) return;
    setState(() {
      _cityController.clear();
      _stateController.clear();
      _allowManualLocation = true;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _onPincodeChanged(String value) {
    final pin = value.trim();
    if (pin.length != 6) {
      _pincodeRequestId++;
      _lastQueriedPincode = null;
      if (_isFetchingPincode) {
        setState(() => _isFetchingPincode = false);
      }
      if (!_allowManualLocation) {
        setState(() {
          _stateController.clear();
          _cityController.clear();
          _allowManualLocation = true;
        });
      }
      return;
    }
    _fetchPinCodeDetails(pin);
  }

  String? _salaryValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Monthly salary is required';
    }

    final salary = double.tryParse(value.replaceAll(',', '').trim());

    if (salary == null || salary < 20000) {
      return 'Minimum eligible monthly salary is ₹20,000';
    }

    return null;
  }

  Widget _iconBox(IconData icon, {double size = 44}) {
    return Container(
      height: w(context, size),
      width: w(context, size),
      decoration: CompanyDetailsStyles.iconBox(context),
      alignment: Alignment.center,
      child: Icon(icon, size: w(context, 23), color: AppColors.blueChinta),
    );
  }

  Widget _sectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        _iconBox(icon),
        SizedBox(width: w(context, 12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: CompanyDetailsStyles.sectionTitle(context)),
              SizedBox(height: h(context, 3)),
              Text(subtitle, style: CompanyDetailsStyles.subtitle(context)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionCard(Widget child) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(context, 10)),
      decoration: CompanyDetailsStyles.card(context),
      child: child,
    );
  }

  Widget _selectedLoanCard() {
    return SelectedLoanCard(isLapLoan: _isLapLoan);
  }

  Widget _companyInformationCard() {
    return _sectionCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            icon: Icons.apartment_rounded,
            title: 'Company Information',
            subtitle: 'Your current official employer details',
          ),
          SizedBox(height: h(context, 24)),

          AppTextFormField(
            label: 'Company Name',
            hint: 'Enter company name',
            controller: _companyController,
            icon: Icons.business_rounded,
            textCapitalization: TextCapitalization.words,
            validator: _requiredValidator,
          ),

          SizedBox(height: h(context, 20)),

          Row(
            children: [
              Expanded(
                child: Text(
                  'Work Email Address *',
                  style: CompanyDetailsStyles.label(context),
                ),
              ),
              Text(
                _emailVerified ? 'OTP Verification Sent' : 'Verify Email',
                style: CompanyDetailsStyles.text(
                  context,
                  size: 12,
                  weight: FontWeight.w600,
                  color: AppColors.blueChinta,
                ),
              ),
            ],
          ),
          SizedBox(height: h(context, 9)),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: _emailValidator,
            onChanged: (_) {
              setState(() {
                _emailVerified = false;
              });
            },
            style: CompanyDetailsStyles.text(context, size: 14),
            decoration: InputDecoration(
              hintText: 'Enter your work email',
              prefixIcon: const Icon(
                Icons.alternate_email_rounded,
                color: AppColors.secondaryText,
              ),
              suffixIcon: Icon(
                _emailVerified
                    ? Icons.check_circle_outline_rounded
                    : Icons.mail_outline_rounded,
                color: AppColors.blueChinta,
              ),
              filled: true,
              fillColor: AppColors.lightblue.withValues(alpha: 0.45),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(w(context, 13)),
                borderSide: const BorderSide(color: AppColors.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(w(context, 13)),
                borderSide: const BorderSide(color: AppColors.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(w(context, 13)),
                borderSide: const BorderSide(
                  color: AppColors.blueChinta,
                  width: 1.5,
                ),
              ),
            ),
          ),

          SizedBox(height: h(context, 20)),

          AppDropdownFormField<String>(
            label: 'Tenure at Company',
            hint: 'Select company tenure',
            value: _tenure,
            prefixIcon: const Icon(
              Icons.access_time_rounded,
              color: AppColors.secondaryText,
            ),
            items: _tenures.map((item) {
              return DropdownMenuItem(value: item, child: Text(item));
            }).toList(),
            onChanged: (value) {
              setState(() => _tenure = value);
            },
            validator: (value) {
              if (value == null) {
                return 'Please select company tenure';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _officeAddressCard() {
    return _sectionCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            icon: Icons.location_on_outlined,
            title: 'Office Address',
            subtitle: 'Where you report or office location',
          ),
          SizedBox(height: h(context, 24)),

          AppTextFormField(
            label: 'Company Pin Code',
            hint: '6-digit pincode',
            controller: _pincodeController,
            icon: Icons.location_on_outlined,
            keyboardType: TextInputType.number,
            maxLength: 6,
            onChanged: _onPincodeChanged,
            suffixIcon: _isFetchingPincode
                ? const Padding(
                    padding: EdgeInsets.all(14),
                    child: SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
            validator: _pincodeValidator,
          ),
          SizedBox(height: h(context, 20)),

          AppTextFormField(
            label: 'City',
            hint: 'Enter city',
            controller: _cityController,
            icon: Icons.location_city_outlined,
            readOnly: !_allowManualLocation,
            validator: _requiredValidator,
          ),
          SizedBox(height: h(context, 20)),

          AppTextFormField(
            label: 'State',
            hint: 'Enter state',
            controller: _stateController,
            icon: Icons.map_outlined,
            readOnly: !_allowManualLocation,
            validator: _requiredValidator,
          ),
          SizedBox(height: h(context, 20)),

          AppTextFormField(
            label: 'Office Address / Campus',
            hint: 'Enter office address',
            controller: _officeAddressController,
            icon: Icons.business_outlined,
            textCapitalization: TextCapitalization.sentences,
            validator: _requiredValidator,
          ),
        ],
      ),
    );
  }

  Widget _employmentTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Employment Type *', style: CompanyDetailsStyles.label(context)),

        SizedBox(height: h(context, 9)),

        Container(
          padding: EdgeInsets.all(w(context, 5)),
          decoration: BoxDecoration(
            color: AppColors.illustrationBackground,
            borderRadius: BorderRadius.circular(w(context, 14)),
          ),
          child: Row(
            children: [
              _employmentOption(label: 'Salaried', icon: Icons.badge_outlined),
              _employmentOption(
                label: 'Self-Employed',
                icon: Icons.storefront_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _employmentOption({required String label, required IconData icon}) {
    final selected = _employmentType == label;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _employmentType = label;

            if (label == 'Salaried') {
              _turnoverController.clear();
            } else {
              _salaryController.clear();
              _salaryMethod = null;
            }
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            vertical: h(context, 13),
            horizontal: w(context, 5),
          ),
          decoration: BoxDecoration(
            color: selected ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(w(context, 11)),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.04),
                      blurRadius: 4,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 19,
                color: selected
                    ? AppColors.blueChinta
                    : AppColors.secondaryText,
              ),
              SizedBox(width: w(context, 6)),
              Flexible(
                child: Text(
                  label,
                  style: CompanyDetailsStyles.text(
                    context,
                    size: 12,
                    weight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: selected ? AppColors.blueChinta : AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _salaryInformationCard() {
    return _sectionCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            icon: Icons.badge_outlined,
            title: 'Employment Details',
            subtitle: 'Income flow & compensation profile',
          ),

          SizedBox(height: h(context, 24)),

          _employmentTypeSelector(),

          SizedBox(height: h(context, 20)),

          // Salaried employment fields
          if (_employmentType == 'Salaried') ...[
            AppTextFormField(
              label: 'Net Monthly In-Hand Salary',
              hint: 'Enter salary',
              controller: _salaryController,
              icon: Icons.currency_rupee_rounded,
              keyboardType: TextInputType.number,
              validator: _salaryValidator,
            ),

            SizedBox(height: h(context, 8)),

            Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 14,
                  color: AppColors.secondaryText,
                ),
                SizedBox(width: w(context, 5)),
                Expanded(
                  child: Text(
                    'Minimum eligible monthly salary is ₹20,000',
                    style: CompanyDetailsStyles.text(
                      context,
                      size: 11,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: h(context, 20)),

            AppDropdownFormField<String>(
              label: 'Salary Credited Via',
              hint: 'Select salary payment method',
              value: _salaryMethod,
              prefixIcon: const Icon(
                Icons.account_balance_outlined,
                color: AppColors.secondaryText,
              ),
              items: _salaryMethods.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _salaryMethod = value;
                });
              },
              validator: (value) {
                if (_employmentType == 'Salaried' && value == null) {
                  return 'Salary payment method is required';
                }
                return null;
              },
            ),
          ],

          // Self-employed field
          if (_employmentType == 'Self-Employed') ...[
            AppTextFormField(
              label: 'Annual Turnover',
              hint: 'Enter annual turnover',
              controller: _turnoverController,
              icon: Icons.trending_up_rounded,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (_employmentType == 'Self-Employed' &&
                    (value == null || value.trim().isEmpty)) {
                  return 'Turnover is required';
                }
                return null;
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _pageTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   'Company Details',
        //   style: CompanyDetailsStyles.text(
        //     context,
        //     size: 28,
        //     weight: FontWeight.w700,
        //   ),
        // ),
        // SizedBox(height: h(context, 8)),
        Text(
          'Help us understand your employment profile to customize your loan offer.',
          style: CompanyDetailsStyles.subtitle(context),
        ),
      ],
    );
  }

  Widget _privacyNote() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: w(context, 18),
          color: AppColors.blueChinta,
        ),
        SizedBox(width: w(context, 10)),
        Expanded(
          child: Text(
            'Your information is encrypted and secure. We only use these details for loan verification purposes.',
            style: CompanyDetailsStyles.text(
              context,
              size: 12,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ],
    );
  }

  Widget _securityFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.verified_user_outlined,
          size: w(context, 14),
          color: AppColors.secondaryText,
        ),
        SizedBox(width: w(context, 6)),
        Text(
          '256-BIT SECURE ENCRYPTION',
          style: CompanyDetailsStyles.text(
            context,
            size: 11,
            weight: FontWeight.w600,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }

  Map<String, dynamic> _buildLoanData() {
    return {
      'companyName': _companyController.text.trim(),
      'workingEmail': _emailController.text.trim(),
      'workingYears': _tenure ?? '',
      'companyState': _stateController.text.trim(),
      'companyCity': _cityController.text.trim(),
      'companyPinCode': _pincodeController.text.trim(),
      'companyAddress': _officeAddressController.text.trim(),
      'empType': _employmentType ?? '',
      'salary': _salaryController.text.trim(),
      'salaryMode': _salaryMethod ?? '',
      'turnOver': _turnoverController.text.trim(),
      'loanType': _isLapLoan ? 'LAPLoan' : 'personalLoan',
    };
  }

  void _continueToLoanCalculator() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (widget.onContinue != null) {
      widget.onContinue!.call();
      return;
    }

    Navigator.pushNamed(
      context,
      AppRoutes.loanCalculator,
      arguments: _buildLoanData(),
    );
  }

  Widget _bottomAction() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        w(context, 24),
        h(context, 12),
        w(context, 24),
        h(context, 16),
      ),
      decoration: BoxDecoration(
        color: AppColors.screenBackground,
        boxShadow: [
          BoxShadow(
            color: const Color(0x14000000),
            blurRadius: w(context, 8),
            offset: Offset(0, -h(context, 3)),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            label: 'Continue',
            minimumHeight: 50,
            onPressed: _canContinue ? _continueToLoanCalculator : null,
          ),
          SizedBox(height: h(context, 12)),
          _securityFooter(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: LoanJourneyAppBar(
        title: Text(
          'Company Details',
          style: CompanyDetailsStyles.text(
            context,
            size: 18,
            weight: FontWeight.w700,
            color: AppColors.primaryText,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.screenBackground,
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  w(context, 24),
                  h(context, 8),
                  w(context, 24),
                  h(context, 24),
                ),
                child: Form(
                  key: _formKey,
                  onChanged: () => setState(() {}),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _pageTitle(),
                      SizedBox(height: h(context, 22)),
                      _selectedLoanCard(),
                      SizedBox(height: h(context, 20)),
                      _companyInformationCard(),
                      SizedBox(height: h(context, 16)),
                      _officeAddressCard(),
                      SizedBox(height: h(context, 16)),
                      _salaryInformationCard(),
                      SizedBox(height: h(context, 22)),
                      _privacyNote(),
                      SizedBox(height: h(context, 20)),
                    ],
                  ),
                ),
              ),
            ),
            _bottomAction(),
          ],
        ),
      ),
    );
  }
}
