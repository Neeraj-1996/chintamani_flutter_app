import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/loan_repository.dart';
import 'widgets/basic_details_bottom_bar.dart';
import 'widgets/basic_details_header_widgets.dart';
import 'widgets/personal_information_card.dart';
import 'widgets/reference_contacts_card.dart';
import 'widgets/residence_information_card.dart';

class BasicDetailsScreen extends StatefulWidget {
  const BasicDetailsScreen({super.key});

  @override
  State<BasicDetailsScreen> createState() => _BasicDetailsScreenState();
}

class _BasicDetailsScreenState extends State<BasicDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loanRepository = LoanRepository();

  final _dobController = TextEditingController();
  final _altPhoneController = TextEditingController();
  final _spouseNameController = TextEditingController();
  final _spousePhoneController = TextEditingController();
  final _spouseOccupationController = TextEditingController();
  final _ref1NameController = TextEditingController();
  final _ref1PhoneController = TextEditingController();
  final _ref2NameController = TextEditingController();
  final _ref2PhoneController = TextEditingController();

  String _maritalStatus = 'Married';
  String _houseOwnership = 'Owned';
  String _addressDuration = '3 Yrs';
  int? _calculatedAge;
  DateTime? _dateOfBirth;
  bool _isSubmitting = false;

  bool get _canContinue {
    final altPhone = _altPhoneController.text.replaceAll(RegExp(r'\D'), '');
    final spouseName = _spouseNameController.text.trim();
    return _dobController.text.trim().isNotEmpty &&
        (_calculatedAge ?? 0) >= 18 &&
        altPhone.length == 10 &&
        (_maritalStatus != 'Married' || spouseName.isNotEmpty) &&
        _ref1NameController.text.trim().isNotEmpty &&
        _ref1PhoneController.text.trim().isNotEmpty &&
        _ref2NameController.text.trim().isNotEmpty &&
        _ref2PhoneController.text.trim().isNotEmpty;
  }

  @override
  void dispose() {
    _dobController.dispose();
    _altPhoneController.dispose();
    _spouseNameController.dispose();
    _spousePhoneController.dispose();
    _spouseOccupationController.dispose();
    _ref1NameController.dispose();
    _ref1PhoneController.dispose();
    _ref2NameController.dispose();
    _ref2PhoneController.dispose();
    super.dispose();
  }

  Future<void> _selectDateOfBirth() async {
    final now = DateTime.now();
    final initialDate = DateTime(now.year - 25, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1950),
      lastDate: DateTime(now.year - 18, now.month, now.day),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.blueChinta,
              onPrimary: AppColors.white,
              onSurface: AppColors.darkText,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      int age = now.year - picked.year;
      if (now.month < picked.month ||
          (now.month == picked.month && now.day < picked.day)) {
        age--;
      }

      setState(() {
        _dateOfBirth = picked;
        _dobController.text =
            '${picked.day.toString().padLeft(2, '0')} / ${picked.month.toString().padLeft(2, '0')} / ${picked.year}';
        _calculatedAge = age;
      });
    }
  }

  String _formatDateOfBirth(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  Future<void> _onContinue() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isSubmitting) {
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final dob = _dateOfBirth;
      if (dob == null) {
        throw ApiException('Please select your date of birth.');
      }

      await _loanRepository.submitBasicDetails({
        'ref1_name': _ref1NameController.text.trim(),
        'ref2_name': _ref2NameController.text.trim(),
        'ref1_phone': _ref1PhoneController.text.replaceAll(RegExp(r'\D'), ''),
        'ref2_phone': _ref2PhoneController.text.replaceAll(RegExp(r'\D'), ''),
        'dob': _formatDateOfBirth(dob),
        'house_type': _houseOwnership,
        'staying_years': _addressDuration,
        'alterner_phone': _altPhoneController.text.replaceAll(
          RegExp(r'\D'),
          '',
        ),
        'marital_status': _maritalStatus,
        'spouse_name': _spouseNameController.text.trim(),
        'spouse_phone': _spousePhoneController.text.replaceAll(
          RegExp(r'\D'),
          '',
        ),
        'spouse_occupation': _spouseOccupationController.text.trim(),
      });

      if (!mounted) return;
      Navigator.pushNamed(context, AppRoutes.kycVerification);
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
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: const BasicDetailsAppBar(),
      body: Form(
        key: _formKey,
        onChanged: () => setState(() {}),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 16),
            vertical: AppDimensions.height(context, 14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const BasicDetailsProgressCard(),
              SizedBox(height: AppDimensions.height(context, 14)),
              const BasicDetailsIdentityBanner(),
              SizedBox(height: AppDimensions.height(context, 16)),
              PersonalInformationCard(
                dateOfBirthController: _dobController,
                alternativePhoneController: _altPhoneController,
                spouseNameController: _spouseNameController,
                spousePhoneController: _spousePhoneController,
                spouseOccupationController: _spouseOccupationController,
                calculatedAge: _calculatedAge,
                maritalStatus: _maritalStatus,
                onSelectDateOfBirth: _selectDateOfBirth,
                onMaritalStatusChanged: (status) {
                  setState(() => _maritalStatus = status);
                },
              ),
              SizedBox(height: AppDimensions.height(context, 16)),
              ResidenceInformationCard(
                houseOwnership: _houseOwnership,
                addressDuration: _addressDuration,
                onHouseOwnershipChanged: (ownership) {
                  setState(() => _houseOwnership = ownership);
                },
                onAddressDurationChanged: (duration) {
                  setState(() => _addressDuration = duration);
                },
              ),
              SizedBox(height: AppDimensions.height(context, 16)),
              ReferenceContactsCard(
                referenceOneNameController: _ref1NameController,
                referenceOnePhoneController: _ref1PhoneController,
                referenceTwoNameController: _ref2NameController,
                referenceTwoPhoneController: _ref2PhoneController,
                onPickContact: () {},
              ),
              SizedBox(height: AppDimensions.height(context, 20)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BasicDetailsBottomBar(
        isEnabled: _canContinue,
        isSubmitting: _isSubmitting,
        onContinue: _onContinue,
      ),
    );
  }
}
