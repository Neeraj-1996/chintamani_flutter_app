import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';

enum AlertType { success, error, warning, info }

class AlertHandler {
  AlertHandler._();

  static void showSnackBar(
    BuildContext context, {
    required String message,
    AlertType type = AlertType.info,
  }) {
    if (!context.mounted) return;

    final Color bgColor;
    final IconData icon;

    switch (type) {
      case AlertType.success:
        bgColor = AppColors.blueChinta;
        icon = Icons.check_circle_outline;
        break;
      case AlertType.error:
        bgColor = Colors.red;
        icon = Icons.error_outline;
        break;
      case AlertType.warning:
        bgColor = AppColors.primaryText;
        icon = Icons.warning_amber_rounded;
        break;
      case AlertType.info:
        bgColor = AppColors.darkText;
        icon = Icons.info_outline;
        break;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: bgColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Row(
            children: [
              Icon(icon, color: AppColors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontFamily: AppFonts.family,
                    color: AppColors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
