import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../home_styles.dart';
import '../home_dashboard_data.dart';

// import '../home_screen.dart';

// import '../home_dashboard_data.dart';

class NeedHelpCard extends StatelessWidget {
  final HomeDashboardData data;
  final VoidCallback? onTalkToRm;

  const NeedHelpCard({super.key, required this.data, this.onTalkToRm});

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(14)),
      decoration: HomeStyles.whiteCardDecoration(context),
      child: Row(
        children: [
          Container(
            width: w(40),
            height: w(40),
            decoration: const BoxDecoration(
              color: AppColors.helpBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.support_agent_rounded,
              size: w(20),
              color: AppColors.blueChinta,
            ),
          ),
          SizedBox(width: w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need Help with your loan?',
                  style: HomeStyles.helpTitle(context),
                ),
                SizedBox(height: h(2)),
                Text(
                  'Dedicated RM: ${data.rmName}',
                  style: HomeStyles.helpSubtitle(context),
                ),
              ],
            ),
          ),
          OutlinedButton.icon(
            onPressed: onTalkToRm ?? () {},
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.illustrationBackground,
              side: const BorderSide(color: AppColors.badgeBackground),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(w(20)),
              ),
              padding: EdgeInsets.symmetric(horizontal: w(12), vertical: h(8)),
            ),
            icon: Icon(
              Icons.call_outlined,
              size: w(15),
              color: AppColors.blueChinta,
            ),
            label: Text('Talk', style: HomeStyles.talkButtonText(context)),
          ),
        ],
      ),
    );
  }
}
