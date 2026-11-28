import 'package:material_ui/material_ui.dart';

import '../constants/app_dimensions.dart';
import '../constants/app_fonts.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.showArrow = false,
    this.backgroundColor = const Color(0xFF004C8D),
    this.foregroundColor = Colors.white,
    this.minimumHeight = 50,
    this.icon,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w600,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool showArrow;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double minimumHeight;
  final IconData? icon;
  final double fontSize;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontFamily: AppFonts.family,
      fontSize: AppDimensions.fontSize(context, fontSize),
      fontWeight: fontWeight,
    );

    final buttonChild = isLoading
        ? SizedBox.square(
            dimension: AppDimensions.width(context, 20),
            child: CircularProgressIndicator(
              color: foregroundColor,
              strokeWidth: 2,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppDimensions.fontSize(context, 20)),
                SizedBox(width: AppDimensions.width(context, 8)),
              ],
              Text(label, style: textStyle),
            ],
          );

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: isLoading ? null : onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: backgroundColor,
              foregroundColor: foregroundColor,
              minimumSize: Size.fromHeight(
                AppDimensions.height(context, minimumHeight),
              ),
              textStyle: textStyle,
            ),
            child: buttonChild,
          ),
        ),
        if (showArrow && !isLoading)
          Positioned(
            right: AppDimensions.width(context, 24),
            child: IgnorePointer(
              child: Icon(
                Icons.arrow_forward_rounded,
                color: foregroundColor,
                size: AppDimensions.fontSize(context, 30),
              ),
            ),
          ),
      ],
    );
  }
}
