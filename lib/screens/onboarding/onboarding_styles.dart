import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class OnboardingStyles {
  static const Color primaryBlue = Color(0xFF004C8D);
  static const Color textGrey = Color(0xFF536078);

  static const List<double> titleLeftMargins = [90, 90, 90];

  // Screen background
  static const Color backgroundColor = Colors.white;

  // Header icon
  static BoxDecoration headerIconDecoration(BuildContext context) {
    return BoxDecoration(
      color: primaryBlue,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static TextStyle skipTextStyle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.plusJakartaSans,
      fontSize: AppDimensions.fontSize(context, 16),
      color: textGrey,
      fontWeight: FontWeight.w500,
    );
  }

  // Onboarding title
  static TextStyle titleTextStyle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.manrope,
      fontSize: AppDimensions.fontSize(context, 20),
      height: 1,
      fontWeight: FontWeight.w800,
      letterSpacing: -AppDimensions.width(context, 1.2),
      color: primaryBlue,
    );
  }

  // Onboarding description
  static TextStyle descriptionTextStyle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.inter,
      fontSize: AppDimensions.fontSize(context, 15),
      height: 1,
      fontWeight: FontWeight.w400,
      color: textGrey,
    );
  }

  // Pagination dots
  static BoxDecoration paginationDecoration({
    required BuildContext context,
    required bool isActive,
  }) {
    return BoxDecoration(
      color: isActive ? primaryBlue : const Color(0xFFDFE3E8),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
    );
  }

  // Bottom button
  static TextStyle nextButtonTextStyle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 16),
      fontWeight: FontWeight.w600,
    );
  }

  static ButtonStyle nextButtonStyle(BuildContext context) {
    return FilledButton.styleFrom(
      backgroundColor: AppColors.blueChinta,
      foregroundColor: Colors.white,
      textStyle: nextButtonTextStyle(context),
    );
  }

  // Header padding
  static EdgeInsets headerPadding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: AppDimensions.width(context, 10),
      vertical: AppDimensions.height(context, 2),
    );
  }

  // Bottom button padding
  static EdgeInsets bottomButtonPadding(
    BuildContext context,
    double screenHeight,
  ) {
    return EdgeInsets.fromLTRB(
      AppDimensions.width(context, 24),
      AppDimensions.height(context, 12),
      AppDimensions.width(context, 24),
      AppDimensions.height(context, screenHeight < 750 ? 12 : 25),
    );
  }
}
