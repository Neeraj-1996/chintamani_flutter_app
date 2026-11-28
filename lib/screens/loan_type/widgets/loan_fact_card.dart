import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan/loan_styles.dart';
import 'loan_asset_icon.dart';

class LoanFactCard extends StatelessWidget {
  const LoanFactCard({
    super.key,
    required this.icon,
    required this.fallback,
    required this.title,
    required this.value,
  });

  final String icon;
  final IconData fallback;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 12)),
      decoration: LoanStyles.card(
        context,
        color: AppColors.illustrationBackground,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LoanAssetIcon(asset: icon, fallback: fallback, boxSize: 40, size: 30),
          const Spacer(),
          Text(title, style: LoanStyles.body(context, size: 16)),
          SizedBox(height: AppDimensions.height(context, 3)),
          Text(value, style: LoanStyles.label(context, size: 14)),
        ],
      ),
    );
  }
}
