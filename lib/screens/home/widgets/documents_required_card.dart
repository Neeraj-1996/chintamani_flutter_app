import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/routes/app_routes.dart';
import '../home_styles.dart';
import '../home_dashboard_data.dart';

// import '../home_dashboard_data.dart';

class DocumentsRequiredCard extends StatelessWidget {
  final HomeDashboardData data;
  final VoidCallback? onUploadDocuments;

  const DocumentsRequiredCard({
    super.key,
    required this.data,
    this.onUploadDocuments,
  });

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);
    final canUploadDocuments =
        data.statusLabel.trim().toLowerCase() == 'pending' &&
        !data.documentsUploaded;

    return Container(
      width: double.infinity,
      decoration: HomeStyles.whiteCardDecoration(context),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            height: 3.5,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.badgeBackground, AppColors.blueChinta],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(w(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: w(40),
                      height: w(40),
                      decoration: BoxDecoration(
                        color: AppColors.illustrationBackground,
                        borderRadius: BorderRadius.circular(w(12)),
                      ),
                      child: Icon(
                        Icons.cloud_upload_outlined,
                        size: w(20),
                        color: AppColors.blueChinta,
                      ),
                    ),
                    SizedBox(width: w(12)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  data.requiredDocTitle,
                                  style: HomeStyles.sectionTitle(context),
                                ),
                              ),
                              SizedBox(width: w(6)),
                              Container(
                                width: w(7),
                                height: w(7),
                                decoration: const BoxDecoration(
                                  color: AppColors.blueChinta,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: h(4)),
                          Text(
                            data.requiredDocSubtitle,
                            style: HomeStyles.sectionSubtitle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h(14)),
                Wrap(
                  spacing: w(8),
                  runSpacing: h(8),
                  children: [
                    _buildFormatChip(context, w, h, 'PDF, JPEG ≤ 10MB'),
                    _buildFormatChip(context, w, h, 'e-Passbook allowed'),
                  ],
                ),
                SizedBox(height: h(14)),
                if (canUploadDocuments)
                  GestureDetector(
                    onTap:
                        onUploadDocuments ??
                        () => Navigator.pushNamed(
                          context,
                          AppRoutes.basicDetails,
                        ),
                    child: Container(
                      width: double.infinity,
                      height: h(50),
                      decoration: HomeStyles.gradientButtonDecoration(context),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Upload Documents',
                            style: HomeStyles.primaryButtonText(context),
                          ),
                          SizedBox(width: w(8)),
                          Icon(
                            Icons.arrow_forward,
                            size: w(17),
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormatChip(
    BuildContext context,
    double Function(double) w,
    double Function(double) h,
    String label,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: w(10), vertical: h(5)),
      decoration: BoxDecoration(
        color: AppColors.lightblue,
        borderRadius: BorderRadius.circular(w(6)),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Text(label, style: HomeStyles.docFormatChipText(context)),
    );
  }
}
