import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import 'loan_fact_card.dart';

class LoanFactData {
  const LoanFactData({
    required this.icon,
    required this.fallback,
    required this.title,
    required this.value,
  });

  final String icon;
  final IconData fallback;
  final String title;
  final String value;
}

class LoanFactsGrid extends StatelessWidget {
  const LoanFactsGrid({super.key, required this.items});

  final List<LoanFactData> items;

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.width(context, 10),
        mainAxisSpacing: AppDimensions.height(context, 10),
        childAspectRatio: 1.12,
      ),
      children: items
          .map(
            (item) => LoanFactCard(
              icon: item.icon,
              fallback: item.fallback,
              title: item.title,
              value: item.value,
            ),
          )
          .toList(),
    );
  }
}
