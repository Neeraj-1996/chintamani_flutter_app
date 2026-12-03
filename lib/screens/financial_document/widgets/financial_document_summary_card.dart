import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../financial_document_styles.dart';

class FinancialDocumentSummaryCard extends StatelessWidget {
  const FinancialDocumentSummaryCard({
    super.key,
    required this.uploadedCount,
    required this.salarySlip1Uploaded,
    required this.salarySlip2Uploaded,
    required this.salarySlip3Uploaded,
    required this.bankStatementUploaded,
  });

  final int uploadedCount;
  final bool salarySlip1Uploaded;
  final bool salarySlip2Uploaded;
  final bool salarySlip3Uploaded;
  final bool bankStatementUploaded;

  Widget _buildMiniStatusTile(
    BuildContext context, {
    required String label,
    required bool isUploaded,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 10),
      ),
      decoration: FinancialDocumentStyles.statusMiniTileDecoration(
        context,
        isUploaded: isUploaded,
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.width(context, 22),
            height: AppDimensions.width(context, 22),
            decoration: BoxDecoration(
              color: isUploaded ? AppColors.blueChinta : AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isUploaded
                    ? AppColors.blueChinta
                    : AppColors.borderColor,
              ),
            ),
            child: Icon(
              isUploaded ? Icons.check : Icons.schedule,
              size: AppDimensions.width(context, 13),
              color: isUploaded ? AppColors.white : AppColors.secondaryText,
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 8)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FinancialDocumentStyles.miniTileTitle(context),
                ),
                Text(
                  isUploaded ? 'Uploaded' : 'Pending',
                  style: FinancialDocumentStyles.miniTileStatus(
                    context,
                    isUploaded: isUploaded,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final completionPercentage = (uploadedCount / 4 * 100).round();

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.cardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Documents',
                      style: FinancialDocumentStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 3)),
                    Text(
                      '$uploadedCount of 4 items verified and ready',
                      style: FinancialDocumentStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: AppDimensions.width(context, 46),
                height: AppDimensions.width(context, 46),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: uploadedCount / 4,
                      strokeWidth: 4,
                      backgroundColor: AppColors.lightblue,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.blueChinta,
                      ),
                    ),
                    Text(
                      '$completionPercentage%',
                      style: FinancialDocumentStyles.stepBadgeText(context),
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
                child: _buildMiniStatusTile(
                  context,
                  label: 'Salary Slip 01',
                  isUploaded: salarySlip1Uploaded,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Salary Slip 02',
                  isUploaded: salarySlip2Uploaded,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: [
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Salary Slip 03',
                  isUploaded: salarySlip3Uploaded,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Bank Statement',
                  isUploaded: bankStatementUploaded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
