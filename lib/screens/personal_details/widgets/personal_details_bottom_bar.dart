import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_button.dart';
import 'personal_details_shared_widgets.dart';

class PersonalDetailsBottomBar extends StatelessWidget {
  const PersonalDetailsBottomBar({
    super.key,
    required this.isEnabled,
    required this.isLoading,
    required this.onContinue,
  });

  final bool isEnabled;
  final bool isLoading;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Container(
      padding: EdgeInsets.fromLTRB(w(24), h(12), w(24), h(16)),
      decoration: BoxDecoration(
        color: AppColors.screenBackground,
        boxShadow: [
          BoxShadow(
            color: const Color(0x14000000),
            blurRadius: w(8),
            offset: Offset(0, -h(3)),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            label: 'Continue',
            onPressed: isEnabled ? onContinue : null,
            isLoading: isLoading,
            fontSize: 18,
            minimumHeight: 50,
          ),
          SizedBox(height: h(12)),
          const PersonalDetailsSecurityFooter(),
        ],
      ),
    );
  }
}
