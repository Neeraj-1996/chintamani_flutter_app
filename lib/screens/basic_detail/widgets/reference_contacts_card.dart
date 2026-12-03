import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../basic_details_styles.dart';
import 'basic_details_header_widgets.dart';

class ReferenceContactsCard extends StatelessWidget {
  const ReferenceContactsCard({
    super.key,
    required this.referenceOneNameController,
    required this.referenceOnePhoneController,
    required this.referenceTwoNameController,
    required this.referenceTwoPhoneController,
    required this.onPickContact,
  });

  final TextEditingController referenceOneNameController;
  final TextEditingController referenceOnePhoneController;
  final TextEditingController referenceTwoNameController;
  final TextEditingController referenceTwoPhoneController;
  final VoidCallback onPickContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: BasicDetailsSectionHeader(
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
          _ReferenceBlock(
            title: 'Reference 1 • Family / Relative',
            nameController: referenceOneNameController,
            phoneController: referenceOnePhoneController,
            onPickContact: onPickContact,
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          _ReferenceBlock(
            title: 'Reference 2 • Colleague / Friend',
            nameController: referenceTwoNameController,
            phoneController: referenceTwoPhoneController,
            onPickContact: onPickContact,
          ),
        ],
      ),
    );
  }
}

class _ReferenceBlock extends StatelessWidget {
  const _ReferenceBlock({
    required this.title,
    required this.nameController,
    required this.phoneController,
    required this.onPickContact,
  });

  final String title;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final VoidCallback onPickContact;

  @override
  Widget build(BuildContext context) {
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
                child: _CompactInlineField(
                  controller: nameController,
                  hint: 'Enter name',
                  keyboardType: TextInputType.name,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Expanded(
                child: _CompactInlineField(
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
}

class _CompactInlineField extends StatelessWidget {
  const _CompactInlineField({
    required this.controller,
    required this.hint,
    required this.keyboardType,
    this.maxLength,
  });

  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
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
      validator: (value) {
        final text = value?.trim() ?? '';
        if (text.isEmpty) return 'Required';
        if (maxLength != null && text.length != maxLength) {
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
}
