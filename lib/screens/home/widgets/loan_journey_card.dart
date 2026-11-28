import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../home_styles.dart';
import '../home_dashboard_data.dart';

// import '../home_dashboard_data.dart';

class LoanJourneyCard extends StatelessWidget {
  final HomeDashboardData data;

  const LoanJourneyCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    final isDisbursed = data.statusLabel.trim().toLowerCase() == 'disbursed';
    final completionPercentage = isDisbursed
        ? data.emiCompletionPercentage
        : data.completionPercentage;
    final progress = ((completionPercentage ?? 0) / 100).clamp(0.0, 1.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(16)),
      decoration: HomeStyles.whiteCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isDisbursed ? 'Your EMI Journey' : 'Your Loan Journey',
                    style: HomeStyles.sectionTitle(context),
                  ),
                  SizedBox(height: h(3)),
                  Text(
                    isDisbursed
                        ? 'Repayment progress'
                        : 'Real-time credit evaluation',
                    style: HomeStyles.sectionSubtitle(context),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: w(10),
                  vertical: h(5),
                ),
                decoration: BoxDecoration(
                  color: AppColors.illustrationBackground,
                  borderRadius: BorderRadius.circular(w(20)),
                ),
                child: Text(
                  isDisbursed
                      ? '${completionPercentage ?? '—'}% Paid'
                      : '$completionPercentage% Completed',
                  style: HomeStyles.statusPillText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: h(20)),
          Center(
            child: SizedBox(
              width: w(150),
              height: w(150),
              child: CustomPaint(
                painter: _JourneyRingPainter(
                  progress: progress,
                  trackColor: AppColors.lightblue,
                  startColor: AppColors.badgeBackground,
                  endColor: AppColors.blueChinta,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${completionPercentage ?? '—'}%',
                        style: HomeStyles.gaugePercentText(context),
                      ),
                      SizedBox(height: h(2)),
                      Text(
                        isDisbursed
                            ? 'EMIs PAID'
                            : data.journeyStatusText.toUpperCase(),
                        style: HomeStyles.gaugeStatusLabel(context),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: h(18)),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(w(12)),
            decoration: BoxDecoration(
              color: AppColors.lightblue,
              borderRadius: BorderRadius.circular(w(12)),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: h(4)),
                  child: Container(
                    width: w(7),
                    height: w(7),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                SizedBox(width: w(10)),
                Expanded(
                  child: Text(
                    isDisbursed ? _emiProgressNote() : data.underwritingNote,
                    style: HomeStyles.infoNoteText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _emiProgressNote() {
    final paidCount = data.paidEmiCount;
    final totalCount = data.tenureMonths;
    if (paidCount == null || totalCount <= 0) {
      return 'EMI payment details are not available yet.';
    }

    final paid = paidCount.clamp(0, totalCount);
    return '$paid of $totalCount EMIs paid. ${totalCount - paid} remaining.';
  }
}

class _JourneyRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color startColor;
  final Color endColor;

  _JourneyRingPainter({
    required this.progress,
    required this.trackColor,
    required this.startColor,
    required this.endColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const strokeWidth = 14.0;
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    final activePaint = Paint()
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: 2 * math.pi,
        colors: [startColor, endColor, startColor],
        transform: const GradientRotation(startAngle),
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, activePaint);
  }

  @override
  bool shouldRepaint(covariant _JourneyRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
