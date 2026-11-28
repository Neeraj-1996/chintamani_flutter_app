import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';

class PrivacyPolicyStyles {
  PrivacyPolicyStyles._();

  // ==================== DECORATIONS ====================
  static BoxDecoration heroBannerDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration pillBadgeDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration sectionNumberDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 8)),
      border: Border.all(color: AppColors.badgeBackground),
    );
  }

  static BoxDecoration subSectionBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration grievanceCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.badgeBackground),
    );
  }

  // ==================== TEXT STYLES ====================
  static TextStyle appBarTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle appBarSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w600,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle badgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
      letterSpacing: 0.4,
    );
  }

  static TextStyle heroTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 19),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      height: 1.2,
    );
  }

  static TextStyle heroSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle sectionNumberText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w800,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle subHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 15),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle minorSubHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle paragraph(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w400,
      color: AppColors.darkText,
      height: 1.55,
    );
  }

  static TextStyle effectiveDateText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle grievanceLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w600,
      color: AppColors.secondaryText,
    );
  }

  static TextStyle grievanceValue(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
      height: 1.35,
    );
  }
}
