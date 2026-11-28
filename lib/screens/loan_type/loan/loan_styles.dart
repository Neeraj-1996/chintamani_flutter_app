import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';

class LoanStyles {
  LoanStyles._();

  static EdgeInsets pagePadding(BuildContext context) =>
      EdgeInsets.symmetric(horizontal: AppDimensions.width(context, 16));

  static double cardRadius(BuildContext context) =>
      AppDimensions.width(context, 14);

  static BoxDecoration card(
    BuildContext context, {
    Color color = AppColors.cardBackground,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(cardRadius(context)),
      border: Border.all(
        color: AppColors.borderColor,
        width: AppDimensions.width(context, 0.6),
      ),
    );
  }

  static TextStyle heading(BuildContext context, {double size = 18}) {
    return TextStyle(
      fontFamily: AppFonts.family,
      color: AppColors.primaryText,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle body(BuildContext context, {double size = 14}) {
    return TextStyle(
      fontFamily: AppFonts.family,
      color: AppColors.secondaryText,
      fontSize: AppDimensions.fontSize(context, size),
      height: 1.45,
    );
  }

  static TextStyle label(BuildContext context, {double size = 16}) {
    return TextStyle(
      fontFamily: AppFonts.family,
      color: AppColors.darkText,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: FontWeight.w600,
    );
  }

  static ButtonStyle primaryButton(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.blueChinta,
      foregroundColor: AppColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardRadius(context)),
      ),
    );
  }

  static InputDecoration inputDecoration(
    BuildContext context, {
    required String hint,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: AppFonts.family,
        color: AppColors.secondaryText,
      ),
      filled: true,
      fillColor: AppColors.cardBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(cardRadius(context)),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(cardRadius(context)),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(cardRadius(context)),
        borderSide: BorderSide(
          color: AppColors.blueChinta,
          width: AppDimensions.width(context, 1.5),
        ),
      ),
    );
  }
}
