import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan/loan_styles.dart';
import 'loan_asset_icon.dart';

class LoanAboutCard extends StatelessWidget {
  const LoanAboutCard({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: LoanStyles.card(
        context,
        color: AppColors.illustrationBackground,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LoanAssetIcon(
                asset: 'about.png',
                fallback: Icons.info_outline,
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Text('About This Loan', style: LoanStyles.label(context)),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Text(description, style: LoanStyles.body(context)),
        ],
      ),
    );
  }
}
