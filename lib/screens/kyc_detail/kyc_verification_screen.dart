import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/routes/app_routes.dart';
import '../review_model/loan_journey_app_bar.dart';
import '../../repositories/document_repository.dart';
import 'kyc_verification_styles.dart';

enum KycDocType { selfie, pan, aadhaarFront, aadhaarBack }

class KycVerificationScreen extends StatefulWidget {
  const KycVerificationScreen({super.key});

  @override
  State<KycVerificationScreen> createState() => _KycVerificationScreenState();
}

class _KycVerificationScreenState extends State<KycVerificationScreen> {
  static const int _requiredKycDocumentCount = 4;

  // Document upload states (start empty with placeholders)
  Uint8List? _selfieBytes;
  Uint8List? _panBytes;
  Uint8List? _aadhaarFrontBytes;
  Uint8List? _aadhaarBackBytes;

  int get _verifiedRequiredCount {
    int count = 0;
    if (_selfieBytes != null) count++;
    if (_panBytes != null) count++;
    if (_aadhaarFrontBytes != null) count++;
    if (_aadhaarBackBytes != null) count++;
    return count;
  }

  int get _checklistPercentage =>
      ((_verifiedRequiredCount / _requiredKycDocumentCount) * 100).round();

  bool get _allRequiredUploaded =>
      _verifiedRequiredCount == _requiredKycDocumentCount;

  final ImagePicker _imagePicker = ImagePicker();
  final DocumentRepository _documentRepository = DocumentRepository();
  bool _isUploading = false;

  Future<void> _handleTileTap(KycDocType type) async {
    if (type == KycDocType.selfie) {
      final image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 70,
      );
      if (image == null || !mounted) return;
      final imageBytes = await image.readAsBytes();
      if (!mounted) return;
      setState(() => _selfieBytes = imageBytes);
      return;
    }

