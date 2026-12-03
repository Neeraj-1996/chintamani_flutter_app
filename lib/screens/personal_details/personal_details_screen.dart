import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/loan_repository.dart';
import 'widgets/address_information_card.dart';
import 'widgets/identity_information_card.dart';
import 'widgets/personal_details_bottom_bar.dart';
import 'widgets/personal_details_shared_widgets.dart';
import 'widgets/personal_information_card.dart';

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

  Future<void> _continue() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isSubmitting) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final phoneNumber = prefs.getString('phoneNo')?.trim();
      if (phoneNumber == null || phoneNumber.isEmpty) {
        throw ApiException('Phone number is missing. Please sign in again.');
      }

      final Map<String, dynamic> requestData = {
        'phone': phoneNumber,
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

      debugPrint('RRRR========== PERSONAL DETAILS REQUEST ==========');
      requestData.forEach((key, value) {
        debugPrint('$key: ${key == 'phone' ? '<redacted>' : value}');
      });
      debugPrint('QQQQQ==============================================');

      await _loanRepository.submitPersonalDetails(requestData);

      if (!mounted) return;

      if (widget.onContinue != null) {
        widget.onContinue!.call();
        return;
      }

      Navigator.pushNamed(context, AppRoutes.companyDetails);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: const PersonalDetailsAppBar(),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  w(24),
                  h(8),
                  w(24),
                  h(24),
                ),
                child: Form(
                  key: _formKey,
                  onChanged: () => setState(() {}),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      PersonalDetailsLoanIntro(isLapLoan: _isLapLoan),
                      SizedBox(height: h(20)),
                      PersonalInformationCard(
                        firstNameController: _firstNameController,
                        lastNameController: _lastNameController,
                        emailController: _emailController,
                        gender: _gender,
                        onGenderChanged: (value) {
                          setState(() => _gender = value);
                        },
                        requiredValidator: _requiredValidator,
                        emailValidator: _emailValidator,
                      ),
                      SizedBox(height: h(16)),
                      AddressInformationCard(
                        addressController: _addressController,
                        pincodeController: _pincodeController,
                        stateController: _stateController,
                        cityController: _cityController,
                        isFetchingPincode: _isFetchingPincode,
                        allowManualLocation: _allowManualLocation,
                        requiredValidator: _requiredValidator,
                        pincodeValidator: _pincodeValidator,
                        onPincodeChanged: _onPincodeChanged,
                      ),
                      SizedBox(height: h(16)),
                      IdentityInformationCard(
                        panController: _panController,
                        aadhaarController: _aadhaarController,
                        showAadhaar: _showAadhaar,
                        panChecked: _panChecked,
                        onToggleAadhaar: () {
                          setState(() => _showAadhaar = !_showAadhaar);
                        },
                        onPanChanged: (_) {
                          if (_panChecked) {
                            setState(() => _panChecked = false);
                          }
                        },
                        panValidator: _panValidator,
                        aadhaarValidator: _aadhaarValidator,
                      ),
                      SizedBox(height: h(22)),
                      const PersonalDetailsPrivacyNotice(),
                      SizedBox(height: h(20)),
                    ],
                  ),
                ),
              ),
            ),
            PersonalDetailsBottomBar(
              isEnabled: _canContinue,
              isLoading: _isSubmitting,
              onContinue: _continue,
            ),
          ],
        ),
      ),
    );
  }
}
