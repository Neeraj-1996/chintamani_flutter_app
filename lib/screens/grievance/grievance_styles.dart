import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class GrievanceStyles {
  static const Color pageBg = Color(0xFFF4F8FB);
  static const Color brandNavy = Color(0xFF004C8D);
  static const Color softBlueSurface = Color(0xFFEAF2F8);

  static BoxDecoration get headerIconCircle => BoxDecoration(
    color: softBlueSurface,
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: brandNavy.withValues(alpha: 0.06),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  );

  static BoxDecoration get formCard => BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.borderColor.withValues(alpha: 0.7)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.03),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ],
  );

  static BoxDecoration get phoneFieldContainer => BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.borderColor),
  );

  static BoxDecoration get footerNoticeBox => BoxDecoration(
    color: softBlueSurface,
    borderRadius: BorderRadius.circular(16),
  );

  static InputDecoration inputDecoration({
    required BuildContext context,
    required String hintText,
    required IconData prefixIcon,
    bool isMultiline = false,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontFamily: AppFonts.family,
        fontSize: 13,
        color: AppColors.secondaryText,
      ),
      filled: true,
      fillColor: AppColors.cardBackground,
      prefixIcon: isMultiline
          ? Padding(
              padding: EdgeInsets.only(
                left: AppDimensions.width(context, 14),
                right: AppDimensions.width(context, 10),
                bottom: AppDimensions.height(context, 56),
              ),
              child: Icon(
                prefixIcon,
                size: AppDimensions.fontSize(context, 18),
                color: AppColors.secondaryText,
              ),
            )
          : Icon(
              prefixIcon,
              size: AppDimensions.fontSize(context, 18),
              color: AppColors.secondaryText,
            ),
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
