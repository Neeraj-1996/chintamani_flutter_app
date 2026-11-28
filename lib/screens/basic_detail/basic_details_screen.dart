import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/widgets/app_field_label.dart';
import '../../core/widgets/app_text_form_field.dart';
import '../review_model/loan_journey_app_bar.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/loan_repository.dart';
import 'basic_details_styles.dart';

class BasicDetailsScreen extends StatefulWidget {
  const BasicDetailsScreen({super.key});

  @override
  State<BasicDetailsScreen> createState() => _BasicDetailsScreenState();
}

class _BasicDetailsScreenState extends State<BasicDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loanRepository = LoanRepository();

  // Personal Info Controllers (Empty so only placeholders show initially)
  final _dobController = TextEditingController();
  final _altPhoneController = TextEditingController();

  // Spouse Controllers
  final _spouseNameController = TextEditingController();
  final _spousePhoneController = TextEditingController();
  final _spouseOccupationController = TextEditingController();

  // Reference Contacts Controllers
  final _ref1NameController = TextEditingController();
  final _ref1PhoneController = TextEditingController();
  final _ref2NameController = TextEditingController();
  final _ref2PhoneController = TextEditingController();

  // Selection States (Only 2 options each)
  String _maritalStatus = 'Married'; // 'Single' | 'Married'
  String _houseOwnership = 'Owned'; // 'Owned' | 'Rented'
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
      final preferences = await SharedPreferences.getInstance();
      final phone = preferences.getString('phoneNo') ?? '';
      if (phone.isEmpty) {
        throw ApiException(
          'Phone number is missing. Please verify your number.',
        );
      }

      final dob = _dateOfBirth;
      if (dob == null) {
        throw ApiException('Please select your date of birth.');
      }

      await _loanRepository.submitBasicDetails({
        'phone': phone,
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
      appBar: _buildAppBar(context),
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
              _buildStepProgressCard(context),
              SizedBox(height: AppDimensions.height(context, 14)),
              _buildIdentityCheckBanner(context),
              SizedBox(height: AppDimensions.height(context, 16)),
              _buildPersonalInformationCard(context),
              SizedBox(height: AppDimensions.height(context, 16)),
              _buildResidenceInformationCard(context),
              SizedBox(height: AppDimensions.height(context, 16)),
              _buildReferenceContactsCard(context),
              SizedBox(height: AppDimensions.height(context, 20)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomActionArea(context),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return LoanJourneyAppBar(
      title: Text(
        'Loan Application\nFlow',
        style: BasicDetailsStyles.appBarTitle(context),
      ),
      backIcon: Icons.arrow_back,
      backIconColor: AppColors.primaryText,
      backIconSize: AppDimensions.width(context, 22),
      actions: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 10),
            vertical: AppDimensions.height(context, 5),
          ),
          decoration: BasicDetailsStyles.pillBadgeDecoration(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 14),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 4)),
              Text(
                '256-Bit\nSSL',
                style: BasicDetailsStyles.sslBadgeText(context),
              ),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 10)),
        CircleAvatar(
          radius: AppDimensions.width(context, 16),
          backgroundColor: AppColors.blueChinta,
          child: Icon(
            Icons.person_outline,
            color: AppColors.white,
            size: AppDimensions.width(context, 18),
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 16)),
      ],
      showDivider: true,
    );
  }

  // ==================== STEP PROGRESS CARD ====================
  Widget _buildStepProgressCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('CHINTAMANI', style: BasicDetailsStyles.brandTitle(context)),
              SizedBox(width: AppDimensions.width(context, 8)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 7),
                  vertical: AppDimensions.height(context, 2),
                ),
                decoration: BasicDetailsStyles.tagBadgeDecoration(),
                child: Text(
                  'NBFC',
                  style: BasicDetailsStyles.nbfcTagText(context),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: BasicDetailsStyles.pillBadgeDecoration(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: AppDimensions.width(context, 12),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      'RBI Regd.',
                      style: BasicDetailsStyles.badgeLabelText(context),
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
              Text(
                'Step 4 of 6 • Basic Details',
                style: BasicDetailsStyles.stepLabelText(context),
              ),
              Text(
                '67% Completed',
                style: BasicDetailsStyles.stepPercentText(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: 4 / 6,
              minHeight: AppDimensions.height(context, 5),
              backgroundColor: AppColors.lightblue,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.blueChinta,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== IDENTITY CHECK BANNER ====================
  Widget _buildIdentityCheckBanner(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.bannerDecoration(context),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      size: AppDimensions.width(context, 14),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 5)),
                    Text(
                      'IDENTITY CHECK',
                      style: BasicDetailsStyles.bannerEyebrow(context),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.height(context, 6)),
                Text(
                  'Complete Your Profile',
                  style: BasicDetailsStyles.bannerHeading(context),
                ),
                SizedBox(height: AppDimensions.height(context, 6)),
                Text(
                  'Just a few structured points to fast-track your instant credit disbursement.',
                  style: BasicDetailsStyles.bannerSubtitle(context),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 12)),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: AppDimensions.width(context, 84),
                height: AppDimensions.width(context, 72),
                padding: EdgeInsets.all(AppDimensions.width(context, 10)),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.width(context, 14),
                  ),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 26),
                      height: AppDimensions.width(context, 34),
                      decoration: BoxDecoration(
                        color: AppColors.badgeBackground,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        Icons.person,
                        color: AppColors.blueChinta,
                        size: AppDimensions.width(context, 18),
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 5,
                            decoration: BoxDecoration(
                              color: AppColors.blueChinta,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            height: 4,
                            width: 24,
                            decoration: BoxDecoration(
                              color: AppColors.lightblue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            height: 4,
                            width: 18,
                            decoration: BoxDecoration(
                              color: AppColors.lightblue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: -4,
                bottom: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.blueChinta,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: AppColors.white,
                    size: AppDimensions.width(context, 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== 1. PERSONAL INFORMATION CARD ====================
  Widget _buildPersonalInformationCard(BuildContext context) {
    const maritalOptions = ['Single', 'Married'];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            icon: Icons.badge_outlined,
            title: 'Personal Information',
            subtitle: 'Legal records matching official IDs',
          ),
          SizedBox(height: AppDimensions.height(context, 16)),

          // Date of Birth
          GestureDetector(
            onTap: _selectDateOfBirth,
            child: AbsorbPointer(
              child: AppTextFormField(
                label: 'Date of Birth',
                hint: 'DD / MM / YYYY',
                controller: _dobController,
                readOnly: true,
                isRequired: false,
                suffixIcon: Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.primaryText,
                  size: AppDimensions.width(context, 18),
                ),
                validator: (val) => (val == null || val.isEmpty)
                    ? 'Select date of birth'
                    : null,
              ),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 6)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Must be 18+ years of age',
                style: BasicDetailsStyles.helperText(context),
              ),
              if (_calculatedAge != null && _calculatedAge! >= 18)
                Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: AppDimensions.width(context, 13),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      '$_calculatedAge Yrs (Eligible)',
                      style: BasicDetailsStyles.eligibleText(context),
                    ),
                  ],
                ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Alternative Phone Number
          AppTextFormField(
            label: 'Alternative Phone Number',
            hint: 'Enter 10-digit mobile number',
            controller: _altPhoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            isRequired: false,
            validator: (val) {
              final digits = (val ?? '').replaceAll(' ', '');
              if (digits.length != 10) {
                return 'Enter a valid 10-digit phone number';
              }
              return null;
            },
          ),
          SizedBox(height: AppDimensions.height(context, 5)),
          Text(
            'Used for secondary OTP verification & recovery',
            style: BasicDetailsStyles.helperText(context),
          ),
          SizedBox(height: AppDimensions.height(context, 16)),

          // Marital Status (Only Single & Married)
          const AppFieldLabel(label: 'Marital Status', isRequired: false),
          SizedBox(height: AppDimensions.height(context, 9)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 4)),
            decoration: BasicDetailsStyles.segmentedContainerDecoration(
              context,
            ),
            child: Row(
              children: maritalOptions.map((status) {
                final isSelected = _maritalStatus == status;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _maritalStatus = status),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: AppDimensions.height(context, 10),
                      ),
                      decoration: BasicDetailsStyles.segmentedItemDecoration(
                        context,
                        isSelected: isSelected,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        status,
                        style: BasicDetailsStyles.segmentedText(
                          context,
                          isSelected: isSelected,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Spouse Credentials (Shown when Married)
          if (_maritalStatus == 'Married') ...[
            SizedBox(height: AppDimensions.height(context, 14)),
            Container(
              padding: EdgeInsets.all(AppDimensions.width(context, 14)),
              decoration: BasicDetailsStyles.subCardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: AppDimensions.width(context, 15),
                        color: AppColors.primaryText,
                      ),
                      SizedBox(width: AppDimensions.width(context, 6)),
                      Text(
                        'Spouse Credentials',
                        style: BasicDetailsStyles.subCardHeader(context),
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.width(context, 8),
                          vertical: AppDimensions.height(context, 3),
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Text(
                          'Co-applicant Benefit',
                          style: BasicDetailsStyles.nbfcTagText(context),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.height(context, 12)),
                  AppTextFormField(
                    label: 'Spouse Full Name',
                    hint: 'Enter spouse full name',
                    controller: _spouseNameController,
                    textCapitalization: TextCapitalization.words,
                    isRequired: false,
                    validator: (val) =>
                        _maritalStatus == 'Married' &&
                            (val == null || val.trim().isEmpty)
                        ? 'Enter spouse name'
                        : null,
                  ),
                  SizedBox(height: AppDimensions.height(context, 10)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          label: 'Spouse Phone',
                          hint: 'Enter  number',
                          controller: _spousePhoneController,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          isRequired: false,
                        ),
                      ),
                      SizedBox(width: AppDimensions.width(context, 10)),
                      Expanded(
                        child: AppTextFormField(
                          label: 'Occupation',
                          hint: 'e.g. Salaried',
                          controller: _spouseOccupationController,
                          textCapitalization: TextCapitalization.words,
                          isRequired: false,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ==================== 2. RESIDENCE INFORMATION CARD ====================
  Widget _buildResidenceInformationCard(BuildContext context) {
    // Only Owned & Rented
    final ownershipOptions = [
      {'label': 'Owned', 'icon': Icons.home_work_outlined},
      {'label': 'Rented', 'icon': Icons.vpn_key_outlined},
    ];

    final durationOptions = ['< 1 Yr', '2 Yrs', '3 Yrs', '5+ Yrs'];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            icon: Icons.location_on_outlined,
            title: 'Residence Information',
            subtitle: 'Current living arrangement & stability',
          ),
          SizedBox(height: AppDimensions.height(context, 16)),

          const AppFieldLabel(label: 'House Ownership Type', isRequired: false),
          SizedBox(height: AppDimensions.height(context, 9)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 4)),
            decoration: BasicDetailsStyles.segmentedContainerDecoration(
              context,
            ),
            child: Row(
              children: ownershipOptions.map((item) {
                final label = item['label'] as String;
                final icon = item['icon'] as IconData;
                final isSelected = _houseOwnership == label;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _houseOwnership = label),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: AppDimensions.height(context, 11),
                        horizontal: AppDimensions.width(context, 6),
                      ),
                      decoration: BasicDetailsStyles.segmentedItemDecoration(
                        context,
                        isSelected: isSelected,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            icon,
                            size: AppDimensions.width(context, 18),
                            color: isSelected
                                ? AppColors.white
                                : AppColors.secondaryText,
                          ),
                          SizedBox(width: AppDimensions.width(context, 8)),
                          Text(
                            label,
                            style: BasicDetailsStyles.segmentedText(
                              context,
                              isSelected: isSelected,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 16)),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AppFieldLabel(
                label: 'Duration at Current Address',
                isRequired: false,
              ),
              Text(
                _addressDuration == '3 Yrs' ? '3 Years' : _addressDuration,
                style: BasicDetailsStyles.stepPercentText(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 9)),
          Row(
            children: durationOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final duration = entry.value;
              final isSelected = _addressDuration == duration;

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < durationOptions.length - 1
                        ? AppDimensions.width(context, 8)
                        : 0,
                  ),
                  child: GestureDetector(
                    onTap: () => setState(() => _addressDuration = duration),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: AppDimensions.height(context, 10),
                      ),
                      decoration: BasicDetailsStyles.durationChipDecoration(
                        context,
                        isSelected: isSelected,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        duration,
                        style: BasicDetailsStyles.chipText(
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
        ],
      ),
    );
  }

  // ==================== 3. REFERENCE CONTACTS CARD ====================
  Widget _buildReferenceContactsCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildSectionHeader(
                  context,
                  icon: Icons.contact_phone_outlined,
                  title: 'Reference Contacts',
                  subtitle: 'Immediate emergency or personal verifications',
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 5),
                ),
                decoration: BasicDetailsStyles.pillBadgeDecoration(context),
                child: Text(
                  '2\nRequired',
                  textAlign: TextAlign.center,
                  style: BasicDetailsStyles.badgeLabelText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 16)),
          _buildReferenceBlock(
            context,
            title: 'Reference 1 • Family / Relative',
            nameController: _ref1NameController,
            phoneController: _ref1PhoneController,
            onPickContact: () {},
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          _buildReferenceBlock(
            context,
            title: 'Reference 2 • Colleague / Friend',
            nameController: _ref2NameController,
            phoneController: _ref2PhoneController,
            onPickContact: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildReferenceBlock(
    BuildContext context, {
    required String title,
    required TextEditingController nameController,
    required TextEditingController phoneController,
    required VoidCallback onPickContact,
  }) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 12)),
      decoration: BasicDetailsStyles.subCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: BasicDetailsStyles.referenceHeader(context)),
              GestureDetector(
                onTap: onPickContact,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.contacts_outlined,
                      size: AppDimensions.width(context, 13),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      'Pick Contact',
                      style: BasicDetailsStyles.pickContactText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          Row(
            children: [
              Expanded(
                child: _buildCompactInlineField(
                  context,
                  controller: nameController,
                  hint: 'Enter name',
                  keyboardType: TextInputType.name,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Expanded(
                child: _buildCompactInlineField(
                  context,
                  controller: phoneController,
                  hint: 'Enter number',
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompactInlineField(
    BuildContext context, {
    required TextEditingController controller,
    required String hint,
    required TextInputType keyboardType,
    int? maxLength,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: maxLength == null
          ? null
          : [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(maxLength),
            ],
      style: BasicDetailsStyles.compactInputText(context),
      validator: (val) {
        final value = val?.trim() ?? '';
        if (value.isEmpty) return 'Required';
        if (maxLength != null && value.length != maxLength) {
          return 'Enter a valid $maxLength-digit number';
        }
        return null;
      },
      decoration: BasicDetailsStyles.compactInlineInputDecoration(
        context,
        hint: hint,
      ),
    );
  }

  // ==================== BOTTOM CTA & SSL FOOTER ====================
  Widget _buildBottomActionArea(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 12),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: BasicDetailsStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: _canContinue && !_isSubmitting ? _onContinue : null,
                style: BasicDetailsStyles.primaryButtonStyle(
                  context,
                  isEnabled: _canContinue && !_isSubmitting,
                ),
                child: _isSubmitting
                    ? SizedBox(
                        width: AppDimensions.width(context, 20),
                        height: AppDimensions.width(context, 20),
                        child: const CircularProgressIndicator(
                          color: AppColors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Continue to KYC',
                            style: BasicDetailsStyles.ctaButtonText(context),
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
            SizedBox(height: AppDimensions.height(context, 8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.lock_outline,
                  size: AppDimensions.width(context, 12),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Text(
                  'Encrypted 256-bit SSL • Data protected under IT Act 2000',
                  style: BasicDetailsStyles.helperText(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==================== SHARED HELPERS ====================
  Widget _buildSectionHeader(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: AppDimensions.width(context, 36),
          height: AppDimensions.width(context, 36),
          decoration: BasicDetailsStyles.sectionIconDecoration(context),
          child: Icon(
            icon,
            size: AppDimensions.width(context, 18),
            color: AppColors.blueChinta,
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: BasicDetailsStyles.sectionTitle(context)),
              SizedBox(height: AppDimensions.height(context, 2)),
              Text(
                subtitle,
                style: BasicDetailsStyles.sectionSubtitle(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
