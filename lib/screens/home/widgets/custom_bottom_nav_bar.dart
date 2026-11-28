import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../home_styles.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    final navItems = [
      {'icon': Icons.account_balance_rounded, 'label': 'Home'},
      {'icon': Icons.description_outlined, 'label': 'E-Mandate'},
      {'icon': Icons.headset_mic_outlined, 'label': 'Support'},
      {'icon': Icons.person_outline, 'label': 'Profile'},
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: w(12), vertical: h(8)),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.borderColor, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(navItems.length, (index) {
            final item = navItems[index];
            final isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () => onItemSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: w(72),
                padding: EdgeInsets.symmetric(horizontal: w(6), vertical: h(8)),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.blueChinta : Colors.transparent,
                  borderRadius: BorderRadius.circular(w(14)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      size: w(21),
                      color: isSelected
                          ? AppColors.white
                          : AppColors.secondaryText,
                    ),
                    SizedBox(height: h(5)),
                    Text(
                      item['label'] as String,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: HomeStyles.navLabel(
                        context,
                        isSelected: isSelected,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
