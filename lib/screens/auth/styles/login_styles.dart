import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import 'auth_text_styles.dart';

class LoginStyles {
  static const pagePadding = EdgeInsets.fromLTRB(22, 14, 22, 28);
  static const illustrationHeight = 200.0;
  static const inputHeight = 60.0;
  static const buttonHeight = 50.0;

  static const mobileInputDecoration = InputDecoration(
    counterText: '',
    hintText: 'Enter Mobile Number',
    hintStyle: AuthTextStyles.inputHint,
    border: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(horizontal: 5),
  );

  static final mobileInputContainer = BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: AppColors.borderColor),
    boxShadow: const [
      BoxShadow(color: Color(0x08003B70), blurRadius: 12, offset: Offset(0, 4)),
    ],
  );

  static final checkboxShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(7),
  );

  static final primaryButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.blueChinta,
    disabledBackgroundColor: AppColors.badgeBackground,
    foregroundColor: AppColors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );
}
