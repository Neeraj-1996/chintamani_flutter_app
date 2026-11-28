import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import 'personal_details_styles.dart';

class PersonalDetailsField extends StatelessWidget {
  const PersonalDetailsField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.icon,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.validator,
    this.maxLength,
    this.obscureText = false,
    this.suffixIcon,
    this.onChanged,
    this.readOnly = false,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final IconData? icon;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final String? Function(String?)? validator;
  final int? maxLength;
  final bool obscureText;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: PersonalDetailsStyles.label(context),
            children: [
              TextSpan(text: label),
              const TextSpan(
                text: ' *',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: PersonalDetailsStyles.h(context, 9)),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          obscureText: obscureText,
          maxLength: maxLength,
          readOnly: readOnly,
          onChanged: onChanged,
          validator: validator,
          style: PersonalDetailsStyles.text(
            context,
            size: 16,
            color: AppColors.darkText,
          ),
          decoration: PersonalDetailsStyles.input(
            context,
            hint: hint,
            prefixIcon: icon == null
                ? null
                : Icon(icon, color: AppColors.secondaryText, size: 21),
            suffixIcon: suffixIcon,
          ).copyWith(counterText: ''),
        ),
      ],
    );
  }
}
