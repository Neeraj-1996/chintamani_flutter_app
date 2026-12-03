import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/document_repository.dart';
import 'widgets/kyc_bottom_action_bar.dart';
import 'widgets/kyc_document_checklist.dart';
import 'widgets/kyc_header_widgets.dart';
import 'widgets/kyc_identity_vault.dart';
import 'widgets/kyc_upload_guidelines.dart';
import 'widgets/kyc_verification_app_bar.dart';

enum KycDocType { selfie, pan, aadhaarFront, aadhaarBack }

class KycVerificationScreen extends StatefulWidget {
  const KycVerificationScreen({super.key});

  @override
  State<KycVerificationScreen> createState() => _KycVerificationScreenState();
}

class _KycVerificationScreenState extends State<KycVerificationScreen> {
  static const int _requiredKycDocumentCount = 4;

  Uint8List? _selfieBytes;
  Uint8List? _panBytes;
  Uint8List? _aadhaarFrontBytes;
  Uint8List? _aadhaarBackBytes;

  final ImagePicker _imagePicker = ImagePicker();
  final DocumentRepository _documentRepository = DocumentRepository();
  bool _isUploading = false;

  int get _verifiedRequiredCount {
    int count = 0;
    if (_selfieBytes != null) count++;
    if (_panBytes != null) count++;
    if (_aadhaarFrontBytes != null) count++;
    if (_aadhaarBackBytes != null) count++;
    return count;
  }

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
      await _documentRepository.uploadKycDocuments(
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
      appBar: const KycVerificationAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.width(context, 16),
          vertical: AppDimensions.height(context, 14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const KycStepProgressHeader(),
            SizedBox(height: AppDimensions.height(context, 16)),
            const KycHeroBanner(),
            SizedBox(height: AppDimensions.height(context, 18)),
            KycDocumentChecklist(
              selfieUploaded: _selfieBytes != null,
              panUploaded: _panBytes != null,
              aadhaarFrontUploaded: _aadhaarFrontBytes != null,
              aadhaarBackUploaded: _aadhaarBackBytes != null,
            ),
            SizedBox(height: AppDimensions.height(context, 20)),
            KycIdentityVault(
              selfieBytes: _selfieBytes,
              panBytes: _panBytes,
              aadhaarFrontBytes: _aadhaarFrontBytes,
              aadhaarBackBytes: _aadhaarBackBytes,
              onSelfieTap: () => _handleTileTap(KycDocType.selfie),
              onPanTap: () => _handleTileTap(KycDocType.pan),
              onAadhaarFrontTap: () => _handleTileTap(KycDocType.aadhaarFront),
              onAadhaarBackTap: () => _handleTileTap(KycDocType.aadhaarBack),
            ),
            SizedBox(height: AppDimensions.height(context, 18)),
            const KycUploadGuidelines(),
            SizedBox(height: AppDimensions.height(context, 14)),
            const KycUidaiPrivacyBanner(),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
      bottomNavigationBar: KycBottomActionBar(
        verifiedCount: _verifiedRequiredCount,
        requiredCount: _requiredKycDocumentCount,
        isUploading: _isUploading,
        onContinue: _onContinue,
      ),
    );
  }
}
