import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class LoanDetailsStyles {
  LoanDetailsStyles._();

  static const Color successGreen = Color(0xFF16A34A);
  static const Color successGreenBg = Color(0xFFDCFCE7);

  // ==================== DECORATIONS ====================
  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration disbursedHeroCardDecoration(BuildContext context) {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primaryText, AppColors.blueChinta],
      ),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 18)),
    );
  }

  static BoxDecoration statusPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration regdPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration heroGlassPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 8)),
      border: Border.all(color: AppColors.white.withValues(alpha: 0.22)),
    );
  }

  static BoxDecoration sectionIconDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration metricTileDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration subContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration pdfTileDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration bottomBarDecoration() {
    return const BoxDecoration(
      color: AppColors.white,
      border: Border(top: BorderSide(color: AppColors.borderColor)),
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
      fontSize: AppDimensions.fontSize(context, 17),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle statusBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
      letterSpacing: 0.5,
    );
  }

  static TextStyle heroHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 20),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
    );
  }

  static TextStyle heroSubheading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      color: AppColors.secondaryText,
      height: 1.38,
    );
  }

  static TextStyle heroSubheadingBold(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle regdText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.secondaryText,
      letterSpacing: 0.4,
    );
  }

  static TextStyle cardPillText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      letterSpacing: 0.5,
    );
  }

  static TextStyle cardEyebrow(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w600,
      color: AppColors.white.withValues(alpha: 0.78),
      letterSpacing: 0.6,
    );
  }

  static TextStyle cardAmount(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 30),
      fontWeight: FontWeight.w800,
      color: AppColors.white,
      letterSpacing: -0.5,
    );
  }

  static TextStyle cardDisbursedTag(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w700,
      color: AppColors.badgeBackground,
    );
  }

  static TextStyle cardMetaLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w600,
      color: AppColors.white.withValues(alpha: 0.7),
      letterSpacing: 0.5,
    );
  }

  static TextStyle cardMetaValue(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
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

  static TextStyle metricLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w700,
      color: AppColors.secondaryText,
      letterSpacing: 0.4,
    );
  }

  static TextStyle metricValue(BuildContext context, {bool isAccent = false}) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14.5),
      fontWeight: FontWeight.w800,
      color: isAccent ? AppColors.blueChinta : AppColors.primaryText,
    );
  }

  static TextStyle emiDateValue(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 15.5),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
    );
  }

  static TextStyle emiAmountValue(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 17),
      fontWeight: FontWeight.w800,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle bankNameText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle subText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle frequencyValueText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle docTitleText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle docMetaText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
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

  static TextStyle supportText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle supportLinkText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }
}
