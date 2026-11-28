import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';
import '../loan/loan_styles.dart';

class LoanHowItWorksCard extends StatelessWidget {
  const LoanHowItWorksCard({super.key, required this.steps});

  final List<(String, String)> steps;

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
          Text('How It Works', style: LoanStyles.heading(context, size: 18)),
          SizedBox(height: AppDimensions.height(context, 14)),
          ...List.generate(
            steps.length,
            (index) => Padding(
              padding: EdgeInsets.only(
                bottom: AppDimensions.height(context, 12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: AppDimensions.width(context, 10),
                    backgroundColor: AppColors.blueChinta,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        fontFamily: AppFonts.family,
                        color: AppColors.white,
                        fontSize: AppDimensions.fontSize(context, 10),
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          steps[index].$1,
                          style: LoanStyles.label(context, size: 10.5),
                        ),
                        SizedBox(height: AppDimensions.height(context, 2)),
                        Text(
                          steps[index].$2,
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
      ),
    );
  }
}
