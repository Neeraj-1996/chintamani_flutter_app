import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_text_form_field.dart';
import 'personal_details_shared_widgets.dart';

class AddressInformationCard extends StatelessWidget {
  const AddressInformationCard({
    super.key,
    required this.addressController,
    required this.pincodeController,
    required this.stateController,
    required this.cityController,
    required this.isFetchingPincode,
    required this.allowManualLocation,
    required this.requiredValidator,
    required this.pincodeValidator,
    required this.onPincodeChanged,
  });

  final TextEditingController addressController;
  final TextEditingController pincodeController;
  final TextEditingController stateController;
  final TextEditingController cityController;
  final bool isFetchingPincode;
  final bool allowManualLocation;
  final String? Function(String?) requiredValidator;
  final String? Function(String?) pincodeValidator;
  final ValueChanged<String> onPincodeChanged;

  @override
  Widget build(BuildContext context) {
    double h(double value) => AppDimensions.height(context, value);

    return PersonalDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PersonalDetailsSectionHeader(
            icon: Icons.location_on_outlined,
            title: 'Address Information',
            subtitle: 'Where do you currently live?',
          ),
          SizedBox(height: h(20)),
          AppTextFormField(
            label: 'Address',
            hint: 'Enter your address',
            controller: addressController,
            icon: Icons.home_outlined,
            textCapitalization: TextCapitalization.sentences,
            validator: requiredValidator,
          ),
          SizedBox(height: h(10)),
          AppTextFormField(
            label: 'Pincode',
            hint: 'Enter 6-digit pincode',
            controller: pincodeController,
            icon: Icons.pin_drop_outlined,
            keyboardType: TextInputType.number,
            maxLength: 6,
            onChanged: onPincodeChanged,
            suffixIcon: isFetchingPincode
                ? const Padding(
                    padding: EdgeInsets.all(14),
                    child: SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
            validator: pincodeValidator,
          ),
          SizedBox(height: h(10)),
          AppTextFormField(
            label: 'State',
            hint: 'Enter state',
            controller: stateController,
            icon: Icons.map_outlined,
            readOnly: !allowManualLocation,
            validator: requiredValidator,
          ),
          SizedBox(height: h(10)),
          AppTextFormField(
            label: 'City',
            hint: 'Enter city',
            controller: cityController,
            icon: Icons.location_city_outlined,
            readOnly: !allowManualLocation,
            validator: requiredValidator,
          ),
        ],
      ),
    );
  }
}
