import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../personal_details_styles.dart';
import 'personal_details_shared_widgets.dart';

class IdentityInformationCard extends StatelessWidget {
  const IdentityInformationCard({
    super.key,
    required this.panController,
    required this.aadhaarController,
    required this.showAadhaar,
    required this.panChecked,
    required this.onToggleAadhaar,
    required this.onPanChanged,
    required this.panValidator,
    required this.aadhaarValidator,
  });

  final TextEditingController panController;
  final TextEditingController aadhaarController;
  final bool showAadhaar;
  final bool panChecked;
  final VoidCallback onToggleAadhaar;
  final ValueChanged<String> onPanChanged;
  final String? Function(String?) panValidator;
  final String? Function(String?) aadhaarValidator;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return PersonalDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PersonalDetailsSectionHeader(
            icon: Icons.badge_outlined,
            title: 'Identity Information',
            subtitle: 'For quick verification',
          ),
          SizedBox(height: h(20)),
          AppTextFormField(
            label: 'PAN Number',
            hint: 'Enter PAN number',
            controller: panController,
            icon: Icons.credit_card_outlined,
            textCapitalization: TextCapitalization.characters,
            maxLength: 10,
            validator: panValidator,
            onChanged: onPanChanged,
            keyboardTypeBuilder: (value) {
              return value.length >= 5 && value.length < 9
                  ? TextInputType.number
                  : TextInputType.text;
            },
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: w(8)),
              child: _PanCheckChip(isChecked: panChecked),
            ),
          ),
          SizedBox(height: h(16)),
          AppTextFormField(
            label: 'Aadhaar Number',
            hint: 'Enter Aadhaar number',
            controller: aadhaarController,
            icon: Icons.fingerprint_outlined,
            keyboardType: TextInputType.number,
            maxLength: 12,
            obscureText: !showAadhaar,
            validator: aadhaarValidator,
            suffixIcon: IconButton(
              onPressed: onToggleAadhaar,
              icon: Icon(
                showAadhaar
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
}

class _PanCheckChip extends StatelessWidget {
  const _PanCheckChip({required this.isChecked});

  final bool isChecked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 2),
        vertical: AppDimensions.height(context, 0),
      ),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.shield_outlined,
            size: 10,
            color: AppColors.blueChinta,
          ),
          SizedBox(width: AppDimensions.width(context, 2)),
          Text(
            isChecked ? 'Checked' : 'Instant Check',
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
}
