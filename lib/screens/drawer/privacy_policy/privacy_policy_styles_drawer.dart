import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';

class PrivacyPolicyStyles {
  PrivacyPolicyStyles._();

  // Theme Color Tokens
  static const Color primaryBlue = AppColors.blueChinta; // #004C8D
  static const Color pageBackground = Color(0xFFF5F8FC);
  static const Color secondaryBlue = Color(0xFFEAF3FB);
  static const Color white = AppColors.white; // #FFFFFF
  static const Color primaryText = Color(0xFF1E293B);
  static const Color secondaryText = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);

  static List<BoxShadow> softShadow() {
    return [
      BoxShadow(
        color: primaryBlue.withValues(alpha: 0.05),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ];
  }

  // ==================== DECORATIONS ====================
  static BoxDecoration introCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: border),
      boxShadow: softShadow(),
    );
  }

  static BoxDecoration sectionCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: border),
      boxShadow: softShadow(),
    );
  }

  static BoxDecoration subSectionDecoration(BuildContext context) {
    return BoxDecoration(
      color: pageBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: border),
    );
  }

  static BoxDecoration infoCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: secondaryBlue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: primaryBlue.withValues(alpha: 0.16)),
    );
  }

  static BoxDecoration grievanceHeaderDecoration(BuildContext context) {
    return BoxDecoration(
      color: secondaryBlue,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDimensions.width(context, 16)),
      ),
    );
  }

  static BoxDecoration iconCircleDecoration() {
    return const BoxDecoration(color: secondaryBlue, shape: BoxShape.circle);
  }

  static BoxDecoration iconRoundedBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: secondaryBlue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  // ==================== TEXT STYLES ====================
  static TextStyle appBarTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 17),
      fontWeight: FontWeight.w700,
      color: primaryText,
    );
  }

  static TextStyle appBarSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w500,
      color: secondaryText,
    );
  }

  static TextStyle introTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 18),
      fontWeight: FontWeight.w700,
      color: primaryText,
    );
  }

  static TextStyle introDescription(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w400,
      color: secondaryText,
      height: 1.5,
    );
  }

  static TextStyle sectionBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: primaryBlue,
    );
  }

  static TextStyle sectionHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16.5),
      fontWeight: FontWeight.w700,
      color: primaryBlue,
      height: 1.3,
    );
  }

  static TextStyle subSectionHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14.5),
      fontWeight: FontWeight.w600,
      color: primaryBlue,
      height: 1.35,
    );
  }

  static TextStyle paragraph(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w400,
      color: secondaryText,
      height: 1.5,
    );
  }

  static TextStyle disclosureLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14.5),
      fontWeight: FontWeight.w700,
      color: primaryText,
    );
  }

  static TextStyle infoCardTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w700,
      color: primaryBlue,
    );
  }

  static TextStyle infoBulletText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: FontWeight.w500,
      color: primaryText,
      height: 1.45,
    );
  }

  static TextStyle contactLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w500,
      color: secondaryText,
    );
  }

  static TextStyle contactValue(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w600,
      color: primaryText,
      height: 1.4,
    );
  }

  static TextStyle footerText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w500,
      color: secondaryText,
    );
  }
}
