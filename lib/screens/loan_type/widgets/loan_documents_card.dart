import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_fonts.dart';
import '../loan/loan_styles.dart';
import 'loan_asset_icon.dart';
import 'loan_document_row.dart';

class LoanDocumentData {
  const LoanDocumentData({
    required this.icon,
    required this.fallback,
    required this.text,
  });

  final String icon;
  final IconData fallback;
  final String text;
}

class LoanDocumentsCard extends StatelessWidget {
  const LoanDocumentsCard({
    super.key,
    required this.documents,
    required this.subtitle,
  });

  final List<LoanDocumentData> documents;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: LoanStyles.card(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LoanAssetIcon(
                asset: 'documents.png',
                fallback: Icons.description,
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Documents Required',
                      style: LoanStyles.label(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 2)),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: AppFonts.family,
                        color: AppColors.secondaryText,
                        fontSize: AppDimensions.fontSize(context, 10),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.blueChinta,
                size: AppDimensions.fontSize(context, 24),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          ...documents.map(
            (doc) => LoanDocumentRow(
              icon: doc.icon,
              fallback: doc.fallback,
              text: doc.text,
            ),
          ),
        ],
      ),
    );
  }
}
