import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_field_label.dart';
import '../basic_details_styles.dart';
import 'basic_details_header_widgets.dart';

class ResidenceInformationCard extends StatelessWidget {
  const ResidenceInformationCard({
    super.key,
    required this.houseOwnership,
    required this.addressDuration,
    required this.onHouseOwnershipChanged,
    required this.onAddressDurationChanged,
  });

  final String houseOwnership;
  final String addressDuration;
  final ValueChanged<String> onHouseOwnershipChanged;
  final ValueChanged<String> onAddressDurationChanged;

  static const _ownershipOptions = [
    _OwnershipOption(label: 'Owned', icon: Icons.home_work_outlined),
    _OwnershipOption(label: 'Rented', icon: Icons.vpn_key_outlined),
    _OwnershipOption(label: 'Gov', icon: Icons.account_balance_outlined),
  ];

  static const _durationOptions = ['< 1 Yr', '2 Yrs', '3 Yrs', '5+ Yrs'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: BasicDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BasicDetailsSectionHeader(
            icon: Icons.location_on_outlined,
            title: 'Residence Information',
            subtitle: 'Current living arrangement & stability',
          ),
          SizedBox(height: AppDimensions.height(context, 16)),
          const AppFieldLabel(
            label: 'House Ownership Type',
            isRequired: false,
          ),
          SizedBox(height: AppDimensions.height(context, 9)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 4)),
            decoration: BasicDetailsStyles.segmentedContainerDecoration(
              context,
            ),
            child: Row(
              children: _ownershipOptions.map((option) {
                final isSelected = houseOwnership == option.label;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => onHouseOwnershipChanged(option.label),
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
                            option.icon,
                            size: AppDimensions.width(context, 18),
                            color: isSelected
                                ? AppColors.white
                                : AppColors.secondaryText,
                          ),
                          SizedBox(width: AppDimensions.width(context, 8)),
                          Text(
                            option.label,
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
                addressDuration == '3 Yrs' ? '3 Years' : addressDuration,
                style: BasicDetailsStyles.stepPercentText(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 9)),
          Row(
            children: _durationOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final duration = entry.value;
              final isSelected = addressDuration == duration;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < _durationOptions.length - 1
                        ? AppDimensions.width(context, 8)
                        : 0,
                  ),
                  child: GestureDetector(
                    onTap: () => onAddressDurationChanged(duration),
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
}

class _OwnershipOption {
  const _OwnershipOption({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
