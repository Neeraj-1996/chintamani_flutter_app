import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class FinancialDocumentStyles {
  FinancialDocumentStyles._();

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

  static BoxDecoration stepPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration heroPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.white.withValues(alpha: 0.25)),
    );
  }

  static BoxDecoration sectionIconDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration statusMiniTileDecoration(
    BuildContext context, {
    required bool isUploaded,
  }) {
    return BoxDecoration(
      color: isUploaded
          ? AppColors.badgeBackground.withValues(alpha: 0.55)
          : AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(
        color: isUploaded ? AppColors.blueChinta : AppColors.borderColor,
      ),
    );
  }

  static BoxDecoration uploadDropZoneDecoration(
    BuildContext context, {
    required bool isUploaded,
    required bool hasError,
  }) {
    return BoxDecoration(
      color: isUploaded
          ? AppColors.illustrationBackground
          : AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(
        color: hasError
            ? Colors.red
            : isUploaded
            ? AppColors.blueChinta
            : AppColors.borderColor,
        width: hasError || isUploaded ? 1.5 : 1.2,
      ),
    );
  }

  static BoxDecoration slipRowDecoration(
    BuildContext context, {
    required bool isUploaded,
    required bool hasError,
  }) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(
        color: hasError
            ? Colors.red
            : isUploaded
            ? AppColors.blueChinta
            : AppColors.borderColor,
        width: hasError || isUploaded ? 1.4 : 1.0,
      ),
    );
  }

  static BoxDecoration privacyNoticeDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration checklistCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.7),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration bottomBarDecoration() {
    return const BoxDecoration(
      color: AppColors.white,
      border: Border(top: BorderSide(color: AppColors.borderColor)),
    );
  }

  static ButtonStyle addPdfButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.blueChinta,
      foregroundColor: AppColors.white,
      elevation: 0,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 12),
        vertical: AppDimensions.height(context, 8),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 9)),
      ),
    );
  }

  static ButtonStyle replaceButtonStyle(BuildContext context) {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.primaryText,
      backgroundColor: AppColors.lightblue,
      side: const BorderSide(color: AppColors.borderColor),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 12),
        vertical: AppDimensions.height(context, 8),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 9)),
      ),
    );
  }

  static ButtonStyle primarySubmitButtonStyle(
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
  static TextStyle appBarEyebrow(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle appBarTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle stepBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
      letterSpacing: 0.4,
    );
  }

  static TextStyle stepPercentText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle heroBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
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
      height: 1.2,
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
      fontWeight: FontWeight.w500,
      color: AppColors.white.withValues(alpha: 0.9),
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
      height: 1.3,
    );
  }

  static TextStyle miniTileTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle miniTileStatus(
    BuildContext context, {
    required bool isUploaded,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: isUploaded ? FontWeight.w700 : FontWeight.w500,
      color: isUploaded ? AppColors.blueChinta : AppColors.secondaryText,
    );
  }

  static TextStyle dropZoneTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle dropZoneSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle errorText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w600,
      color: Colors.red,
    );
  }

  static TextStyle slipTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle slipMeta(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle actionBtnText(
    BuildContext context, {
    required bool isPrimary,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: isPrimary ? AppColors.white : AppColors.primaryText,
    );
  }

  static TextStyle privacyText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle checklistHeader(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.secondaryText,
      letterSpacing: 0.6,
    );
  }

  static TextStyle checklistItemLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w600,
      color: AppColors.darkText,
    );
  }

  static TextStyle checklistChipText(
    BuildContext context, {
    required bool isComplete,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: isComplete ? AppColors.blueChinta : AppColors.secondaryText,
    );
  }

  static TextStyle bottomStatusText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w600,
      color: AppColors.darkText,
    );
  }

  static TextStyle bottomBrandText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w600,
      color: AppColors.secondaryText,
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
