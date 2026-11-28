import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import 'review_back_button.dart';

class LoanJourneyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const LoanJourneyAppBar({
    super.key,
    required this.title,
    this.actions = const [],
    this.backgroundColor = AppColors.white,
    this.centerTitle = false,
    this.titleSpacing,
    this.backIcon = Icons.arrow_back_ios_new_rounded,
    this.backIconColor = AppColors.darkText,
    this.backIconSize,
    this.showDivider = false,
    this.bottom,
    this.elevation = 0,
    this.scrolledUnderElevation = 0,
  });

  final Widget title;
  final List<Widget> actions;
  final Color backgroundColor;
  final bool centerTitle;
  final double? titleSpacing;
  final IconData backIcon;
  final Color backIconColor;
  final double? backIconSize;
  final bool showDivider;
  final PreferredSizeWidget? bottom;
  final double elevation;
  final double scrolledUnderElevation;

  PreferredSizeWidget? get _effectiveBottom {
    if (bottom != null) return bottom;
    if (!showDivider) return null;

    return const PreferredSize(
      preferredSize: Size.fromHeight(1),
      child: Divider(height: 1, color: AppColors.borderColor),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (_effectiveBottom?.preferredSize.height ?? 0),
  );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: elevation,
      scrolledUnderElevation: scrolledUnderElevation,
      centerTitle: centerTitle,
      titleSpacing: titleSpacing,
      leading: ReviewBackButton(
        icon: backIcon,
        color: backIconColor,
        size: backIconSize,
      ),
      title: title,
      actions: actions,
      bottom: _effectiveBottom,
    );
  }
}
