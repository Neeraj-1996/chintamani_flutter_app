import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class AppUpdateStyles {
  AppUpdateStyles._();

  static List<BoxShadow> softShadow() {
    return [
      BoxShadow(
        color: AppColors.blueChinta.withValues(alpha: 0.06),
        blurRadius: 14,
        offset: const Offset(0, 4),
      ),
    ];
  }

  // ==================== DECORATIONS ====================
  static BoxDecoration brandCircleDecoration() {
    return const BoxDecoration(
      color: AppColors.blueChinta,
      shape: BoxShape.circle,
    );
  }

  static BoxDecoration optionalBadgeDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.badgeBackground),
    );
  }

  static BoxDecoration heroOuterHaloDecoration() {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.illustrationBackground.withValues(alpha: 0.7),
      border: Border.all(color: AppColors.badgeBackground, width: 1.5),
    );
  }

  static BoxDecoration heroInnerCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 22)),
      border: Border.all(color: AppColors.borderColor, width: 1.5),
      boxShadow: softShadow(),
    );
  }

  static BoxDecoration floatingChipDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.borderColor),
      boxShadow: softShadow(),
    );
  }

  static BoxDecoration versionPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration versionCompareCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 18)),
      border: Border.all(color: AppColors.borderColor),
      boxShadow: softShadow(),
    );
  }

  static BoxDecoration arrowCircleDecoration() {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.badgeBackground),
    );
  }

  static BoxDecoration latestSolidPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.blueChinta,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration featureCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
      boxShadow: softShadow(),
    );
  }

  static BoxDecoration featureIconBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
    );
  }

  static BoxDecoration bottomActionBarDecoration() {
    return const BoxDecoration(
      color: AppColors.white,
      border: Border(top: BorderSide(color: AppColors.borderColor)),
    );
  }

  static ButtonStyle updateButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.blueChinta,
      foregroundColor: AppColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      ),
    );
  }

  // ==================== TEXT STYLES ====================
  static TextStyle brandLogoInitials(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w800,
      color: AppColors.white,
      letterSpacing: 0.5,
    );
  }

  static TextStyle brandNameText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      letterSpacing: 0.4,
    );
  }

  static TextStyle brandSubText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w600,
      color: AppColors.secondaryText,
      letterSpacing: 0.5,
    );
  }

  static TextStyle statusPillText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle floatingChipText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle eyebrowBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
      letterSpacing: 0.5,
    );
  }

  static TextStyle heroTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 24),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      height: 1.2,
    );
  }

  static TextStyle heroHighlightSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle heroBodyText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      color: AppColors.secondaryText,
      height: 1.45,
    );
  }

  static TextStyle versionColumnEyebrow(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.secondaryText,
      letterSpacing: 0.5,
    );
  }

  static TextStyle installedVersionText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 17),
      fontWeight: FontWeight.w700,
      color: AppColors.darkText,
    );
  }

  static TextStyle newVersionText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 18),
      fontWeight: FontWeight.w800,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle previousSubLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle latestPillText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      letterSpacing: 0.5,
    );
  }

  static TextStyle sectionLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      letterSpacing: 0.5,
    );
  }

  static TextStyle featureTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle featureDescription(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      color: AppColors.secondaryText,
      height: 1.35,
    );
  }

  static TextStyle updateCtaText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 15.5),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );
  }

  static TextStyle maybeLaterText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w700,
      color: AppColors.darkText,
    );
  }

  static TextStyle footerHintText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
    );
  }
}
