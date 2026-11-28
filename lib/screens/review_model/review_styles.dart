import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class ReviewStyles {
  ReviewStyles._();

  // Brand Palette Tokens
  static const Color primaryBlue = AppColors.blueChinta; // #004C8D
  static const Color primaryText = AppColors.primaryText; // #003B70
  static const Color secondaryText = AppColors.secondaryText; // #5D6D87
  static const Color screenBackground = AppColors.screenBackground; // #F8F9FE
  static const Color cardBackground = AppColors.cardBackground; // #FFFFFF
  static const Color illustrationBackground =
      AppColors.illustrationBackground; // #EEF2FF
  static const Color border = AppColors.borderColor; // #E8ECF4
  static const Color selectedBackground = AppColors.badgeBackground; // #D4E4FF
  static const Color successGreen = Color(0xFF16A34A);
  static const Color successSoftBg = Color(0xFFDCFCE7);

  static List<BoxShadow> softCardShadow() {
    return [
      BoxShadow(
        color: primaryBlue.withValues(alpha: 0.05),
        blurRadius: 10,
        offset: const Offset(0, 3),
      ),
    ];
  }

  // ==================== DECORATIONS ====================
  static BoxDecoration sheetContainerDecoration(BuildContext context) {
    return BoxDecoration(
      color: screenBackground,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDimensions.width(context, 24)),
      ),
    );
  }

  static BoxDecoration dragHandleDecoration() {
    return BoxDecoration(
      color: border,
      borderRadius: BorderRadius.circular(10),
    );
  }

  static BoxDecoration headerIconCircleDecoration() {
    return BoxDecoration(
      color: illustrationBackground,
      shape: BoxShape.circle,
      border: Border.all(color: selectedBackground, width: 1.5),
    );
  }

  static BoxDecoration optionCardDecoration(
    BuildContext context, {
    required bool isSelected,
  }) {
    return BoxDecoration(
      color: isSelected
          ? selectedBackground.withValues(alpha: 0.45)
          : cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 15)),
      border: Border.all(
        color: isSelected ? primaryBlue : border,
        width: isSelected ? 1.6 : 1.0,
      ),
      boxShadow: isSelected ? [] : softCardShadow(),
    );
  }

  static BoxDecoration optionIconBoxDecoration(
    BuildContext context, {
    required bool isSelected,
  }) {
    return BoxDecoration(
      color: isSelected ? primaryBlue : illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 10)),
    );
  }

  static BoxDecoration radioOuterDecoration({required bool isSelected}) {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: isSelected ? primaryBlue : cardBackground,
      border: Border.all(
        color: isSelected ? primaryBlue : secondaryText.withValues(alpha: 0.45),
        width: 1.8,
      ),
    );
  }

  static BoxDecoration errorBannerDecoration(BuildContext context) {
    return BoxDecoration(
      color: Colors.red.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
    );
  }

  static BoxDecoration successOuterCircleDecoration() {
    return BoxDecoration(
      color: successSoftBg,
      shape: BoxShape.circle,
      border: Border.all(color: successGreen.withValues(alpha: 0.25), width: 2),
    );
  }

  static BoxDecoration successInnerCircleDecoration() {
    return const BoxDecoration(color: successGreen, shape: BoxShape.circle);
  }

  static InputDecoration feedbackTextFieldDecoration(BuildContext context) {
    final radius = BorderRadius.circular(AppDimensions.width(context, 14));
    return InputDecoration(
      hintText: 'Tell us more about your experience...',
      hintStyle: TextStyle(
        fontFamily: AppFonts.family,
        fontSize: AppDimensions.fontSize(context, 13),
        color: secondaryText,
      ),
      filled: true,
      fillColor: cardBackground,
      contentPadding: EdgeInsets.all(AppDimensions.width(context, 14)),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: border, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: primaryBlue, width: 1.5),
      ),
    );
  }

  static ButtonStyle stayButtonStyle(BuildContext context) {
    return OutlinedButton.styleFrom(
      foregroundColor: primaryBlue,
      backgroundColor: cardBackground,
      side: const BorderSide(color: primaryBlue, width: 1.4),
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.height(context, 14),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
      ),
    );
  }

  static ButtonStyle submitButtonStyle(
    BuildContext context, {
    required bool isEnabled,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: isEnabled
          ? primaryBlue
          : primaryBlue.withValues(alpha: 0.4),
      disabledBackgroundColor: primaryBlue.withValues(alpha: 0.4),
      foregroundColor: cardBackground,
      disabledForegroundColor: cardBackground.withValues(alpha: 0.85),
      elevation: 0,
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.height(context, 14),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 13)),
      ),
    );
  }

  // ==================== TEXT STYLES ====================
  static TextStyle modalHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 20),
      fontWeight: FontWeight.w800,
      color: primaryText,
    );
  }

  static TextStyle modalSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13),
      fontWeight: FontWeight.w400,
      color: secondaryText,
      height: 1.35,
    );
  }

  static TextStyle optionLabel(
    BuildContext context, {
    required bool isSelected,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
      color: isSelected ? primaryBlue : primaryText,
    );
  }

  static TextStyle textFieldInput(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      color: primaryText,
      height: 1.4,
    );
  }

  static TextStyle charCounterText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 11),
      fontWeight: FontWeight.w500,
      color: secondaryText,
    );
  }

  static TextStyle stayButtonText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w700,
      color: primaryBlue,
    );
  }

  static TextStyle submitButtonText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 14),
      fontWeight: FontWeight.w700,
      color: cardBackground,
    );
  }

  static TextStyle errorText(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 12),
      fontWeight: FontWeight.w600,
      color: Colors.red,
    );
  }

  static TextStyle successHeading(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 20),
      fontWeight: FontWeight.w800,
      color: primaryText,
    );
  }

  static TextStyle successSubtitle(BuildContext context) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, 13.5),
      color: secondaryText,
      height: 1.4,
    );
  }
}
