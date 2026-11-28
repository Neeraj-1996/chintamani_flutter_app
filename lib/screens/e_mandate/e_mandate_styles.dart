import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class EMandateStyles {
  EMandateStyles._();

  // ==================== DECORATIONS ====================
  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration heroCardDecoration(BuildContext context) {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primaryText, AppColors.blueChinta],
      ),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 18)),
    );
  }

  static BoxDecoration heroGlassPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.white.withValues(alpha: 0.22)),
    );
  }

  static BoxDecoration stepBadgeDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration orderInputBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor, width: 1.2),
    );
  }

  static BoxDecoration mandateStateCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.badgeBackground),
    );
  }

  static BoxDecoration mandateInnerBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration benefitSectionCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.benefitsBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration benefitInnerItemDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration authMethodCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.6),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration helpCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.helpBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration helpActionPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static ButtonStyle primaryButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.blueChinta,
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
      color: AppColors.secondaryText,
    );
  }

  static TextStyle stepIndicatorLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle heroBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      letterSpacing: 0.4,
    );
  }

  static TextStyle heroTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 20),
      fontWeight: FontWeight.w800,
      color: AppColors.white,
    );
  }

  static TextStyle heroSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.white.withValues(alpha: 0.85),
      height: 1.35,
    );
  }

  static TextStyle heroFooterText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w600,
      color: AppColors.white.withValues(alpha: 0.92),
    );
  }

  static TextStyle sectionTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 15.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle sectionSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle stepChipText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle inputEyebrow(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w700,
      color: AppColors.secondaryText,
      letterSpacing: 0.5,
    );
  }

  static TextStyle orderIdInputText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      letterSpacing: 0.4,
    );
  }

  static TextStyle helperText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle recentChipText(
    BuildContext context, {
    required bool isSelected,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: isSelected ? AppColors.blueChinta : AppColors.secondaryText,
    );
  }

  static TextStyle statusChipText(
    BuildContext context, {
    required bool isSelected,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      color: isSelected ? AppColors.white : AppColors.secondaryText,
    );
  }

  static TextStyle innerCardTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle innerCardSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle methodTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle trustBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w600,
      color: AppColors.secondaryText,
    );
  }

  static TextStyle ctaButtonText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14.5),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );
  }

  static TextStyle helpHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
    );
  }

  static TextStyle helpActionText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle legalFooterText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }
}
