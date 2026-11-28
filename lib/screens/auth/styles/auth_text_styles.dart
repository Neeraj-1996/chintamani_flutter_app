import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';

class AuthTextStyles {
  static const pageTitle = TextStyle(
    color: AppColors.darkText,
    fontSize: 20,
    height: 1.18,
    fontWeight: FontWeight.w700,
  );

  static const pageSubtitle = TextStyle(
    color: AppColors.secondaryText,
    fontSize: 12,
    height: 1.12,
  );

  static const fieldLabel = TextStyle(
    color: AppColors.darkText,
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const countryCode = TextStyle(
    color: AppColors.darkText,
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const inputText = TextStyle(
    color: Color.fromARGB(255, 0, 0, 0),
    fontSize: 15,
  );

  static const inputHint = TextStyle(color: Color(0xFF9299A3), fontSize: 12);

  static const bodySmall = TextStyle(
    color: AppColors.secondaryText,
    fontSize: 12,
  );

  static const link = TextStyle(
    color: AppColors.blueChinta,
    fontSize: 14,
    decoration: TextDecoration.underline,
    fontWeight: FontWeight.w600,
  );

  static const primaryButton = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const otpTitle = TextStyle(
    color: AppColors.darkText,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static const otpDigit = TextStyle(
    fontSize: 23,
    fontWeight: FontWeight.w700,
    color: AppColors.darkText,
  );

  static const maskedNumber = TextStyle(
    color: AppColors.darkText,
    fontWeight: FontWeight.w700,
    fontSize: 15,
  );

  static const securityNote = TextStyle(
    color: AppColors.secondaryText,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.35,
  );
}
