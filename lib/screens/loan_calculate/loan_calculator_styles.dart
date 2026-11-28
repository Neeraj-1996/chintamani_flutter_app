import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class LoanCalculatorStyles {
  LoanCalculatorStyles._();

  // Base TextStyle builder matching SelectedLoanCard conventions
  static TextStyle textStyle(
    BuildContext context, {
    double size = 13,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.darkText,
    double? height,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  // AppBar Styles
  static TextStyle appBarSubtitle(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w600,
    color: AppColors.secondaryText,
  );

  static TextStyle appBarTitle(BuildContext context) => textStyle(
    context,
    size: 15,
    weight: FontWeight.w700,
    color: AppColors.blueChinta,
  );

  // Header Styles
  static TextStyle pageTitle(BuildContext context) => textStyle(
    context,
    size: 24,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle pageSubtitle(BuildContext context) => textStyle(
    context,
    size: 13,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  // Section Headers
  static TextStyle sectionTitle(BuildContext context) => textStyle(
    context,
    size: 15,
    weight: FontWeight.w700,
    color: AppColors.darkText,
  );

  static TextStyle sectionSubtitle(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  // Gauge / Amount Styles
  static TextStyle principalLabel(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w600,
    color: AppColors.secondaryText,
  );

  static TextStyle principalAmount(BuildContext context) => textStyle(
    context,
    size: 30,
    weight: FontWeight.w800,
    color: AppColors.primaryText,
  );

  static TextStyle stepHint(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  static TextStyle minMaxLabel(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  // Quick Select Chips
  static TextStyle chipText(BuildContext context, {required bool isSelected}) =>
      textStyle(
        context,
        size: 12,
        weight: isSelected ? FontWeight.w700 : FontWeight.w600,
        color: isSelected ? AppColors.blueChinta : AppColors.darkText,
      );

  // Tenure Card Styles
  static TextStyle tenureTag(
    BuildContext context, {
    required bool isSelected,
  }) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: isSelected ? AppColors.blueChinta : AppColors.secondaryText,
  );

  static TextStyle tenureDuration(
    BuildContext context, {
    required bool isSelected,
  }) => textStyle(
    context,
    size: 16,
    weight: FontWeight.w700,
    color: isSelected ? AppColors.primaryText : AppColors.darkText,
  );

  static TextStyle tenureSubTag(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  // Summary Box Styles
  static TextStyle summaryRowLabel(BuildContext context) => textStyle(
    context,
    size: 13,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  static TextStyle summaryRowValue(
    BuildContext context, {
    bool isHighlight = false,
    bool isPlaceholder = false,
  }) => textStyle(
    context,
    size: 13,
    weight: isHighlight ? FontWeight.w700 : FontWeight.w600,
    color: isHighlight
        ? AppColors.blueChinta
        : (isPlaceholder ? AppColors.secondaryText : AppColors.darkText),
  );

  // CTA & Footer
  static TextStyle primaryButtonText(BuildContext context) => textStyle(
    context,
    size: 15,
    weight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle footerSecurityText(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  // Decorations
  static BoxDecoration mainCardDecoration(BuildContext context) {
    final w = AppDimensions.width(context, 24);
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(w),
      border: Border.all(color: AppColors.borderColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.025),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  static BoxDecoration tenureCardDecoration(
    BuildContext context, {
    required bool isSelected,
  }) {
    final radius = AppDimensions.width(context, 16);
    return BoxDecoration(
      color: isSelected
          ? AppColors.badgeBackground.withValues(alpha: 0.45)
          : AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: isSelected ? AppColors.blueChinta : AppColors.borderColor,
        width: isSelected ? 1.5 : 1,
      ),
    );
  }

  static BoxDecoration summaryBoxDecoration(BuildContext context) {
    final radius = AppDimensions.width(context, 16);
    return BoxDecoration(
      color: AppColors.lightblue,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.borderColor, width: 1),
    );
  }
}
