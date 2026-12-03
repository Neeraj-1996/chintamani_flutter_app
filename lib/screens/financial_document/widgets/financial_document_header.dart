import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../financial_document_styles.dart';

class FinancialDocumentProgressHeader extends StatelessWidget {
  const FinancialDocumentProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 10),
                vertical: AppDimensions.height(context, 5),
              ),
              decoration: FinancialDocumentStyles.stepPillDecoration(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppDimensions.width(context, 6),
                    height: AppDimensions.width(context, 6),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Text(
                    'STEP 6 OF 6 • INCOME VERIFICATION',
                    style: FinancialDocumentStyles.stepBadgeText(context),
                  ),
                ],
              ),
            ),
            Text(
              '80% Complete',
              style: FinancialDocumentStyles.stepPercentText(context),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 8)),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: 0.8,
            minHeight: AppDimensions.height(context, 5),
            backgroundColor: AppColors.badgeBackground,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.blueChinta,
            ),
          ),
        ),
      ],
    );
  }
}

class FinancialDocumentHeroBanner extends StatelessWidget {
  const FinancialDocumentHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: FinancialDocumentStyles.heroCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.heroPillDecoration(
                  context,
                ),
                child: Text(
                  'LOAN APPLICATION',
                  style: FinancialDocumentStyles.heroBadgeText(context),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.heroPillDecoration(
                  context,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: AppDimensions.width(context, 12),
                      color: AppColors.white,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      '100% Encrypted',
                      style: FinancialDocumentStyles.heroBadgeText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Let’s complete\nyour financial\nprofile',
                      style: FinancialDocumentStyles.heroTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 8)),
                    Text(
                      'Upload your income documents to move one step closer to instant disbursement.',
                      style: FinancialDocumentStyles.heroSubtitle(context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Container(
                width: AppDimensions.width(context, 88),
                height: AppDimensions.width(context, 88),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.width(context, 16),
                  ),
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.22),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.picture_as_pdf_outlined,
                      color: AppColors.white,
                      size: AppDimensions.width(context, 30),
                    ),
                    SizedBox(height: AppDimensions.height(context, 6)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.width(context, 8),
                        vertical: AppDimensions.height(context, 2),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'PDF ONLY',
                        style: FinancialDocumentStyles.stepBadgeText(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Divider(height: 1, color: AppColors.white.withValues(alpha: 0.18)),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: [
              Icon(
                Icons.bolt_outlined,
                size: AppDimensions.width(context, 15),
                color: AppColors.white,
              ),
              SizedBox(width: AppDimensions.width(context, 6)),
              Expanded(
                child: Text(
                  'Automated instant parsing in < 30 seconds',
                  style: FinancialDocumentStyles.heroFooterText(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
