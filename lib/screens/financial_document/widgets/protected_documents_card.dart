import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../financial_document_styles.dart';

class ProtectedDocumentsCard extends StatelessWidget {
  const ProtectedDocumentsCard({
    super.key,
    required this.salaryPasswordController,
    required this.bankPasswordController,
    required this.obscureSalaryPassword,
    required this.obscureBankPassword,
    required this.onToggleSalaryPassword,
    required this.onToggleBankPassword,
  });

  final TextEditingController salaryPasswordController;
  final TextEditingController bankPasswordController;
  final bool obscureSalaryPassword;
  final bool obscureBankPassword;
  final VoidCallback onToggleSalaryPassword;
  final VoidCallback onToggleBankPassword;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 38),
                height: AppDimensions.width(context, 38),
                decoration: FinancialDocumentStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  Icons.vpn_key_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 19),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Protected Documents',
                      style: FinancialDocumentStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 2)),
                    Text(
                      'Some of your PDF files may be password protected.',
                      style: FinancialDocumentStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 16)),
          AppTextFormField(
            label: 'Salary Slip PDF Password (Optional)',
            hint: 'e.g. EMP1234 or DOB (DDMMYYYY)',
            controller: salaryPasswordController,
            icon: Icons.lock_outline,
            obscureText: obscureSalaryPassword,
            isRequired: false,
            suffixIcon: IconButton(
              icon: Icon(
                obscureSalaryPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.secondaryText,
                size: AppDimensions.width(context, 19),
              ),
              onPressed: onToggleSalaryPassword,
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          AppTextFormField(
            label: 'Bank Statement PDF Password (Optional)',
            hint: 'e.g. First 4 letters + PAN/DOB',
            controller: bankPasswordController,
            icon: Icons.lock_outline,
            obscureText: obscureBankPassword,
            isRequired: false,
            suffixIcon: IconButton(
              icon: Icon(
                obscureBankPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.secondaryText,
                size: AppDimensions.width(context, 19),
              ),
              onPressed: onToggleBankPassword,
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: FinancialDocumentStyles.privacyNoticeDecoration(
              context,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  size: AppDimensions.width(context, 16),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 8)),
                Expanded(
                  child: Text(
                    'Your document passwords are used securely by our automated system strictly for processing and verification. Never stored in plain text.',
                    style: FinancialDocumentStyles.privacyText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
