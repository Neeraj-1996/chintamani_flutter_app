import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_field_label.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../basic_details_styles.dart';
import 'basic_details_header_widgets.dart';

class PersonalInformationCard extends StatelessWidget {
  const PersonalInformationCard({
    super.key,
    required this.dateOfBirthController,
    required this.alternativePhoneController,
    required this.spouseNameController,
    required this.spousePhoneController,
    required this.spouseOccupationController,
    required this.calculatedAge,
    required this.maritalStatus,
    required this.onSelectDateOfBirth,
    required this.onMaritalStatusChanged,
  });

  final TextEditingController dateOfBirthController;
  final TextEditingController alternativePhoneController;
  final TextEditingController spouseNameController;
  final TextEditingController spousePhoneController;
  final TextEditingController spouseOccupationController;
  final int? calculatedAge;
  final String maritalStatus;
  final VoidCallback onSelectDateOfBirth;
  final ValueChanged<String> onMaritalStatusChanged;

  @override
  Widget build(BuildContext context) {
    const maritalOptions = ['Single', 'Married'];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BasicDetailsSectionHeader(
            icon: Icons.badge_outlined,
            title: 'Personal Information',
            subtitle: 'Legal records matching official IDs',
          ),
          SizedBox(height: AppDimensions.height(context, 16)),
          GestureDetector(
            onTap: onSelectDateOfBirth,
            child: AbsorbPointer(
              child: AppTextFormField(
                label: 'Date of Birth',
                hint: 'DD / MM / YYYY',
                controller: dateOfBirthController,
                readOnly: true,
                isRequired: false,
                suffixIcon: Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.primaryText,
                  size: AppDimensions.width(context, 18),
                ),
                validator: (value) => (value == null || value.isEmpty)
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
              if (calculatedAge != null && calculatedAge! >= 18)
                Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: AppDimensions.width(context, 13),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      '$calculatedAge Yrs (Eligible)',
                      style: BasicDetailsStyles.eligibleText(context),
                    ),
                  ],
                ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          AppTextFormField(
            label: 'Alternative Phone Number',
            hint: 'Enter 10-digit mobile number',
            controller: alternativePhoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            isRequired: false,
            validator: (value) {
              final digits = (value ?? '').replaceAll(' ', '');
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
          const AppFieldLabel(label: 'Marital Status', isRequired: false),
          SizedBox(height: AppDimensions.height(context, 9)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 4)),
            decoration: BasicDetailsStyles.segmentedContainerDecoration(
              context,
            ),
            child: Row(
              children: maritalOptions.map((status) {
                final isSelected = maritalStatus == status;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => onMaritalStatusChanged(status),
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
          if (maritalStatus == 'Married') ...[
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
                    controller: spouseNameController,
                    textCapitalization: TextCapitalization.words,
                    isRequired: false,
                    validator: (value) =>
                        maritalStatus == 'Married' &&
                            (value == null || value.trim().isEmpty)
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
                          controller: spousePhoneController,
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
                          controller: spouseOccupationController,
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
}
