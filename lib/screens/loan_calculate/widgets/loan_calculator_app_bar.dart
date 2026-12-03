import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../review_model/loan_journey_app_bar.dart';
import '../loan_calculator_styles.dart';

class LoanCalculatorAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const LoanCalculatorAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    double width(double value) => AppDimensions.width(context, value);

    return LoanJourneyAppBar(
      backIcon: Icons.arrow_back,
      backIconColor: AppColors.darkText,
      backIconSize: width(20),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CHINTAMANI FINLEASE LIMITED',
            style: LoanCalculatorStyles.appBarSubtitle(context),
          ),
          Text(
            'Loan Calculator',
            style: LoanCalculatorStyles.appBarTitle(context),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.help_outline,
            color: AppColors.secondaryText,
            size: width(22),
          ),
          onPressed: () {},
        ),
        Padding(
          padding: EdgeInsets.only(right: width(14)),
          child: CircleAvatar(
            radius: width(16),
            backgroundColor: AppColors.primaryText,
            child: Icon(
              Icons.person_outline,
              color: AppColors.white,
              size: width(18),
            ),
          ),
        ),
      ],
    );
  }
}
