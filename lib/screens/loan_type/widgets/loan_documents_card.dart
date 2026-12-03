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
      child: Material(
        color: Colors.transparent,
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: EdgeInsets.zero,
          leading: const LoanAssetIcon(
            asset: 'documents.png',
            fallback: Icons.description,
          ),
          title: Text('Documents Required', style: LoanStyles.label(context)),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontFamily: AppFonts.family,
              color: AppColors.secondaryText,
              fontSize: AppDimensions.fontSize(context, 10),
            ),
          ),
          children: [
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
      ),
    );
  }
}
