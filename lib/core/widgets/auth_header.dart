import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, this.showRegisteredLabel = false});

  final bool showRegisteredLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppAssets.authLogo,
                height: 35,
                fit: BoxFit.contain,
                alignment: Alignment.centerLeft,
              ),
              if (showRegisteredLabel) ...[
                const SizedBox(height: 4),
                // const Text(
                //   'RBI REGISTERED NBFC',
                //   style: TextStyle(
                //     color: AppColors.secondaryText,
                //     fontSize: 13,
                //     letterSpacing: .4,
                //     fontWeight: FontWeight.w500,
                //   ),
                // ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        const TrustedBadge(compact: true),
      ],
    );
  }
}

class TrustedBadge extends StatelessWidget {
  const TrustedBadge({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 5 : 7,
      ),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_user_rounded,
              color: AppColors.blueChinta, size: 10),
          const SizedBox(width: 7),
          Text(
            compact ? 'Trusted Partner' : 'Trusted Lending Partner',
            style: const TextStyle(
              color: AppColors.primaryText,
              fontWeight: FontWeight.w600,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
