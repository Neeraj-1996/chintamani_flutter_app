import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../financial_document_models.dart';
import '../financial_document_styles.dart';

class FinancialSalarySlip {
  const FinancialSalarySlip({
    required this.slot,
    required this.title,
    required this.subtitle,
    required this.file,
    required this.error,
  });

  final FinancialDocSlot slot;
  final String title;
  final String subtitle;
  final PickedPdfInfo? file;
  final String? error;
}

class FinancialDocumentUploadSection extends StatelessWidget {
  const FinancialDocumentUploadSection({
    super.key,
    required this.bankStatement,
    required this.bankStatementError,
    required this.salarySlips,
    required this.onPickPdf,
  });

  final PickedPdfInfo? bankStatement;
  final String? bankStatementError;
  final List<FinancialSalarySlip> salarySlips;
  final ValueChanged<FinancialDocSlot> onPickPdf;

  Widget _buildBankStatementCard(BuildContext context) {
    final isUploaded = bankStatement != null;

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: AppDimensions.width(context, 38),
                height: AppDimensions.width(context, 38),
                decoration: FinancialDocumentStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  Icons.account_balance_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 20),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Latest 6-Month e-Statement',
                      style: FinancialDocumentStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 3)),
                    Text(
                      'Download your official e-Statement PDF directly from your netbanking app.',
                      style: FinancialDocumentStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          GestureDetector(
            onTap: () => onPickPdf(FinancialDocSlot.bankStatement),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 16),
                vertical: AppDimensions.height(context, 22),
              ),
              decoration: FinancialDocumentStyles.uploadDropZoneDecoration(
                context,
                isUploaded: isUploaded,
                hasError: bankStatementError != null,
              ),
              child: Column(
                children: [
                  Container(
                    width: AppDimensions.width(context, 44),
                    height: AppDimensions.width(context, 44),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isUploaded
                          ? Icons.check_circle_outline
                          : Icons.cloud_upload_outlined,
                      color: AppColors.white,
                      size: AppDimensions.width(context, 22),
                    ),
                  ),
                  SizedBox(height: AppDimensions.height(context, 12)),
                  Text(
                    isUploaded
                        ? '${bankStatement!.name} (${bankStatement!.formattedSize})'
                        : 'Upload PDF (e.g. HDFC_Statement_6M.pdf)',
                    textAlign: TextAlign.center,
                    style: FinancialDocumentStyles.dropZoneTitle(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 4)),
                  Text(
                    'PDF files only up to 2.5 MB • Official stamped e-Statements preferred',
                    textAlign: TextAlign.center,
                    style: FinancialDocumentStyles.dropZoneSubtitle(context),
                  ),
                  if (bankStatementError != null) ...[
                    SizedBox(height: AppDimensions.height(context, 8)),
                    Text(
                      bankStatementError!,
                      textAlign: TextAlign.center,
                      style: FinancialDocumentStyles.errorText(context),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalarySlipRow(
    BuildContext context,
    FinancialSalarySlip slip,
  ) {
    final isUploaded = slip.file != null;

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: FinancialDocumentStyles.slipRowDecoration(
        context,
        isUploaded: isUploaded,
        hasError: slip.error != null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 40),
                height: AppDimensions.width(context, 40),
                decoration: FinancialDocumentStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  isUploaded
                      ? Icons.description
                      : Icons.picture_as_pdf_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 20),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            slip.title,
                            style: FinancialDocumentStyles.slipTitle(context),
                          ),
                        ),
                        if (isUploaded) ...[
                          SizedBox(width: AppDimensions.width(context, 5)),
                          Icon(
                            Icons.check_circle,
                            size: AppDimensions.width(context, 15),
                            color: AppColors.blueChinta,
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 3)),
                    Text(
                      isUploaded
                          ? '${slip.file!.name}  •  ${slip.file!.formattedSize}'
                          : slip.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FinancialDocumentStyles.slipMeta(context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              isUploaded
                  ? OutlinedButton(
                      onPressed: () => onPickPdf(slip.slot),
                      style: FinancialDocumentStyles.replaceButtonStyle(
                        context,
                      ),
                      child: Text(
                        'Replace',
                        style: FinancialDocumentStyles.actionBtnText(
                          context,
                          isPrimary: false,
                        ),
                      ),
                    )
                  : ElevatedButton(
                      onPressed: () => onPickPdf(slip.slot),
                      style: FinancialDocumentStyles.addPdfButtonStyle(context),
                      child: Text(
                        '+ Add PDF',
                        style: FinancialDocumentStyles.actionBtnText(
                          context,
                          isPrimary: true,
                        ),
                      ),
                    ),
            ],
          ),
          if (slip.error != null) ...[
            SizedBox(height: AppDimensions.height(context, 8)),
            Text(
              slip.error!,
              style: FinancialDocumentStyles.errorText(context),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSalarySlips(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Monthly Income Proof',
          style: FinancialDocumentStyles.sectionTitle(context),
        ),
        SizedBox(height: AppDimensions.height(context, 2)),
        Text(
          'Upload your latest three salary payslips (Max 2.5 MB each)',
          style: FinancialDocumentStyles.sectionSubtitle(context),
        ),
        SizedBox(height: AppDimensions.height(context, 12)),
        _buildSalarySlipRow(context, salarySlips[0]),
        SizedBox(height: AppDimensions.height(context, 10)),
        _buildSalarySlipRow(context, salarySlips[1]),
        SizedBox(height: AppDimensions.height(context, 10)),
        _buildSalarySlipRow(context, salarySlips[2]),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildBankStatementCard(context),
        SizedBox(height: AppDimensions.height(context, 18)),
        _buildSalarySlips(context),
      ],
    );
  }
}
