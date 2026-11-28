import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class ApplicationSubmittedStyles {
  ApplicationSubmittedStyles._();

  // Accent colors specific to status badges
  static const Color successGreen = Color(0xFF16A34A);
  static const Color successGreenBg = Color(0xFFDCFCE7);

  static TextStyle textStyle(
    BuildContext context, {
    double size = 13,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.darkText,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // AppBar
  static TextStyle appBarTitle(BuildContext context) => textStyle(
    context,
    size: 16,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  // Top Status Pill
  static TextStyle statusPillText(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: 0.6,
  );

  // Hero Titles
  static TextStyle heroTitle(BuildContext context) => textStyle(
    context,
    size: 26,
    weight: FontWeight.w800,
    color: AppColors.primaryText,
  );

  static TextStyle heroSubtitle(BuildContext context) => textStyle(
    context,
    size: 13,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  static TextStyle trustPillText(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  // Reference Card Styles
  static TextStyle cardHeaderLabel(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: 0.5,
  );

  static TextStyle verifiedBadgeText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w600,
    color: successGreen,
  );

  static TextStyle referenceSubLabel(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  static TextStyle referenceIdText(BuildContext context) => textStyle(
    context,
    size: 20,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: 1.5,
    height: 1.35,
  );

  static TextStyle helperNoteText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  // What's Next Timeline Styles
  static TextStyle sectionHeading(BuildContext context) => textStyle(
    context,
    size: 15,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle stepTitle(BuildContext context) => textStyle(
    context,
    size: 14,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle stepSubtitle(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
    height: 1.4,
  );

  // NBFC Footer Card Styles
  static TextStyle nbfcTitle(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
    letterSpacing: 0.4,
  );

  static TextStyle nbfcSubtitle(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  // Bottom Actions
  static TextStyle primaryButtonText(BuildContext context) => textStyle(
    context,
    size: 15,
    weight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle secondaryActionText(BuildContext context) => textStyle(
    context,
    size: 13,
    weight: FontWeight.w600,
    color: AppColors.secondaryText,
  );

  // Decorations
  static BoxDecoration pillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 30)),
      border: Border.all(color: AppColors.borderColor, width: 1),
    );
  }

  static BoxDecoration outerCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.borderColor, width: 1),
    );
  }

  static BoxDecoration innerWhiteBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor, width: 1),
    );
  }

  static BoxDecoration whiteCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.borderColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.02),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}
