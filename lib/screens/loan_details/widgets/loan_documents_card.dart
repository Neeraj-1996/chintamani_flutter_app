import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../loan_details_styles.dart';

class LoanDocumentsCard extends StatelessWidget {
  const LoanDocumentsCard({super.key});

  static const _documents = [
    _LoanDocument(title: 'Sanction Letter', meta: 'PDF • 1.2 MB'),
    _LoanDocument(title: 'Loan Agreement', meta: 'PDF • 2.8 MB'),
    _LoanDocument(title: 'Repayment Schedule', meta: 'PDF • 840 KB'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: LoanDetailsStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 34),
                height: AppDimensions.width(context, 34),
                decoration: LoanDetailsStyles.sectionIconDecoration(context),
                child: Icon(
                  Icons.folder_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  'Loan Documents',
                  style: LoanDetailsStyles.sectionTitle(context),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: LoanDetailsStyles.statusPillDecoration(context),
                child: Text(
                  '${_documents.length} Files Available',
                  style: LoanDetailsStyles.statusBadgeText(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          ..._documents.asMap().entries.map((entry) {
            final isLast = entry.key == _documents.length - 1;
            final document = entry.value;

            return Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppDimensions.height(context, 10),
              ),
              child: Container(
                padding: EdgeInsets.all(AppDimensions.width(context, 12)),
                decoration: LoanDetailsStyles.pdfTileDecoration(context),
                child: Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 38),
                      height: AppDimensions.width(context, 38),
                      decoration: BoxDecoration(
                        color: AppColors.badgeBackground,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.width(context, 10),
                        ),
                      ),
                      child: Icon(
                        Icons.picture_as_pdf_outlined,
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
                            document.title,
                            style: LoanDetailsStyles.docTitleText(context),
                          ),
                          SizedBox(height: AppDimensions.height(context, 2)),
                          Text(
                            document.meta,
                            style: LoanDetailsStyles.docMetaText(context),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.visibility_outlined,
                        size: AppDimensions.width(context, 19),
                        color: AppColors.secondaryText,
                      ),
                      onPressed: () {},
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(AppDimensions.width(context, 6)),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.download_outlined,
                        size: AppDimensions.width(context, 19),
                        color: AppColors.blueChinta,
                      ),
                      onPressed: () {},
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.all(AppDimensions.width(context, 6)),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _LoanDocument {
  const _LoanDocument({required this.title, required this.meta});

  final String title;
  final String meta;
}
