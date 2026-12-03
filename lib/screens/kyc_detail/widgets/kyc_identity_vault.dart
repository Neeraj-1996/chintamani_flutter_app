import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../kyc_verification_styles.dart';

class KycIdentityVault extends StatelessWidget {
  const KycIdentityVault({
    super.key,
    required this.selfieBytes,
    required this.panBytes,
    required this.aadhaarFrontBytes,
    required this.aadhaarBackBytes,
    required this.onSelfieTap,
    required this.onPanTap,
    required this.onAadhaarFrontTap,
    required this.onAadhaarBackTap,
  });

  final Uint8List? selfieBytes;
  final Uint8List? panBytes;
  final Uint8List? aadhaarFrontBytes;
  final Uint8List? aadhaarBackBytes;
  final VoidCallback onSelfieTap;
  final VoidCallback onPanTap;
  final VoidCallback onAadhaarFrontTap;
  final VoidCallback onAadhaarBackTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.shield_outlined,
                  size: AppDimensions.width(context, 18),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 6)),
                Text(
                  'Identity Vault',
                  style: KycVerificationStyles.sectionHeading(context),
                ),
              ],
            ),
            Text(
              'Tap tiles to upload',
              style: KycVerificationStyles.sectionSubheading(context),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 12)),
        Row(
          children: [
            Expanded(
              child: _KycDocumentTile(
                isUploaded: selfieBytes != null,
                isActive: selfieBytes == null,
                statusLabel:
                    selfieBytes != null ? '• Added' : 'Tap to Capture',
                title: 'Your Photo',
                subtitle: 'Clear face selfie',
                previewWidget: _SelfiePreview(imageBytes: selfieBytes),
                onTap: onSelfieTap,
              ),
            ),
            SizedBox(width: AppDimensions.width(context, 12)),
            Expanded(
              child: _KycDocumentTile(
                isUploaded: panBytes != null,
                isActive: selfieBytes != null && panBytes == null,
                statusLabel:
                    panBytes != null ? '• Verified' : 'Tap to Upload',
                title: 'PAN Card',
                subtitle: 'Govt. Tax Identity',
                previewWidget: _PanCardPreview(imageBytes: panBytes),
                onTap: onPanTap,
              ),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 12)),
        Row(
          children: [
            Expanded(
              child: _KycDocumentTile(
                isUploaded: aadhaarFrontBytes != null,
                isActive:
                    selfieBytes != null &&
                    panBytes != null &&
                    aadhaarFrontBytes == null,
                statusLabel:
                    aadhaarFrontBytes != null ? '• Verified' : 'Tap to Upload',
                title: 'Aadhaar Front',
                subtitle: 'Photo & UID side',
                previewWidget: _AadhaarSidePreview(
                  sideLabel: 'FRONT',
                  icon: Icons.badge_outlined,
                  imageBytes: aadhaarFrontBytes,
                ),
                onTap: onAadhaarFrontTap,
              ),
            ),
            SizedBox(width: AppDimensions.width(context, 12)),
            Expanded(
              child: _KycDocumentTile(
                isUploaded: aadhaarBackBytes != null,
                isActive:
                    selfieBytes != null &&
                    panBytes != null &&
                    aadhaarFrontBytes != null &&
                    aadhaarBackBytes == null,
                statusLabel:
                    aadhaarBackBytes != null ? '• Verified' : 'Tap to Upload',
                title: 'Aadhaar Back',
                subtitle: 'With address & QR',
                previewWidget: _AadhaarSidePreview(
                  sideLabel: 'BACK',
                  icon: Icons.qr_code_2_outlined,
                  imageBytes: aadhaarBackBytes,
                ),
                onTap: onAadhaarBackTap,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _KycDocumentTile extends StatelessWidget {
  const _KycDocumentTile({
    required this.isUploaded,
    required this.isActive,
    required this.statusLabel,
    required this.title,
    required this.subtitle,
    required this.previewWidget,
    required this.onTap,
  });

  final bool isUploaded;
  final bool isActive;
  final String statusLabel;
  final String title;
  final String subtitle;
  final Widget previewWidget;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppDimensions.width(context, 14)),
        decoration: KycVerificationStyles.tileDecoration(
          context,
          isUploaded: isUploaded,
          isActive: isActive,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 8),
                    vertical: AppDimensions.height(context, 3),
                  ),
                  decoration: KycVerificationStyles.badgeTagDecoration(
                    context,
                    isRequired: true,
                  ),
                  child: Text(
                    'REQUIRED',
                    style: KycVerificationStyles.tileTagText(
                      context,
                      isRequired: true,
                    ),
                  ),
                ),
                Container(
                  width: AppDimensions.width(context, 24),
                  height: AppDimensions.width(context, 24),
                  decoration: BoxDecoration(
                    color: isUploaded || isActive
                        ? AppColors.blueChinta
                        : AppColors.lightblue,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isUploaded
                        ? Icons.check
                        : isActive
                        ? Icons.add
                        : Icons.file_upload_outlined,
                    size: AppDimensions.width(context, 14),
                    color: isUploaded || isActive
                        ? AppColors.white
                        : AppColors.secondaryText,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 14)),
            previewWidget,
            SizedBox(height: AppDimensions.height(context, 12)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!isUploaded) ...[
                  Icon(
                    Icons.cloud_upload_outlined,
                    size: AppDimensions.width(context, 13),
                    color: isActive
                        ? AppColors.blueChinta
                        : AppColors.secondaryText,
                  ),
                  SizedBox(width: AppDimensions.width(context, 4)),
                ],
                Text(
                  statusLabel,
                  style: KycVerificationStyles.tileStatusText(
                    context,
                    isHighlighted: isUploaded || isActive,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 4)),
            Text(
              title,
              textAlign: TextAlign.center,
              style: KycVerificationStyles.tileTitleText(context),
            ),
            SizedBox(height: AppDimensions.height(context, 2)),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: KycVerificationStyles.tileSubtitleText(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelfiePreview extends StatelessWidget {
  const _SelfiePreview({required this.imageBytes});

  final Uint8List? imageBytes;

  @override
  Widget build(BuildContext context) {
    final size = AppDimensions.width(context, 62);
    final isUploaded = imageBytes != null;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isUploaded ? AppColors.badgeBackground : AppColors.lightblue,
        shape: BoxShape.circle,
        border: Border.all(
          color: isUploaded ? AppColors.blueChinta : AppColors.borderColor,
          width: 1.5,
        ),
      ),
      child: imageBytes != null
          ? ClipOval(
              child: Image.memory(
                imageBytes!,
                width: size,
                height: size,
                fit: BoxFit.cover,
              ),
            )
          : Icon(
              Icons.camera_alt_outlined,
              size: AppDimensions.width(context, 28),
              color: AppColors.secondaryText,
            ),
    );
  }
}

class _PanCardPreview extends StatelessWidget {
  const _PanCardPreview({required this.imageBytes});

  final Uint8List? imageBytes;

  @override
  Widget build(BuildContext context) {
    final width = AppDimensions.width(context, 92);
    final height = AppDimensions.height(context, 58);
    final isUploaded = imageBytes != null;

    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: KycVerificationStyles.documentPreviewBoxDecoration(
        context,
        isUploaded: isUploaded,
      ),
      child: imageBytes != null
          ? Image.memory(imageBytes!, fit: BoxFit.cover)
          : Padding(
              padding: EdgeInsets.all(AppDimensions.width(context, 8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Icon(
                          Icons.person_outline,
                          size: 12,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.credit_card_outlined,
                        size: 14,
                        color: AppColors.secondaryText,
                      ),
                    ],
                  ),
                  Text(
                    'ABCDE1234F',
                    style: TextStyle(
                      fontSize: AppDimensions.fontSize(context, 9),
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondaryText,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _AadhaarSidePreview extends StatelessWidget {
  const _AadhaarSidePreview({
    required this.sideLabel,
    required this.icon,
    required this.imageBytes,
  });

  final String sideLabel;
  final IconData icon;
  final Uint8List? imageBytes;

  @override
  Widget build(BuildContext context) {
    final width = AppDimensions.width(context, 68);
    final height = AppDimensions.height(context, 58);
    final isUploaded = imageBytes != null;

    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: KycVerificationStyles.documentPreviewBoxDecoration(
        context,
        isUploaded: isUploaded,
      ),
      child: imageBytes != null
          ? Image.memory(imageBytes!, fit: BoxFit.cover)
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: AppDimensions.width(context, 22),
                  color: AppColors.primaryText,
                ),
                SizedBox(height: AppDimensions.height(context, 4)),
                Text(
                  sideLabel,
                  style: TextStyle(
                    fontSize: AppDimensions.fontSize(context, 9),
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
    );
  }
}
