import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_details_styles.dart';

class LoanDetailsStatusHeader extends StatelessWidget {
  const LoanDetailsStatusHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 12),
            vertical: AppDimensions.height(context, 5),
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 12)),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 12),
            vertical: AppDimensions.height(context, 5),
          ),
          decoration: LoanDetailsStyles.regdPillDecoration(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 12),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 5)),
              Text(
                'CHINTAMANI FINLEASE LTD • RBI REG. NBFC',
                style: LoanDetailsStyles.regdText(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