    final source = await _showImageSourcePicker();
    if (source == null || !mounted) return;
    final image = await _imagePicker.pickImage(
      source: source,
      maxWidth: 1280,
      maxHeight: 1280,
      imageQuality: 65,
    );
    if (image == null || !mounted) return;
    final imageBytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() {
      switch (type) {
        case KycDocType.selfie:
          _selfieBytes = imageBytes;
          break;
        case KycDocType.pan:
          _panBytes = imageBytes;
          break;
        case KycDocType.aadhaarFront:
          _aadhaarFrontBytes = imageBytes;
          break;
        case KycDocType.aadhaarBack:
          _aadhaarBackBytes = imageBytes;
          break;
      }
    });
  }

  Future<ImageSource?> _showImageSourcePicker() async {
    return showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Upload Document',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(
                    Icons.photo_camera_outlined,
                    color: AppColors.blueChinta,
                  ),
                  title: const Text('Camera'),
                  onTap: () => Navigator.pop(ctx, ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.photo_library_outlined,
                    color: AppColors.blueChinta,
                  ),
                  title: const Text('Gallery'),
                  onTap: () => Navigator.pop(ctx, ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _onContinue() async {
    if (_isUploading) return;

    final profileImage = _selfieBytes;
    final panImage = _panBytes;
    final aadhaarFrontImage = _aadhaarFrontBytes;
    final aadhaarBackImage = _aadhaarBackBytes;
    if (profileImage == null ||
        panImage == null ||
        aadhaarFrontImage == null ||
        aadhaarBackImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload all 4 required KYC documents.'),
          backgroundColor: AppColors.blueChinta,
        ),
      );
      return;
    }

    setState(() => _isUploading = true);
    try {
      final preferences = await SharedPreferences.getInstance();
      final phone = preferences.getString('phoneNo') ?? '';
      if (phone.isEmpty) {
        throw ApiException(
          'Phone number is missing. Please verify your number.',
        );
      }

      await _documentRepository.uploadKycDocuments(
        phone: phone,
        profileImage: profileImage,
        panImage: panImage,
        aadhaarFrontImage: aadhaarFrontImage,
        aadhaarBackImage: aadhaarBackImage,
      );

      if (!mounted) return;
      Navigator.pushNamed(context, AppRoutes.financialDocument);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.width(context, 16),
          vertical: AppDimensions.height(context, 14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStepProgressHeader(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildHeroBanner(context),
            SizedBox(height: AppDimensions.height(context, 18)),
            _buildDocumentChecklistCard(context),
            SizedBox(height: AppDimensions.height(context, 20)),
            _buildIdentityVaultSection(context),
            SizedBox(height: AppDimensions.height(context, 18)),
            _buildQuickUploadGuidelinesCard(context),
            SizedBox(height: AppDimensions.height(context, 14)),
            _buildUidaiPrivacyBanner(context),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionArea(context),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return LoanJourneyAppBar(
      backIcon: Icons.arrow_back_ios_new,
      backIconColor: AppColors.primaryText,
      backIconSize: AppDimensions.width(context, 18),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kyc Verification',
            style: KycVerificationStyles.appBarTitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 2)),
          Row(
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 12),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 4)),
              Text(
                '256-Bit SSL Encrypted',
                style: KycVerificationStyles.appBarSubtitle(context),
              ),
            ],
          ),
        ],
      ),
      actions: [
        CircleAvatar(
          radius: AppDimensions.width(context, 17),
          backgroundColor: AppColors.blueChinta,
          child: Icon(
            Icons.person_outline,
            color: AppColors.white,
            size: AppDimensions.width(context, 18),
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 16)),
      ],
      showDivider: true,
    );
  }

  // ==================== STEP PROGRESS HEADER ====================
  Widget _buildStepProgressHeader(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 10),
                vertical: AppDimensions.height(context, 5),
              ),
              decoration: KycVerificationStyles.stepPillDecoration(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppDimensions.width(context, 6),
                    height: AppDimensions.width(context, 6),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Text(
                    'STEP 5 OF 6 • KYC VERIFICATION',
                    style: KycVerificationStyles.stepBadgeText(context),
                  ),
                ],
              ),
            ),
            Text(
              '75% Complete',
              style: KycVerificationStyles.stepPercentText(context),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 10)),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: 0.75,
            minHeight: AppDimensions.height(context, 5),
            backgroundColor: AppColors.badgeBackground,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.blueChinta,
            ),
          ),
        ),
      ],
    );
  }

  // ==================== HERO BANNER ====================
  Widget _buildHeroBanner(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Let’s isYour\nIdentity',
                style: KycVerificationStyles.heroTitle(context),
              ),
              SizedBox(height: AppDimensions.height(context, 8)),
              Text(
                'Just a few documents and you\'re ready to receive instant disbursal.',
                style: KycVerificationStyles.heroSubtitle(context),
              ),
              SizedBox(height: AppDimensions.height(context, 12)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 6),
                ),
                decoration: KycVerificationStyles.securityPillDecoration(
                  context,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: AppDimensions.width(context, 14),
                      color: AppColors.blueChinta,
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Text(
                      'Safe & Encrypted (256-Bit SSL)',
                      style: KycVerificationStyles.securityPillText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 12)),
        Container(
          width: AppDimensions.width(context, 96),
          height: AppDimensions.width(context, 96),
          padding: EdgeInsets.all(AppDimensions.width(context, 12)),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(
              AppDimensions.width(context, 18),
            ),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: AppDimensions.width(context, 56),
                  height: AppDimensions.width(context, 42),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.illustrationBackground,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.badgeBackground),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 20,
                        decoration: BoxDecoration(
                          color: AppColors.blueChinta,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 12,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(height: 3, color: AppColors.blueChinta),
                            const SizedBox(height: 3),
                            Container(
                              height: 3,
                              color: AppColors.badgeBackground,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 2,
                right: 2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.blueChinta,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield,
                    size: 11,
                    color: AppColors.white,
                  ),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.badgeBackground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    size: 12,
                    color: AppColors.blueChinta,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== DOCUMENT CHECKLIST CARD ====================
  Widget _buildDocumentChecklistCard(BuildContext context) {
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
                      '$_verifiedRequiredCount of $_requiredKycDocumentCount required documents verified',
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
                      value: _verifiedRequiredCount / _requiredKycDocumentCount,
                      strokeWidth: 4,
                      backgroundColor: AppColors.lightblue,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.blueChinta,
                      ),
                    ),
                    Text(
                      '$_checklistPercentage%',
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
                child: _buildChecklistStepNode(
                  context,
                  title: 'Selfie',
                  statusText: _selfieBytes != null ? 'Added' : 'Required',
                  isCompleted: _selfieBytes != null,
                  isNextPending: _selfieBytes == null,
                ),
              ),
              Expanded(
                child: _buildChecklistStepNode(
                  context,
                  title: 'PAN Card',
                  statusText: _panBytes != null ? 'Verified' : 'Required',
                  isCompleted: _panBytes != null,
                  isNextPending: _selfieBytes != null && _panBytes == null,
                ),
              ),
              Expanded(
                child: _buildChecklistStepNode(
                  context,
                  title: 'Aadhaar (F)',
                  statusText: _aadhaarFrontBytes != null
                      ? 'Verified'
                      : 'Required',
                  isCompleted: _aadhaarFrontBytes != null,
                  isNextPending:
                      _selfieBytes != null &&
                      _panBytes != null &&
                      _aadhaarFrontBytes == null,
                ),
              ),
              Expanded(
                child: _buildChecklistStepNode(
                  context,
                  title: 'Aadhaar (B)',
                  statusText: _aadhaarBackBytes != null
                      ? 'Verified'
                      : 'Required',
                  isCompleted: _aadhaarBackBytes != null,
                  isNextPending:
                      _selfieBytes != null &&
                      _panBytes != null &&
                      _aadhaarFrontBytes != null &&
                      _aadhaarBackBytes == null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistStepNode(
    BuildContext context, {
    required String title,
    required String statusText,
    required bool isCompleted,
    required bool isNextPending,
  }) {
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

  // ==================== IDENTITY VAULT (2x2 GRID) ====================
  Widget _buildIdentityVaultSection(BuildContext context) {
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
              child: _buildDocumentTile(
                context,
                tag: 'REQUIRED',
                isRequired: true,
                isUploaded: _selfieBytes != null,
                isActive: _selfieBytes == null,
                statusLabel: _selfieBytes != null
                    ? '• Added'
                    : 'Tap to Capture',
                title: 'Your Photo',
                subtitle: 'Clear face selfie',
                previewWidget: _buildSelfiePlaceholder(
                  context,
                  imageBytes: _selfieBytes,
                ),
                onTap: () => _handleTileTap(KycDocType.selfie),
              ),
            ),
            SizedBox(width: AppDimensions.width(context, 12)),
            Expanded(
              child: _buildDocumentTile(
                context,
                tag: 'REQUIRED',
                isRequired: true,
                isUploaded: _panBytes != null,
                isActive: _selfieBytes != null && _panBytes == null,
                statusLabel: _panBytes != null ? '• Verified' : 'Tap to Upload',
                title: 'PAN Card',
                subtitle: 'Govt. Tax Identity',
                previewWidget: _buildPanCardPlaceholder(
                  context,
                  imageBytes: _panBytes,
                ),
                onTap: () => _handleTileTap(KycDocType.pan),
              ),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 12)),
        Row(
          children: [
            Expanded(
              child: _buildDocumentTile(
                context,
                tag: 'REQUIRED',
                isRequired: true,
                isUploaded: _aadhaarFrontBytes != null,
                isActive:
                    _selfieBytes != null &&
                    _panBytes != null &&
                    _aadhaarFrontBytes == null,
                statusLabel: _aadhaarFrontBytes != null
                    ? '• Verified'
                    : 'Tap to Upload',
                title: 'Aadhaar Front',
                subtitle: 'Photo & UID side',
                previewWidget: _buildAadhaarSidePlaceholder(
                  context,
                  sideLabel: 'FRONT',
                  icon: Icons.badge_outlined,
                  imageBytes: _aadhaarFrontBytes,
                ),
                onTap: () => _handleTileTap(KycDocType.aadhaarFront),
              ),
            ),
            SizedBox(width: AppDimensions.width(context, 12)),
            Expanded(
              child: _buildDocumentTile(
                context,
                tag: 'REQUIRED',
                isRequired: true,
                isUploaded: _aadhaarBackBytes != null,
                isActive:
                    _selfieBytes != null &&
                    _panBytes != null &&
                    _aadhaarFrontBytes != null &&
                    _aadhaarBackBytes == null,
                statusLabel: _aadhaarBackBytes != null
                    ? '• Verified'
                    : 'Tap to Upload',
                title: 'Aadhaar Back',
                subtitle: 'With address & QR',
                previewWidget: _buildAadhaarSidePlaceholder(
                  context,
                  sideLabel: 'BACK',
                  icon: Icons.qr_code_2_outlined,
                  imageBytes: _aadhaarBackBytes,
                ),
                onTap: () => _handleTileTap(KycDocType.aadhaarBack),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDocumentTile(
    BuildContext context, {
    required String tag,
    required bool isRequired,
    required bool isUploaded,
    required bool isActive,
    required String statusLabel,
    required String title,
    required String subtitle,
    required Widget previewWidget,
    required VoidCallback onTap,
  }) {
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
                    isRequired: isRequired,
                  ),
                  child: Text(
                    tag,
                    style: KycVerificationStyles.tileTagText(
                      context,
                      isRequired: isRequired,
                    ),
                  ),
                ),
                Container(
                  width: AppDimensions.width(context, 24),
                  height: AppDimensions.width(context, 24),
                  decoration: BoxDecoration(
                    color: isUploaded
                        ? AppColors.blueChinta
                        : isActive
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

  Widget _buildSelfiePlaceholder(
    BuildContext context, {
    required Uint8List? imageBytes,
  }) {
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
                imageBytes,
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

  Widget _buildPanCardPlaceholder(
    BuildContext context, {
    required Uint8List? imageBytes,
  }) {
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
          ? Image.memory(imageBytes, fit: BoxFit.cover)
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

  Widget _buildAadhaarSidePlaceholder(
    BuildContext context, {
    required String sideLabel,
    required IconData icon,
    required Uint8List? imageBytes,
  }) {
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
          ? Image.memory(imageBytes, fit: BoxFit.cover)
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

  // ==================== QUICK UPLOAD GUIDELINES ====================
  Widget _buildQuickUploadGuidelinesCard(BuildContext context) {
    final guidelines = [
      {
        'icon': Icons.center_focus_strong_outlined,
        'title': 'Clear Details',
        'subtitle': 'Avoid blur &\nglares',
      },
      {
        'icon': Icons.crop_free_outlined,
        'title': 'Full Frame',
        'subtitle': 'All 4 corners\nvisible',
      },
      {
        'icon': Icons.wb_sunny_outlined,
        'title': 'Good Light',
        'subtitle': 'No heavy\nshadows',
      },
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: KycVerificationStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: AppDimensions.width(context, 18),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 6)),
              Text(
                'Quick Upload Guidelines',
                style: KycVerificationStyles.sectionHeading(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Row(
            children: guidelines.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < guidelines.length - 1
                        ? AppDimensions.width(context, 8)
                        : 0,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: AppDimensions.height(context, 12),
                      horizontal: AppDimensions.width(context, 6),
                    ),
                    decoration: KycVerificationStyles.guidelineBoxDecoration(
                      context,
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            item['icon'] as IconData,
                            size: AppDimensions.width(context, 16),
                            color: AppColors.blueChinta,
                          ),
                        ),
                        SizedBox(height: AppDimensions.height(context, 8)),
                        Text(
                          item['title'] as String,
                          textAlign: TextAlign.center,
                          style: KycVerificationStyles.guidelineTitle(context),
                        ),
                        SizedBox(height: AppDimensions.height(context, 3)),
                        Text(
                          item['subtitle'] as String,
                          textAlign: TextAlign.center,
                          style: KycVerificationStyles.guidelineSubtitle(
                            context,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ==================== UIDAI PRIVACY BANNER ====================
  Widget _buildUidaiPrivacyBanner(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: KycVerificationStyles.privacyNoticeDecoration(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lock_person_outlined,
            size: AppDimensions.width(context, 20),
            color: AppColors.blueChinta,
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Expanded(
            child: Text(
              'Your Aadhaar details are masked as per UIDAI norms. We store your data with bank-grade encryption exclusively for your loan sanctioning.',
              style: KycVerificationStyles.privacyText(context),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BOTTOM CTA BAR ====================
  Widget _buildBottomActionArea(BuildContext context) {
    final remaining = _requiredKycDocumentCount - _verifiedRequiredCount;

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 10),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: KycVerificationStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 7),
                      height: AppDimensions.width(context, 7),
                      decoration: const BoxDecoration(
                        color: AppColors.blueChinta,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Text(
                      '$_verifiedRequiredCount of $_requiredKycDocumentCount required documents verified',
                      style: KycVerificationStyles.bottomProgressText(context),
                    ),
                  ],
                ),
                Text(
                  remaining == 0 ? 'Ready' : '$remaining left',
                  style: KycVerificationStyles.bottomRemainingText(context),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 10)),
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: _allRequiredUploaded && !_isUploading
                    ? _onContinue
                    : null,
                style: KycVerificationStyles.primaryButtonStyle(
                  context,
                  isEnabled: _allRequiredUploaded && !_isUploading,
                ),
                child: _isUploading
                    ? SizedBox(
                        width: AppDimensions.width(context, 20),
                        height: AppDimensions.width(context, 20),
                        child: const CircularProgressIndicator(
                          color: AppColors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Continue',
                            style: KycVerificationStyles.ctaButtonText(context),
                          ),
                          SizedBox(width: AppDimensions.width(context, 8)),
                          Icon(
                            Icons.arrow_forward,
                            size: AppDimensions.width(context, 18),
                            color: AppColors.white,
                          ),
                        ],
                      ),
              ),
            ),
            SizedBox(height: AppDimensions.height(context, 8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: AppDimensions.width(context, 12),
                  color: AppColors.secondaryText,
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Text(
                  'RBI Regulated NBFC Partner • 256-Bit SSL Protection',
                  style: KycVerificationStyles.footerCaptionText(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
