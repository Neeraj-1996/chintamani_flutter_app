import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';
import '../loan/loan_styles.dart';

class LoanHeroCard extends StatelessWidget {
  const LoanHeroCard({
    super.key,
    required this.image,
    required this.badge,
    required this.title,
    required this.description,
    required this.fallbackIcon,
  });

  final String image;
  final String badge;
  final String title;
  final String description;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 10)),
      decoration: LoanStyles.card(context),
      child: Column(
        children: [
          SizedBox(
            height: AppDimensions.height(context, 208),
            width: double.infinity,
            child: Image.asset(
              image,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Center(
                child: Icon(
                  fallbackIcon,
                  size: AppDimensions.fontSize(context, 120),
                  color: AppColors.blueChinta,
                ),
              ),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 10),
              vertical: AppDimensions.height(context, 4),
            ),
            decoration: BoxDecoration(
              color: AppColors.illustrationBackground,
              borderRadius: BorderRadius.circular(
                AppDimensions.width(context, 20),
              ),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontFamily: AppFonts.family,
                color: AppColors.blueChinta,
                fontSize: AppDimensions.fontSize(context, 9),
              ),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          Text(title, style: LoanStyles.heading(context, size: 20)),
          SizedBox(height: AppDimensions.height(context, 5)),
          Text(
            description,
            textAlign: TextAlign.center,
            style: LoanStyles.body(context, size: 12),
          ),
        ],
      ),
    );
  }
}
