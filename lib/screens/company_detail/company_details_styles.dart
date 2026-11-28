import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class CompanyDetailsStyles {
  CompanyDetailsStyles._();

  static double w(BuildContext context, double value) =>
      AppDimensions.width(context, value);

  static double h(BuildContext context, double value) =>
      AppDimensions.height(context, value);

  static TextStyle text(
    BuildContext context, {
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.darkText,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: weight,
      color: color,
    );
  }

  static BoxDecoration card(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(w(context, 22)),
      border: Border.all(color: AppColors.borderColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.025),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration iconBox(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(w(context, 13)),
    );
  }

  static BoxDecoration badge(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(w(context, 20)),
    );
  }

  static TextStyle sectionTitle(BuildContext context) {
    return text(context, size: 18, weight: FontWeight.w700);
  }

  static TextStyle subtitle(BuildContext context) {
    return text(context, size: 12, color: AppColors.secondaryText);
  }

  static TextStyle label(BuildContext context) {
    return text(context, size: 14, weight: FontWeight.w500);
  }
}
