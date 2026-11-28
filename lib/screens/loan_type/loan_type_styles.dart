import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class LoanTypeStyles {
  LoanTypeStyles._();

  static double horizontalPadding(BuildContext context) =>
      AppDimensions.width(context, 10);

  static double cardRadius(BuildContext context) =>
      AppDimensions.width(context, 10);

  static double sectionSpacing(BuildContext context) =>
      AppDimensions.height(context, 10);

  static TextStyle heading(BuildContext context) => TextStyle(
    fontFamily: AppFonts.family,
    fontSize: AppDimensions.fontSize(context, 20),
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
    height: 1.2,
  );

  static TextStyle description(BuildContext context) => TextStyle(
    fontFamily: AppFonts.family,
    fontSize: AppDimensions.fontSize(context, 16),
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
    height: 1.2,
  );

  static TextStyle cardTitle(BuildContext context) => TextStyle(
    fontFamily: AppFonts.family,
    fontSize: AppDimensions.fontSize(context, 20),
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
    height: 1.2,
  );

  static TextStyle cardDescription(BuildContext context) => TextStyle(
    fontFamily: AppFonts.family,
    fontSize: AppDimensions.fontSize(context, 16),
    color: AppColors.secondaryText,
    height: 1.2,
  );

  static TextStyle benefitText(BuildContext context) => TextStyle(
    fontFamily: AppFonts.plusJakartaSans,
    fontSize: AppDimensions.fontSize(context, 12),
    fontWeight: FontWeight.w400,
    color: AppColors.darkText,
  );

  static TextStyle badgeText(BuildContext context) => TextStyle(
    fontFamily: AppFonts.plusJakartaSans,
    fontSize: AppDimensions.fontSize(context, 12),
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  static TextStyle helpTitle(BuildContext context) => TextStyle(
    fontFamily: AppFonts.plusJakartaSans,
    fontSize: AppDimensions.fontSize(context, 14),
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle helpDescription(BuildContext context) => TextStyle(
    fontFamily: AppFonts.plusJakartaSans,
    fontSize: AppDimensions.fontSize(context, 10),
    color: AppColors.secondaryText,
    height: 1.4,
  );

  static BoxDecoration cardDecoration(BuildContext context) => BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(cardRadius(context)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.035),
        blurRadius: AppDimensions.width(context, 12),
        offset: Offset(0, AppDimensions.height(context, 4)),
      ),
    ],
  );

  static BoxDecoration illustrationDecoration(BuildContext context) =>
      BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
      );

  static BoxDecoration benefitsDecoration(BuildContext context) =>
      BoxDecoration(
        color: AppColors.benefitsBackground,
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
      );

  static BoxDecoration badgeDecoration(BuildContext context) => BoxDecoration(
    color: AppColors.badgeBackground,
    borderRadius: BorderRadius.circular(AppDimensions.width(context, 30)),
  );

  static BoxDecoration helpDecoration(BuildContext context) => BoxDecoration(
    color: AppColors.helpBackground,
    borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
  );
}
