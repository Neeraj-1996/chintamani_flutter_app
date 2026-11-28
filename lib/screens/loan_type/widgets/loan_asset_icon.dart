import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class LoanAssetIcon extends StatelessWidget {
  const LoanAssetIcon({
    super.key,
    required this.asset,
    required this.fallback,
    this.boxSize = 36,
    this.size = 40,
  });

  final String asset;
  final IconData fallback;
  final double boxSize;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scaledBoxSize = AppDimensions.width(context, boxSize);
    final scaledSize = AppDimensions.fontSize(context, size);
    final candidates = asset.contains('/')
        ? <String>[asset]
        : <String>['assets/icons/$asset', 'assets/images/$asset', asset];

    Widget buildCandidate(int index) {
      if (index >= candidates.length) {
        return Icon(fallback, size: scaledSize, color: AppColors.blueChinta);
      }
      return Image.asset(
        candidates[index],
        width: scaledSize,
        height: scaledSize,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => buildCandidate(index + 1),
      );
    }

    return SizedBox(
      width: scaledBoxSize,
      height: scaledBoxSize,
      child: Center(child: buildCandidate(0)),
    );
  }
}
