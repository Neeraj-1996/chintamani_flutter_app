import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class BasicDetailsStyles {
  BasicDetailsStyles._();

  // ==================== DECORATIONS ====================
  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration bannerDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 16)),
      border: Border.all(color: AppColors.borderColor),
    );
  }

  static BoxDecoration sectionIconDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration pillBadgeDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.badgeBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  static BoxDecoration tagBadgeDecoration() {
    return BoxDecoration(
      color: AppColors.lightblue,
      borderRadius: BorderRadius.circular(6),
    );
  }

  static BoxDecoration segmentedContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
    );
  }

  static BoxDecoration segmentedItemDecoration(
    BuildContext context, {
    required bool isSelected,
  }) {
    return BoxDecoration(
      color: isSelected ? AppColors.blueChinta : AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration durationChipDecoration(
    BuildContext context, {
    required bool isSelected,
  }) {
    return BoxDecoration(
      color: isSelected ? AppColors.badgeBackground : AppColors.lightblue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 11)),
      border: Border.all(
        color: isSelected ? AppColors.blueChinta : AppColors.borderColor,
      ),
    );
  }

  static BoxDecoration subCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.65),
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

  static InputDecoration compactInlineInputDecoration(
    BuildContext context, {
    required String hint,
  }) {
    final radius = BorderRadius.circular(AppDimensions.width(context, 10));
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: AppFonts.family,
        fontSize: AppDimensions.fontSize(context, 12),
        color: AppColors.secondaryText,
      ),
      filled: true,
      fillColor: AppColors.white,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 11),
      ),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.blueChinta, width: 1.4),
      ),
    );
  }

  static ButtonStyle primaryButtonStyle(
    BuildContext context, {
    required bool isEnabled,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: isEnabled
          ? AppColors.blueChinta
          : AppColors.borderColor,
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
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
      height: 1.2,
    );
  }

  static TextStyle sslBadgeText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 9.5),
      fontWeight: FontWeight.w600,
      color: AppColors.blueChinta,
      height: 1.1,
    );
  }

  static TextStyle brandTitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 15),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      letterSpacing: 0.4,
    );
  }

  static TextStyle nbfcTagText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10),
      fontWeight: FontWeight.w600,
      color: AppColors.secondaryText,
    );
  }

  static TextStyle badgeLabelText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle stepLabelText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w600,
      color: AppColors.darkText,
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

  static TextStyle bannerEyebrow(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
      letterSpacing: 0.6,
    );
  }

  static TextStyle bannerHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 20),
      fontWeight: FontWeight.w800,
      color: AppColors.primaryText,
      height: 1.18,
    );
  }

  static TextStyle bannerSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      color: AppColors.secondaryText,
      height: 1.35,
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
      fontSize: AppDimensions.fontSize(context, 11),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle helperText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 10.5),
      color: AppColors.secondaryText,
    );
  }

  static TextStyle eligibleText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle segmentedText(
    BuildContext context, {
    required bool isSelected,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      color: isSelected ? AppColors.white : AppColors.darkText,
    );
  }

  static TextStyle subCardHeader(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12.5),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle chipText(BuildContext context, {required bool isSelected}) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11.5),
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      color: isSelected ? AppColors.primaryText : AppColors.darkText,
    );
  }

  static TextStyle referenceHeader(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
    );
  }

  static TextStyle pickContactText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w700,
      color: AppColors.blueChinta,
    );
  }

  static TextStyle compactInputText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w500,
      color: AppColors.darkText,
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
}
