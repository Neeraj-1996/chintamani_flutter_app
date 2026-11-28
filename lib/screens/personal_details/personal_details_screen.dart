import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_dropdown_form_field.dart';
import '../../core/widgets/selected_loan_card.dart';
import '../review_model/loan_journey_app_bar.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/app_text_form_field.dart';
import '../../repositories/loan_repository.dart';
import 'personal_details_styles.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key, this.onContinue});

  final VoidCallback? onContinue;

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loanRepository = LoanRepository();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _panController = TextEditingController();
  final _aadhaarController = TextEditingController();

  String? _gender = 'Male';

  bool _showAadhaar = false;
  bool _panChecked = false;
  bool _isSubmitting = false;
  bool _isFetchingPincode = false;
  bool _allowManualLocation = true;
  String? _lastQueriedPincode;
  int _pincodeRequestId = 0;
  String _loanType = 'personalLoan';

  bool get _isLapLoan => _loanType == 'LAPLoan';

  bool get _canContinue {
    final email = _emailController.text.trim();
    return _firstNameController.text.trim().isNotEmpty &&
        _lastNameController.text.trim().isNotEmpty &&
        RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email) &&
        _addressController.text.trim().isNotEmpty &&
        RegExp(r'^\d{6}$').hasMatch(_pincodeController.text.trim()) &&
        _stateController.text.trim().isNotEmpty &&
        _cityController.text.trim().isNotEmpty &&
        RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$')
            .hasMatch(_panController.text.trim().toUpperCase()) &&
        _aadhaarController.text.replaceAll(RegExp(r'\D'), '').length == 12 &&
        _gender != null &&
        !_isFetchingPincode &&
        !_isSubmitting;
  }

  @override
  void initState() {
    super.initState();
    _loadLoanType();
  }

  Future<void> _loadLoanType() async {
    final prefs = await SharedPreferences.getInstance();
    final loanType = prefs.getString('loanType');
    if (!mounted || loanType == null || loanType.isEmpty) return;
    setState(() {
      _loanType = loanType;
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _pincodeController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _panController.dispose();
    _aadhaarController.dispose();
    super.dispose();
  }

  double w(BuildContext context, double value) =>
      AppDimensions.width(context, value);

  double h(BuildContext context, double value) =>
      AppDimensions.height(context, value);

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email address is required';
    }

    final emailRegex = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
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
            if (!mounted) return;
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

  String? _panValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'PAN number is required';
    }

    if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$')
        .hasMatch(value.trim().toUpperCase())) {
      return 'Enter a valid PAN number';
    }

    return null;
  }

  String? _aadhaarValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Aadhaar number is required';
    }

    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length != 12) {
      return 'Enter a valid 12-digit Aadhaar number';
    }

    return null;
  }

  Widget _iconBox(IconData icon, {double size = 44, double iconSize = 23}) {
    return Container(
      height: w(context, size),
      width: w(context, size),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(w(context, 12)),
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: w(context, iconSize),
        color: AppColors.blueChinta,
      ),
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
              Text(title, style: PersonalDetailsStyles.sectionTitle(context)),
              SizedBox(height: h(context, 3)),
              Text(
                subtitle,
                style: PersonalDetailsStyles.text(
                  context,
                  size: 12,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(context, 10)),
      decoration: PersonalDetailsStyles.cardDecoration(context),
      child: child,
    );
  }

  Widget _genderDropdown() {
    return AppDropdownFormField<String>(
      label: 'Gender',
      hint: 'Select Gender',
      value: _gender,
      prefixIcon: const Icon(
        Icons.people_alt_outlined,
        color: AppColors.blueChinta,
      ),
      items: const [
        DropdownMenuItem(value: 'Male', child: Text('Male')),
        DropdownMenuItem(value: 'Female', child: Text('Female')),
      ],
      onChanged: (value) => setState(() => _gender = value),
      validator: (value) => value == null ? 'Please select gender' : null,
    );
  }

  Widget _stateField() {
    return AppTextFormField(
      label: 'State',
      hint: 'Enter state',
      controller: _stateController,
      icon: Icons.map_outlined,
      readOnly: !_allowManualLocation,
      validator: _requiredValidator,
    );
  }

  Widget _cityField() {
    return AppTextFormField(
      label: 'City',
      hint: 'Enter city',
      controller: _cityController,
      icon: Icons.location_city_outlined,
      readOnly: !_allowManualLocation,
      validator: _requiredValidator,
    );
  }

  Widget _selectedLoanCard() {
    return SelectedLoanCard(isLapLoan: _isLapLoan);
  }

  Widget _panCheckChip() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: w(context, 2),
        vertical: h(context, 0),
      ),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(w(context, 8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.shield_outlined,
            size: 10,
            color: AppColors.blueChinta,
          ),
          SizedBox(width: w(context, 2)),
          Text(
            _panChecked ? 'Checked' : 'Instant Check',
            style: PersonalDetailsStyles.text(
              context,
              size: 10,
              weight: FontWeight.w600,
              color: AppColors.blueChinta,
            ).copyWith(height: 1.0),
          ),
        ],
      ),
    );
  }

  Widget _privacyNote() {
    return Container(
      padding: EdgeInsets.all(w(context, 15)),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(w(context, 14)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.verified_user_outlined,
            color: AppColors.blueChinta,
            size: 21,
          ),
          SizedBox(width: w(context, 10)),
          Expanded(
            child: Text(
              'Your data is encrypted end-to-end. Chintamani Finlease will never share your personal information without explicit consent.',
              style: PersonalDetailsStyles.text(
                context,
                size: 12,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _securityFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.lock_outline_rounded,
          size: 14,
          color: AppColors.blueChinta,
        ),
        SizedBox(width: w(context, 5)),
        Text(
          '256-bit Bank-grade Encryption',
          style: PersonalDetailsStyles.text(
            context,
            size: 10,
            color: AppColors.secondaryText,
          ),
        ),
        SizedBox(width: w(context, 8)),
        Text(
          '•',
          style: PersonalDetailsStyles.text(
            context,
            size: 10,
            color: AppColors.secondaryText,
          ),
        ),
        SizedBox(width: w(context, 8)),
        Flexible(
          child: Text(
            'RBI Registered NBFC Partner',
            style: PersonalDetailsStyles.text(
              context,
              size: 10,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _continue() async {
    // Validate the form and prevent multiple submissions
    if (!(_formKey.currentState?.validate() ?? false) || _isSubmitting) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      // Get the saved phone number from SharedPreferences
      final preferences = await SharedPreferences.getInstance();
      final phone = preferences.getString('phoneNo') ?? '';

      // Check whether phone number is available
      if (phone.isEmpty) {
        throw ApiException(
          'Phone number is missing. Please verify your number.',
        );
      }

      // Prepare personal details request payload
      final Map<String, dynamic> requestData = {
        'phone': phone,
        'loan_type': _loanType,
        'fname': _firstNameController.text.trim(),
        'lname': _lastNameController.text.trim(),
        'email': _emailController.text.trim(),
        'gender': _gender ?? '',
        'city': _cityController.text.trim(),
        'pan_number': _panController.text.trim().toUpperCase(),
        'adhar_number': _aadhaarController.text.replaceAll(RegExp(r'\D'), ''),
        'pin_code': _pincodeController.text.trim(),
        'local_address': _addressController.text.trim(),
        'address_state': _stateController.text.trim(),
      };

      // Print the complete request payload in the console
      debugPrint('RRRR========== PERSONAL DETAILS REQUEST ==========');
      requestData.forEach((key, value) {
        debugPrint('$key: $value');
      });
      debugPrint('QQQQQ==============================================');

      // Submit personal details to the API
      await _loanRepository.submitPersonalDetails(requestData);

      // Check whether the widget is still mounted
      if (!mounted) return;

      // // Execute callback if provided
      if (widget.onContinue != null) {
        widget.onContinue!.call();
        return;
      }

      // Navigate to company details screen
      Navigator.pushNamed(context, AppRoutes.companyDetails);
    } catch (error) {
      // Display error message if API request fails
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      // Reset loading state after submission
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _isLapLoan ? 'Tell us about yourself' : 'Tell us about yourself',
          style: PersonalDetailsStyles.text(
            context,
            size: 20,
            weight: FontWeight.w700,
            color: AppColors.darkText,
          ),
        ),
        SizedBox(height: h(context, 2)),
        Text(
          _isLapLoan
              ? 'Please provide your personal details to continue your Loan Against Property application.'
              : 'Please provide your personal details to continue your Personal Loan application.',
          style: PersonalDetailsStyles.body(context),
        ),
      ],
    );
  }

  Widget _personalInformationCard() {
    return _sectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            icon: Icons.person_outline_rounded,
            title: 'Personal Information',
            subtitle: 'As per your official documents',
          ),
          SizedBox(height: h(context, 15)),
          AppTextFormField(
            label: 'First Name',
            hint: 'Enter first name',
            controller: _firstNameController,
            icon: Icons.person_outline,
            textCapitalization: TextCapitalization.words,
            validator: _requiredValidator,
          ),
          SizedBox(height: h(context, 10)),
          AppTextFormField(
            label: 'Last Name',
            hint: 'Enter last name',
            controller: _lastNameController,
            icon: Icons.person_outline,
            textCapitalization: TextCapitalization.words,
            validator: _requiredValidator,
          ),
          SizedBox(height: h(context, 10)),
          AppTextFormField(
            label: 'Email Address',
            hint: 'Enter email address',
            controller: _emailController,
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            validator: _emailValidator,
          ),
          SizedBox(height: h(context, 10)),
          _genderDropdown(),
        ],
      ),
    );
  }

  Widget _addressInformationCard() {
    return _sectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            icon: Icons.location_on_outlined,
            title: 'Address Information',
            subtitle: 'Where do you currently live?',
          ),
          SizedBox(height: h(context, 20)),
          AppTextFormField(
            label: 'Address',
            hint: 'Enter your address',
            controller: _addressController,
            icon: Icons.home_outlined,
            textCapitalization: TextCapitalization.sentences,
            validator: _requiredValidator,
          ),
          SizedBox(height: h(context, 10)),
          AppTextFormField(
            label: 'Pincode',
            hint: 'Enter 6-digit pincode',
            controller: _pincodeController,
            icon: Icons.pin_drop_outlined,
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
          SizedBox(height: h(context, 10)),
          _stateField(),
          SizedBox(height: h(context, 10)),
          _cityField(),
        ],
      ),
    );
  }

  Widget _identityInformationCard() {
    return _sectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            icon: Icons.badge_outlined,
            title: 'Identity Information',
            subtitle: 'For quick verification',
          ),
          SizedBox(height: h(context, 20)),
          AppTextFormField(
            label: 'PAN Number',
            hint: 'Enter PAN number',
            controller: _panController,
            icon: Icons.credit_card_outlined,
            textCapitalization: TextCapitalization.characters,
            maxLength: 10,
            validator: _panValidator,
            onChanged: (_) {
              if (_panChecked) {
                setState(() => _panChecked = false);
              }
            },
            keyboardTypeBuilder: (value) {
              return value.length >= 5 && value.length < 9
                  ? TextInputType.number
                  : TextInputType.text;
            },

            suffixIcon: Padding(
              padding: EdgeInsets.only(right: w(context, 8)),
              child: _panCheckChip(),
            ),
          ),
          SizedBox(height: h(context, 16)),
          AppTextFormField(
            label: 'Aadhaar Number',
            hint: 'Enter Aadhaar number',
            controller: _aadhaarController,
            icon: Icons.fingerprint_outlined,
            keyboardType: TextInputType.number,
            maxLength: 12,
            obscureText: !_showAadhaar,
            validator: _aadhaarValidator,
            suffixIcon: IconButton(
              onPressed: () => setState(() => _showAadhaar = !_showAadhaar),
              icon: Icon(
                _showAadhaar
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.secondaryText,
              ),
            ),
          ),
        ],
      ),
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
            onPressed: _canContinue ? _continue : null,
            isLoading: _isSubmitting,
            fontSize: 18,
            minimumHeight: 50,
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
          'Personal Details',
          style: PersonalDetailsStyles.appBarTitle(context),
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
                      _buildTitle(),
                      SizedBox(height: h(context, 22)),
                      _selectedLoanCard(),
                      SizedBox(height: h(context, 20)),
                      _personalInformationCard(),
                      SizedBox(height: h(context, 16)),
                      _addressInformationCard(),
                      SizedBox(height: h(context, 16)),
                      _identityInformationCard(),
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
