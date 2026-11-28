import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

import '../../../core/constants/app_colors.dart';

class OtpStyles {
  static const pagePadding = EdgeInsets.fromLTRB(22, 14, 22, 28);
  static const illustrationHeight = 190.0;
  static const buttonHeight = 50.0;

  static PinTheme get pinTheme => PinTheme(
    width: 48,
    height: 58,
    textStyle: const TextStyle(
      fontSize: 23,
      fontWeight: FontWeight.w700,
      color: AppColors.darkText,
    ),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: AppColors.borderColor),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08003B70),
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    ),
  );

  static PinTheme get focusedPinTheme => pinTheme.copyWith(
    decoration: BoxDecoration(
      color: AppColors.illustrationBackground,
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: AppColors.blueChinta, width: 1.3),
    ),
  );

  static PinTheme get submittedPinTheme => pinTheme.copyWith(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: AppColors.blueChinta),
    ),
  );

  static final primaryButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.blueChinta,
    foregroundColor: AppColors.white,
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static final maskedNumberDecoration = BoxDecoration(
    color: AppColors.illustrationBackground,
    borderRadius: BorderRadius.circular(30),
  );

  static final countdownDecoration = BoxDecoration(
    color: AppColors.illustrationBackground,
    borderRadius: BorderRadius.circular(18),
  );
}
