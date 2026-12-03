import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../financial_document_styles.dart';

class FinancialDocumentBottomBar extends StatelessWidget {
  const FinancialDocumentBottomBar({
    super.key,
    required this.uploadedCount,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final int uploadedCount;
  final bool isSubmitting;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final remaining = 4 - uploadedCount;
    final isReadyToSubmit = uploadedCount == 4;

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 10),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: FinancialDocumentStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 7),
                      height: AppDimensions.width(context, 7),
                      decoration: const BoxDecoration(
                        color: AppColors.blueChinta,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Text(
                      '$uploadedCount of 4 documents ready • $remaining left',
                      style: FinancialDocumentStyles.bottomStatusText(context),
                    ),
                  ],
                ),
                Text(
                  'Chintamani Finlease',
                  style: FinancialDocumentStyles.bottomBrandText(context),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 10)),
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: isReadyToSubmit && !isSubmitting ? onSubmit : null,
                style: FinancialDocumentStyles.primarySubmitButtonStyle(
                  context,
                  isEnabled: isReadyToSubmit && !isSubmitting,
                ),
                child: isSubmitting
                    ? SizedBox(
                        width: AppDimensions.width(context, 20),
                        height: AppDimensions.width(context, 20),
                        child: const CircularProgressIndicator(
                          color: AppColors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Submit Documents',
                            style: FinancialDocumentStyles.ctaButtonText(
                              context,
                            ),
                          ),
                          SizedBox(width: AppDimensions.width(context, 8)),
                          Icon(
                            Icons.arrow_forward,
                            size: AppDimensions.width(context, 18),
                            color: AppColors.white,
                          ),
                        ],
                      ),
              ),
            ),
            SizedBox(height: AppDimensions.height(context, 8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: AppDimensions.width(context, 12),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Flexible(
                  child: Text(
                    'RBI Regulated NBFC Partner • 256-Bit SSL Protected Submission',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FinancialDocumentStyles.footerCaptionText(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
