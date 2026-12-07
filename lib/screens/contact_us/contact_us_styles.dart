import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class ContactUsStyles {
  static const Color pageBg = Color(0xFFF3F7FB);
  static const Color brandNavy = Color(0xFF004C8D);
  static const Color softBlueBadge = Color(0xFFE6F0F9);
  static const Color iconSurface = Color(0xFFEAF2F8);

  static BoxDecoration get backButtonDecoration => BoxDecoration(
    color: AppColors.cardBackground,
    shape: BoxShape.circle,
    border: Border.all(color: AppColors.borderColor.withValues(alpha: 0.8)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.03),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  );

  static BoxDecoration get brandBadgeDecoration => BoxDecoration(
    color: softBlueBadge,
    borderRadius: BorderRadius.circular(999),
  );

  static BoxDecoration get heroIconBox => BoxDecoration(
    color: iconSurface,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: brandNavy.withValues(alpha: 0.08)),
  );

  static BoxDecoration get formCard => BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.borderColor.withValues(alpha: 0.75)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.03),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ],
  );

  static InputDecoration inputDecoration({
    required BuildContext context,
    required String hintText,
    IconData? prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontFamily: AppFonts.family,
        fontSize: 13.5,
        color: AppColors.secondaryText,
      ),
      filled: true,
      fillColor: AppColors.cardBackground,
      prefixIcon: prefixIcon != null
          ? Icon(
              prefixIcon,
              size: AppDimensions.fontSize(context, 18),
              color: brandNavy,
            )
          : null,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 14),
        vertical: AppDimensions.height(context, 14),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: brandNavy, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1.4),
      ),
    );
  }

  static ButtonStyle get submitButtonStyle => ElevatedButton.styleFrom(
    backgroundColor: brandNavy,
    foregroundColor: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}
