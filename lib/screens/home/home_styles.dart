import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';

class HomeStyles {
  HomeStyles._();

  static TextStyle textStyle(
    BuildContext context, {
    double size = 13,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.darkText,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, size),
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // AppBar
  static TextStyle appBarTitle(BuildContext context) => textStyle(
    context,
    size: 18,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  // Hero Loan Gradient Card Styles
  static TextStyle heroBadgeText(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w700,
    color: AppColors.white,
    letterSpacing: 0.5,
  );

  static TextStyle heroRefIdText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w600,
    color: AppColors.white.withValues(alpha: 0.9),
    letterSpacing: 0.4,
  );

  static TextStyle heroCaptionText(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w600,
    color: AppColors.badgeBackground,
    letterSpacing: 0.6,
  );

  static TextStyle heroAmountText(BuildContext context) => textStyle(
    context,
    size: 28,
    weight: FontWeight.w800,
    color: AppColors.white,
  );

  static TextStyle heroMetaText(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w500,
    color: AppColors.white,
  );

  static TextStyle heroStatusText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w600,
    color: AppColors.white,
  );

  // Section Card Headers
  static TextStyle sectionTitle(BuildContext context) => textStyle(
    context,
    size: 15,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle sectionSubtitle(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  static TextStyle statusPillText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w600,
    color: AppColors.blueChinta,
  );

  // Loan Journey Gauge Styles
  static TextStyle gaugePercentText(BuildContext context) => textStyle(
    context,
    size: 26,
    weight: FontWeight.w800,
    color: AppColors.primaryText,
  );

  static TextStyle gaugeStatusLabel(BuildContext context) => textStyle(
    context,
    size: 10,
    weight: FontWeight.w700,
    color: AppColors.blueChinta,
    letterSpacing: 0.6,
  );

  static TextStyle infoNoteText(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w400,
    color: AppColors.darkText,
    height: 1.4,
  );

  // Milestones Timeline Styles
  static TextStyle milestoneTitle(
    BuildContext context, {
    required bool isActive,
    required bool isPending,
  }) => textStyle(
    context,
    size: 13,
    weight: FontWeight.w700,
    color: isActive
        ? AppColors.blueChinta
        : (isPending ? AppColors.secondaryText : AppColors.primaryText),
  );

  static TextStyle milestoneTime(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  static TextStyle milestoneSubtitle(
    BuildContext context, {
    required bool isActive,
  }) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w400,
    color: isActive ? AppColors.darkText : AppColors.secondaryText,
    height: 1.35,
  );

  static TextStyle activeBadgeText(BuildContext context) => textStyle(
    context,
    size: 9,
    weight: FontWeight.w700,
    color: AppColors.blueChinta,
    letterSpacing: 0.5,
  );

  static TextStyle estTimeText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w600,
    color: AppColors.blueChinta,
  );

  // Documents Required Card Styles
  static TextStyle docFormatChipText(BuildContext context) => textStyle(
    context,
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  static TextStyle primaryButtonText(BuildContext context) => textStyle(
    context,
    size: 14,
    weight: FontWeight.w600,
    color: AppColors.white,
  );

  // Need Help Card Styles
  static TextStyle helpTitle(BuildContext context) => textStyle(
    context,
    size: 14,
    weight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle helpSubtitle(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  static TextStyle talkButtonText(BuildContext context) => textStyle(
    context,
    size: 12,
    weight: FontWeight.w600,
    color: AppColors.blueChinta,
  );

  // Bottom Navigation Styles
  static TextStyle navLabel(BuildContext context, {required bool isSelected}) =>
      textStyle(
        context,
        size: 12,
        weight: isSelected ? FontWeight.w600 : FontWeight.w500,
        color: isSelected ? AppColors.white : AppColors.secondaryText,
      );

  // Decorations (Strictly using AppColors)
  static BoxDecoration heroGradientCardDecoration(BuildContext context) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.primaryText,
          AppColors.blueChinta,
          AppColors.primaryText,
        ],
        stops: [0.0, 0.55, 1.0],
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.primaryText.withValues(alpha: 0.22),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  static BoxDecoration whiteCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 20)),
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

  static BoxDecoration activeMilestoneBoxDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      border: Border.all(color: AppColors.badgeBackground, width: 1),
    );
  }

  static BoxDecoration gradientButtonDecoration(BuildContext context) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(AppDimensions.width(context, 12)),
      gradient: const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [AppColors.blueChinta, AppColors.primaryText],
      ),
    );
  }
}
