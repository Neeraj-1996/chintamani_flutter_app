import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_fonts.dart';

class AppPageHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppPageHeader({
    super.key,
    required this.title,
    this.onBack,
    this.showBack = true,
    this.centerTitle = false,
    this.showDivider = false,
    this.backgroundColor,
    this.titleColor,
    this.backIconColor,
  });

  final String title;
  final VoidCallback? onBack;
  final bool showBack;
  final bool centerTitle;
  final bool showDivider;
  final Color? backgroundColor;
  final Color? titleColor;
  final Color? backIconColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? AppColors.screenBackground;
    final fg = titleColor ?? AppColors.primaryText;
    final iconColor = backIconColor ?? AppColors.darkText;

    return AppBar(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: centerTitle,
      leading: showBack
          ? IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: iconColor,
                size: AppDimensions.fontSize(context, 20),
              ),
              onPressed: onBack ?? () => Navigator.maybePop(context),
            )
          : null,
      title: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.family,
          color: fg,
          fontSize: AppDimensions.fontSize(context, centerTitle ? 18 : 16),
          fontWeight: FontWeight.w700,
        ),
      ),
      bottom: showDivider
          ? PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(
                height: 1,
                thickness: 1,
                color: AppColors.borderColor.withValues(alpha: 0.5),
              ),
            )
          : null,
    );
  }
}
