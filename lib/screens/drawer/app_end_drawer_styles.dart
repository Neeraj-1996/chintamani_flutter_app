import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class AppEndDrawerStyles {
  AppEndDrawerStyles._();

  // ==================== DECORATIONS ====================
  static BoxDecoration headerGradientDecoration() {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primaryText, AppColors.blueChinta],
      ),
    );
  }

  static BoxDecoration headerGlassCircleDecoration() {
    return BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.14),
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
    );
  }

  static BoxDecoration headerBrandIconDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: AppColors.white.withValues(alpha: 0.22)),
    );
  }

  static BoxDecoration viewProfileButtonDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      border: Border.all(color: AppColors.white.withValues(alpha: 0.25)),
    );
  }

  static BoxDecoration activeMenuItemDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
    );
  }

  static BoxDecoration menuIconBoxDecoration(
    BuildContext context, {
    required bool isActive,
  }) {
    return BoxDecoration(
      color: isActive ? AppColors.badgeBackground : AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration activePillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.blueChinta,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration softPillDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration rbiCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration logoutIconBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: Colors.red.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  // ==================== TEXT STYLES ====================
  static TextStyle brandTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w800,
      color: AppColors.white,
      letterSpacing: 0.5,
    );
  }

  static TextStyle brandSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w600,
      color: AppColors.white.withValues(alpha: 0.78),
      letterSpacing: 0.4,
    );
  }

  static TextStyle greetingText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.white.withValues(alpha: 0.8),
    );
  }

  static TextStyle userNameText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 17),
      fontWeight: FontWeight.w800,
      color: AppColors.white,
    );
  }

  static TextStyle userPhoneText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w500,
      color: AppColors.white.withValues(alpha: 0.85),
      letterSpacing: 0.4,
    );
  }

  static TextStyle profileStatusText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    );
  }

  static TextStyle viewProfileText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );
  }

  static TextStyle sectionLabel(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.secondaryText,
      letterSpacing: 0.7,
    );
  }

  static TextStyle menuItemTitle(
    BuildContext context, {
    required bool isActive,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
      color: isActive ? AppColors.blueChinta : AppColors.darkText,
    );
  }

  static TextStyle activePillText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );
  }

  static TextStyle softPillText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle rbiTitleText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w700,
      color: AppColors.darkText,
    );
  }

  static TextStyle rbiSubtitleText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle logoutText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14.5),
      fontWeight: FontWeight.w700,
      color: Colors.red,
    );
  }

  static TextStyle footerCompanyText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w700,
      color: AppColors.darkText,
    );
  }

  static TextStyle footerVersionText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
    );
  }
}
