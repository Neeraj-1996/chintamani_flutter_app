import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../kyc_verification_styles.dart';

class KycDocumentChecklist extends StatelessWidget {
  const KycDocumentChecklist({
    super.key,
    required this.selfieUploaded,
    required this.panUploaded,
    required this.aadhaarFrontUploaded,
    required this.aadhaarBackUploaded,
  });

  final bool selfieUploaded;
  final bool panUploaded;
  final bool aadhaarFrontUploaded;
  final bool aadhaarBackUploaded;

  int get _uploadedCount => [
    selfieUploaded,
    panUploaded,
    aadhaarFrontUploaded,
    aadhaarBackUploaded,
  ].where((uploaded) => uploaded).length;

  int get _percentage => ((_uploadedCount / 4) * 100).round();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: KycVerificationStyles.cardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 38),
                height: AppDimensions.width(context, 38),
                decoration: KycVerificationStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  Icons.fact_check_outlined,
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
                      'Document Checklist',
                      style: KycVerificationStyles.sectionHeading(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 2)),
                    Text(
                      '$_uploadedCount of 4 required documents verified',
                      style: KycVerificationStyles.sectionSubheading(context),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: AppDimensions.width(context, 44),
                height: AppDimensions.width(context, 44),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: _uploadedCount / 4,
                      strokeWidth: 4,
                      backgroundColor: AppColors.lightblue,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.blueChinta,
                      ),
                    ),
                    Text(
                      '$_percentage%',
                      style: KycVerificationStyles.stepBadgeText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Divider(height: 1, color: AppColors.borderColor),
          SizedBox(height: AppDimensions.height(context, 14)),
          Row(
            children: [
              Expanded(
                child: _ChecklistStepNode(
                  title: 'Selfie',
                  statusText: selfieUploaded ? 'Added' : 'Required',
                  isCompleted: selfieUploaded,
                  isNextPending: !selfieUploaded,
                ),
              ),
              Expanded(
                child: _ChecklistStepNode(
                  title: 'PAN Card',
                  statusText: panUploaded ? 'Verified' : 'Required',
                  isCompleted: panUploaded,
                  isNextPending: selfieUploaded && !panUploaded,
                ),
              ),
              Expanded(
                child: _ChecklistStepNode(
                  title: 'Aadhaar (F)',
                  statusText: aadhaarFrontUploaded ? 'Verified' : 'Required',
                  isCompleted: aadhaarFrontUploaded,
                  isNextPending:
                      selfieUploaded && panUploaded && !aadhaarFrontUploaded,
                ),
              ),
              Expanded(
                child: _ChecklistStepNode(
                  title: 'Aadhaar (B)',
                  statusText: aadhaarBackUploaded ? 'Verified' : 'Required',
                  isCompleted: aadhaarBackUploaded,
                  isNextPending:
                      selfieUploaded &&
                      panUploaded &&
                      aadhaarFrontUploaded &&
                      !aadhaarBackUploaded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChecklistStepNode extends StatelessWidget {
  const _ChecklistStepNode({
    required this.title,
    required this.statusText,
    required this.isCompleted,
    required this.isNextPending,
  });

  final String title;
  final String statusText;
  final bool isCompleted;
  final bool isNextPending;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: AppDimensions.width(context, 30),
          height: AppDimensions.width(context, 30),
          decoration: BoxDecoration(
            color: isCompleted
                ? AppColors.blueChinta
                : isNextPending
                ? AppColors.white
                : AppColors.lightblue,
            shape: BoxShape.circle,
            border: Border.all(
              color: isCompleted || isNextPending
                  ? AppColors.blueChinta
                  : AppColors.borderColor,
              width: 1.5,
            ),
          ),
          child: Icon(
            isCompleted
                ? Icons.check
                : isNextPending
                ? Icons.arrow_upward
                : Icons.lock_outline,
            size: AppDimensions.width(context, 15),
            color: isCompleted
                ? AppColors.white
                : isNextPending
                ? AppColors.blueChinta
                : AppColors.secondaryText,
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 6)),
        Text(
          title,
          style: KycVerificationStyles.checklistStepTitle(
            context,
            isHighlighted: isCompleted || isNextPending,
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 2)),
        Text(
          statusText,
          style: KycVerificationStyles.checklistStepStatus(
            context,
            isActive: isCompleted || isNextPending,
          ),
        ),
      ],
    );
  }
}
