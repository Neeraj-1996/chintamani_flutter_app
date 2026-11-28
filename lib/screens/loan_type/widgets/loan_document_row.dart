import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan/loan_styles.dart';
import 'loan_asset_icon.dart';

class LoanDocumentRow extends StatelessWidget {
  const LoanDocumentRow({
    super.key,
    required this.icon,
    required this.fallback,
    required this.text,
  });

  final String icon;
  final IconData fallback;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppDimensions.height(context, 8)),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 8),
        vertical: AppDimensions.height(context, 8),
      ),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 7)),
      ),
      child: Row(
        children: [
          LoanAssetIcon(asset: icon, fallback: fallback, boxSize: 20, size: 25),
          SizedBox(width: AppDimensions.width(context, 15)),
          Expanded(
            child: Text(text, style: LoanStyles.body(context, size: 10.5)),
          ),
        ],
      ),
    );
  }
}
