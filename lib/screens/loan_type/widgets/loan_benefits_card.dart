import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../loan/loan_styles.dart';
import 'loan_asset_icon.dart';

class LoanBenefit {
  const LoanBenefit({
    required this.icon,
    required this.fallback,
    required this.title,
    required this.description,
  });

  final String icon;
  final IconData fallback;
  final String title;
  final String description;
}

class LoanBenefitsCard extends StatelessWidget {
  const LoanBenefitsCard({super.key, required this.title, required this.items});

  final String title;
  final List<LoanBenefit> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: LoanStyles.heading(context, size: 18)),
        SizedBox(height: AppDimensions.height(context, 10)),
        ...items.map(
          (item) => Container(
            margin: EdgeInsets.only(bottom: AppDimensions.height(context, 8)),
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: LoanStyles.card(context),
            child: Row(
              children: [
                LoanAssetIcon(
                  asset: item.icon,
                  fallback: item.fallback,
                  boxSize: 32,
                  size: 30,
                ),
                SizedBox(width: AppDimensions.width(context, 9)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: LoanStyles.label(context)),
                      SizedBox(height: AppDimensions.height(context, 2)),
                      Text(
                        item.description,
                        style: LoanStyles.body(context, size: 10.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
