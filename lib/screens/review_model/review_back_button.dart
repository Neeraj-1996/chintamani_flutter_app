import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_dimensions.dart';
import 'review_modal.dart';

class ReviewBackButton extends StatelessWidget {
  const ReviewBackButton({
    super.key,
    this.icon = Icons.arrow_back_ios_new_rounded,
    this.color,
    this.size,
  });

  final IconData icon;
  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      onPressed: () => ReviewModal.show(context),
      icon: Icon(
        icon,
        color: color ?? Theme.of(context).colorScheme.onSurface,
        size: size ?? AppDimensions.fontSize(context, 20),
      ),
    );
  }
}
