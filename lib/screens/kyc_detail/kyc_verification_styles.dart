import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class KycVerificationStyles {
  KycVerificationStyles._();

  // ==================== DECORATIONS ====================
  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration tileDecoration(
    BuildContext context, {
    required bool isUploaded,
    required bool isActive,
  }) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(
        color: isUploaded || isActive
            ? AppColors.blueChinta
            : AppColors.borderColor,
        width: isUploaded || isActive ? 1.5 : 1.0,
      ),
    );
  }

  static BoxDecoration stepPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration securityPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration sectionIconDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration guidelineBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration privacyNoticeDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration badgeTagDecoration(
    BuildContext context, {
    required bool isRequired,
  }) {
    return BoxDecoration(
      color: isRequired ? AppColors.badgeBackground : AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration documentPreviewBoxDecoration(
    BuildContext context, {
    required bool isUploaded,
  }) {
    return BoxDecoration(
      color: isUploaded
          ? AppColors.badgeBackground.withValues(alpha: 0.55)
          : AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(
        color: isUploaded ? AppColors.blueChinta : AppColors.borderColor,
      ),
    );
  }

  static BoxDecoration bottomBarDecoration() {
    return const BoxDecoration(
      color: AppColors.white,
      border: Border(top: BorderSide(color: AppColors.borderColor)),
    );
  }

  static ButtonStyle primaryButtonStyle(
    BuildContext context, {
    required bool isEnabled,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: isEnabled
          ? AppColors.blueChinta
          : AppColors.blueChinta.withValues(alpha: 0.45),
      foregroundColor: AppColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
      ),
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

  static TextStyle stepBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
      letterSpacing: 0.4,
    );
  }

  static TextStyle stepPercentText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle heroTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 22),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      height: 1.18,
    );
  }

  static TextStyle heroSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      color: AppColors.secondaryText,
      height: 1.38,
    );
  }

  static TextStyle securityPillText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w600,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle sectionHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle sectionSubheading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle checklistStepTitle(
    BuildContext context, {
    required bool isHighlighted,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: isHighlighted ? FontWeight.w700 : FontWeight.w600,
      color: isHighlighted ? AppColors.primaryText : AppColors.secondaryText,
    );
  }

  static TextStyle checklistStepStatus(
    BuildContext context, {
    required bool isActive,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
      color: isActive ? AppColors.blueChinta : AppColors.secondaryText,
    );
  }

  static TextStyle tileTagText(
    BuildContext context, {
    required bool isRequired,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w700,
      color: isRequired ? AppColors.blueChinta : AppColors.secondaryText,
      letterSpacing: 0.4,
    );
  }

  static TextStyle tileStatusText(
    BuildContext context, {
    required bool isHighlighted,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: isHighlighted ? FontWeight.w700 : FontWeight.w600,
      color: isHighlighted ? AppColors.blueChinta : AppColors.secondaryText,
    );
  }

  static TextStyle tileTitleText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle tileSubtitleText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle guidelineTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle guidelineSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      color: AppColors.secondaryText,
      height: 1.25,
    );
  }

  static TextStyle privacyText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle bottomProgressText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w600,
      color: AppColors.darkText,
    );
  }

  static TextStyle bottomRemainingText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle ctaButtonText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 15),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );
  }

  static TextStyle footerCaptionText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      color: AppColors.secondaryText,
    );
  }
}
