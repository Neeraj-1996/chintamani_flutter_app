import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../financial_document_styles.dart';

class RequiredDocumentsChecklist extends StatelessWidget {
  const RequiredDocumentsChecklist({
    super.key,
    required this.salarySlipsUploadedCount,
    required this.bankStatementUploaded,
  });

  final int salarySlipsUploadedCount;
  final bool bankStatementUploaded;

  @override
  Widget build(BuildContext context) {
    final slipsComplete = salarySlipsUploadedCount == 3;

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.checklistCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'REQUIRED CHECKLIST',
            style: FinancialDocumentStyles.checklistHeader(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '3 Consecutive Salary Slips',
                style: FinancialDocumentStyles.checklistItemLabel(context),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.stepPillDecoration(
                  context,
                ),
                child: Text(
                  '$salarySlipsUploadedCount / 3 Added',
                  style: FinancialDocumentStyles.checklistChipText(
                    context,
                    isComplete: slipsComplete,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Latest 6 Months Bank Statement',
                style: FinancialDocumentStyles.checklistItemLabel(context),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.stepPillDecoration(
                  context,
                ),
                child: Text(
                  bankStatementUploaded ? 'Added' : 'Pending',
                  style: FinancialDocumentStyles.checklistChipText(
                    context,
                    isComplete: bankStatementUploaded,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
