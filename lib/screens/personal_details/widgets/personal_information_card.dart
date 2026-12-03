import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_field_label.dart';
import '../../../core/widgets/app_text_form_field.dart';
import 'personal_details_shared_widgets.dart';

class PersonalInformationCard extends StatelessWidget {
  const PersonalInformationCard({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.gender,
    required this.onGenderChanged,
    required this.requiredValidator,
    required this.emailValidator,
  });

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final String? gender;
  final ValueChanged<String?> onGenderChanged;
  final String? Function(String?) requiredValidator;
  final String? Function(String?) emailValidator;

  @override
  Widget build(BuildContext context) {
    double h(double value) => AppDimensions.height(context, value);

    return PersonalDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PersonalDetailsSectionHeader(
            icon: Icons.person_outline_rounded,
            title: 'Personal Information',
            subtitle: 'As per your official documents',
          ),
          SizedBox(height: h(15)),
          AppTextFormField(
            label: 'First Name',
            hint: 'Enter first name',
            controller: firstNameController,
            icon: Icons.person_outline,
            textCapitalization: TextCapitalization.words,
            validator: requiredValidator,
          ),
          SizedBox(height: h(10)),
          AppTextFormField(
            label: 'Last Name',
            hint: 'Enter last name',
            controller: lastNameController,
            icon: Icons.person_outline,
            textCapitalization: TextCapitalization.words,
            validator: requiredValidator,
          ),
          SizedBox(height: h(10)),
          AppTextFormField(
            label: 'Email Address',
            hint: 'Enter email address',
            controller: emailController,
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            validator: emailValidator,
          ),
          SizedBox(height: h(10)),
          FormField<String>(
            initialValue: gender,
            validator: (value) => value == null ? 'Please select gender' : null,
            builder: (field) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppFieldLabel(label: 'Gender'),
                  SizedBox(height: h(9)),
                  Row(
                    children: [
                      _GenderOption(
                        label: 'Male',
                        isSelected: field.value == 'Male',
                        onTap: () {
                          field.didChange('Male');
                          onGenderChanged('Male');
                        },
                      ),
                      SizedBox(width: AppDimensions.width(context, 10)),
                      _GenderOption(
                        label: 'Female',
                        isSelected: field.value == 'Female',
                        onTap: () {
                          field.didChange('Female');
                          onGenderChanged('Female');
                        },
                      ),
                    ],
                  ),
                  if (field.hasError) ...[
                    SizedBox(height: h(6)),
                    Text(
                      field.errorText!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: AppDimensions.fontSize(context, 12),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _GenderOption extends StatelessWidget {
  const _GenderOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: isSelected ? AppColors.blueChinta : AppColors.white,
          foregroundColor: isSelected ? AppColors.white : AppColors.darkText,
          side: BorderSide(
            color: isSelected ? AppColors.blueChinta : AppColors.borderColor,
            width: 1.2,
          ),
          padding: EdgeInsets.symmetric(
            vertical: AppDimensions.height(context, 14),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppDimensions.width(context, 13),
            ),
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
