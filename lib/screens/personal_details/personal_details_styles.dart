import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class PersonalDetailsStyles {
  PersonalDetailsStyles._();

  static double w(BuildContext context, double value) =>
      AppDimensions.width(context, value);

  static double h(BuildContext context, double value) =>
      AppDimensions.height(context, value);

  static TextStyle text(
    BuildContext context, {
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.primaryText,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: weight,
      color: color,
    );
  }

  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(w(context, 20)),
      border: Border.all(color: AppColors.borderColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.035),
          blurRadius: 5,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration iconBox(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(w(context, 12)),
    );
  }

  static BoxDecoration inputDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.lightblue.withValues(alpha: 0.45),
      borderRadius: BorderRadius.circular(w(context, 13)),
      border: Border.all(color: AppColors.borderColor, width: 1.2),
    );
  }

  static InputDecoration input(
    BuildContext context, {
    required String hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: text(context, size: 16, color: AppColors.secondaryText),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.lightblue.withValues(alpha: 0.45),
      contentPadding: EdgeInsets.symmetric(
        horizontal: w(context, 16),
        vertical: h(context, 18),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(w(context, 13)),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(w(context, 13)),
        borderSide: const BorderSide(color: AppColors.borderColor, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(w(context, 13)),
        borderSide: const BorderSide(color: AppColors.blueChinta, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(w(context, 13)),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(w(context, 13)),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
    );
  }

  static TextStyle appBarTitle(BuildContext context) {
    return text(
      context,
      size: 18,
      weight: FontWeight.w600,
      color: AppColors.darkText,
    );
  }

  static TextStyle sectionTitle(BuildContext context) {
    return text(
      context,
      size: 17,
      weight: FontWeight.w700,
      color: AppColors.darkText,
    );
  }

  static TextStyle label(BuildContext context) {
    return text(
      context,
      size: 14,
      weight: FontWeight.w500,
      color: AppColors.darkText,
    );
  }

  static TextStyle body(BuildContext context) {
    return text(context, size: 12, color: AppColors.secondaryText);
  }
}
