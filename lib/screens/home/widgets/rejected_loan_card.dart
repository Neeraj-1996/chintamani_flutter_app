import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../home_dashboard_data.dart';
import '../home_styles.dart';

class RejectedLoanCard extends StatelessWidget {
  final HomeDashboardData data;

  const RejectedLoanCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    // Falls back to "Document verification failed" if no custom reason is in data
    final reason = data.underwritingNote.trim().isNotEmpty
        ? data.underwritingNote
        : 'Document verification failed';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(14)),
      decoration: HomeStyles.whiteCardDecoration(context),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: w(16), vertical: h(18)),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1F2),
          borderRadius: BorderRadius.circular(w(16)),
          border: Border.all(color: const Color(0xFFFECDD3), width: 1.2),
        ),
        child: Row(
          children: [
            // Rounded red square icon box
            Container(
              width: w(46),
              height: w(46),
              decoration: BoxDecoration(
                color: const Color(0xFFF43F5E),
                borderRadius: BorderRadius.circular(w(14)),
              ),
              child: Icon(
                Icons.close_rounded,
                color: AppColors.white,
                size: w(24),
              ),
            ),
            SizedBox(width: w(14)),

            // Title & Rejection Reason
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Your loan is rejected',
                    style: HomeStyles.sectionTitle(context).copyWith(
                      fontSize: w(16),
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                      height: 1.25,
                    ),
                  ),
                  SizedBox(height: h(4)),
                  Text(
                    reason,
                    style: HomeStyles.sectionSubtitle(context).copyWith(
                      fontSize: w(13),
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFFBE123C),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: w(10)),

            // REJECTED Status Pill
            Container(
              padding: EdgeInsets.symmetric(horizontal: w(12), vertical: h(6)),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE4E6),
                borderRadius: BorderRadius.circular(w(20)),
                border: Border.all(color: const Color(0xFFFECDD3), width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: w(6),
                    height: w(6),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF43F5E),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: w(6)),
                  Text(
                    'REJECTED',
                    style: HomeStyles.statusPillText(context).copyWith(
                      fontSize: w(10.5),
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                      color: const Color(0xFFBE123C),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
