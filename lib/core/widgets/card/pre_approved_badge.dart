
import 'package:material_ui/material_ui.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_fonts.dart';

class PreApprovedBadge extends StatelessWidget {
  final String title;

  const PreApprovedBadge({
    super.key,
    required this.title,
  });

  static const Color primaryBlue = Color(0xFF004C8D);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 10),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4F8),
        borderRadius: BorderRadius.circular(
          AppDimensions.width(context, 30),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: primaryBlue,
            size: AppDimensions.fontSize(context, 15),
          ),
          SizedBox(width: AppDimensions.width(context, 5)),
          Text(
            title,
            style: TextStyle(
              fontFamily: AppFonts.plusJakartaSans,
              fontSize: AppDimensions.fontSize(context, 10),
              fontWeight: FontWeight.w800,
              letterSpacing: AppDimensions.width(context, 0.7),
              color: primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}
