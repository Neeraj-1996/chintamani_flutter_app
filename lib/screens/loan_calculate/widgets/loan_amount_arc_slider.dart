import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_calculator_styles.dart';

class LoanAmountArcSlider extends StatefulWidget {
  const LoanAmountArcSlider({
    super.key,
    required this.amount,
    required this.minAmount,
    required this.maxAmount,
    required this.stepAmount,
    required this.formatCurrency,
    required this.onAmountChanged,
    required this.onDraggingChanged,
  });

  final double amount;
  final double minAmount;
  final double maxAmount;
  final double stepAmount;
  final String Function(double) formatCurrency;
  final ValueChanged<double> onAmountChanged;
  final ValueChanged<bool> onDraggingChanged;

  @override
  State<LoanAmountArcSlider> createState() => _LoanAmountArcSliderState();
}

class _LoanAmountArcSliderState extends State<LoanAmountArcSlider> {
  bool _isDragging = false;

  bool _isTouchNearArc(Offset position, Size size) {
    final center = Offset(size.width / 2, size.height * 0.72);
    final radius = math.min(size.width * 0.38, size.height * 0.62);
    final distance = (position - center).distance;
    return (distance - radius).abs() <= 32.0;
  }

  void _handleArcTouch(Offset position, Size size) {
    final center = Offset(size.width / 2, size.height * 0.72);
    final dx = position.dx - center.dx;
    final dy = position.dy - center.dy;
    final angle = math.atan2(dy, dx);

    const startAngle = math.pi * 0.97;
    const sweepAngle = math.pi * 1.06;

    double relativeAngle = (angle - startAngle) % (2 * math.pi);
    if (relativeAngle < 0) relativeAngle += 2 * math.pi;

    if (relativeAngle > sweepAngle) {
      final midDeadZone = sweepAngle + (2 * math.pi - sweepAngle) / 2;
      relativeAngle = relativeAngle < midDeadZone ? sweepAngle : 0.0;
    }

    final visualProgress = (relativeAngle / sweepAngle).clamp(0.22, 1.0);
    final normalized = ((visualProgress - 0.22) / 0.78).clamp(0.0, 1.0);
    widget.onAmountChanged(
      widget.minAmount + normalized * (widget.maxAmount - widget.minAmount),
    );
  }

  void _stopDragging() {
    if (!_isDragging) return;
    setState(() => _isDragging = false);
    widget.onDraggingChanged(false);
  }

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    final progress =
        ((widget.amount - widget.minAmount) /
                (widget.maxAmount - widget.minAmount))
            .clamp(0.0, 1.0);
    final visualProgress = 0.22 + (progress * 0.78);

    return SizedBox(
      height: h(195),
      width: double.infinity,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, h(195));
          return Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (event) {
              if (_isTouchNearArc(event.localPosition, size)) {
                setState(() => _isDragging = true);
                widget.onDraggingChanged(true);
                _handleArcTouch(event.localPosition, size);
              }
            },
            onPointerMove: (event) {
              if (_isDragging) {
                _handleArcTouch(event.localPosition, size);
              }
            },
            onPointerUp: (_) => _stopDragging(),
            onPointerCancel: (_) => _stopDragging(),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: size,
                  painter: _LoanArcPainter(
                    progress: visualProgress,
                    activeColor: AppColors.blueChinta,
                    trackColor: AppColors.illustrationBackground,
                  ),
                ),
                Positioned(
                  top: h(56),
                  child: Column(
                    children: [
                      Text(
                        'SELECTED PRINCIPAL',
                        style: LoanCalculatorStyles.principalLabel(context),
                      ),
                      SizedBox(height: h(4)),
                      Text(
                        widget.formatCurrency(widget.amount),
                        style: LoanCalculatorStyles.principalAmount(context),
                      ),
                      SizedBox(height: h(8)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _CircleStepButton(
                            width: w,
                            icon: Icons.remove,
                            onTap: () => widget.onAmountChanged(
                              widget.amount - widget.stepAmount,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: w(12)),
                            child: Text(
                              '± ${widget.formatCurrency(widget.stepAmount)}',
                              style: LoanCalculatorStyles.stepHint(context),
                            ),
                          ),
                          _CircleStepButton(
                            width: w,
                            icon: Icons.add,
                            onTap: () => widget.onAmountChanged(
                              widget.amount + widget.stepAmount,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CircleStepButton extends StatelessWidget {
  const _CircleStepButton({
    required this.width,
    required this.icon,
    required this.onTap,
  });

  final double Function(double) width;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width(30),
        height: width(30),
        decoration: const BoxDecoration(
          color: AppColors.illustrationBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: width(16), color: AppColors.blueChinta),
      ),
    );
  }
}

class _LoanArcPainter extends CustomPainter {
  _LoanArcPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.72);
    final radius = math.min(size.width * 0.38, size.height * 0.62);
    const strokeWidth = 10.0;
    const startAngle = math.pi * 0.97;
    const sweepAngle = math.pi * 1.06;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, startAngle, sweepAngle, false, trackPaint);

    final dotPaint = Paint()
      ..color = const Color(0xFFB8C4D9)
      ..style = PaintingStyle.fill;

    for (final fraction in [0.5, 0.75, 1.0]) {
      final dotAngle = startAngle + (sweepAngle * fraction);
      final dotOffset = Offset(
        center.dx + radius * math.cos(dotAngle),
        center.dy + radius * math.sin(dotAngle),
      );
      canvas.drawCircle(dotOffset, 2.2, dotPaint);
    }

    final activeSweep = sweepAngle * progress.clamp(0.0, 1.0);
    canvas.drawArc(rect, startAngle, activeSweep, false, activePaint);

    final thumbAngle = startAngle + activeSweep;
    final thumbCenter = Offset(
      center.dx + radius * math.cos(thumbAngle),
      center.dy + radius * math.sin(thumbAngle),
    );

    canvas.drawCircle(thumbCenter, 9, Paint()..color = AppColors.white);
    canvas.drawCircle(
      thumbCenter,
      9,
      Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5,
    );
  }

  @override
  bool shouldRepaint(covariant _LoanArcPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
