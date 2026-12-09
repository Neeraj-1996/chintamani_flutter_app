import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/document_repository.dart';
import 'widgets/kyc_bottom_action_bar.dart';
import 'widgets/kyc_camera_capture_screen.dart';
import 'widgets/kyc_document_checklist.dart';
import 'widgets/kyc_header_widgets.dart';
import 'widgets/kyc_identity_vault.dart';
import 'widgets/kyc_upload_guidelines.dart';
import 'widgets/kyc_verification_app_bar.dart';

enum KycDocType { selfie, pan, aadhaarFront, aadhaarBack }

enum KycImageSource { camera, gallery }

Uint8List? _compressKycImage((Uint8List, int) request) {
  try {
    final bytes = request.$1;
    final quality = request.$2;
    final decodedImage = img.decodeImage(bytes);
    if (decodedImage == null) return null;

    final orientedImage = img.bakeOrientation(decodedImage);
    final scale = math.min(
      1.0,
      math.min(1280 / orientedImage.width, 1280 / orientedImage.height),
    );
    final resizedImage = img.copyResize(
      orientedImage,
      width: (orientedImage.width * scale).round(),
      height: (orientedImage.height * scale).round(),
    );
    return Uint8List.fromList(img.encodeJpg(resizedImage, quality: quality));
  } on Exception {
    return null;
  }
}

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
    final isSelfie = type == KycDocType.selfie;
    if (!isSelfie) {
      final source = await _showImageSourcePicker();
      if (source == null || !mounted) return;
      final imageBytes = source == KycImageSource.gallery
          ? await _pickGalleryImageBytes()
          : await _captureKycPhoto(
              lensDirection: CameraLensDirection.back,
              quality: 65,
            );
      if (imageBytes == null || !mounted) return;
      _setDocumentImage(type, imageBytes);
      return;
    }

    final imageBytes = await _captureKycPhoto(
      lensDirection: CameraLensDirection.front,
      quality: 70,
    );
    if (imageBytes == null || !mounted) return;
    setState(() => _selfieBytes = imageBytes);
  }

  Future<Uint8List?> _captureKycPhoto({
    required CameraLensDirection lensDirection,
    required int quality,
  }) async {
    try {
      final cameras = await availableCameras();
      if (!mounted) return null;
      if (cameras.isEmpty) {
        _showCameraError('No camera is available on this device.');
        return null;
      }

      var selectedCamera = cameras.first;
      for (final camera in cameras) {
        if (camera.lensDirection == lensDirection) {
          selectedCamera = camera;
          break;
        }
      }

      final bytes = await Navigator.of(context).push<Uint8List>(
        MaterialPageRoute(
          builder: (_) => KycCameraCaptureScreen(camera: selectedCamera),
        ),
      );
      if (bytes == null || !mounted) return null;

      final compressedBytes = await compute(_compressKycImage, (
        bytes,
        quality,
      ));
      if (compressedBytes == null) {
        _showCameraError('Could not process the captured image.');
        return null;
      }
      return compressedBytes;
    } on CameraException catch (error) {
      _showCameraError(error.description ?? error.code);
      return null;
    } on Exception catch (error) {
      _showCameraError(error.toString());
      return null;
    }
  }

  Future<Uint8List?> _pickGalleryImageBytes() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result == null || result.files.isEmpty || !mounted) return null;

    final bytes = result.files.single.bytes;
    if (bytes == null || bytes.isEmpty) {
      _showImageReadError();
      return null;
    }

    try {
      final compressedBytes = await compute(_compressKycImage, (bytes, 65));
      if (compressedBytes == null) {
        _showImageReadError();
        return null;
      }
      return compressedBytes;
    } on Exception {
      _showImageReadError();
      return null;
    }
  }

  void _showImageReadError() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Could not read this image. Please choose another file.'),
      ),
    );
  }

  void _showCameraError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _setDocumentImage(KycDocType type, Uint8List imageBytes) {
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

  Future<KycImageSource?> _showImageSourcePicker() async {
    return showModalBottomSheet<KycImageSource>(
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
                  onTap: () => Navigator.pop(ctx, KycImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.photo_library_outlined,
                    color: AppColors.blueChinta,
                  ),
                  title: const Text('Gallery'),
                  onTap: () => Navigator.pop(ctx, KycImageSource.gallery),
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
      final userName = preferences.getString('user_name') ?? '';
      final uploadId = DateTime.now().toUtc().microsecondsSinceEpoch.toString();
      await _documentRepository.uploadKycDocuments(
        profileImage: profileImage,
        profileImageName: _createUploadFileName(
          userName,
          'profilepic',
          uploadId,
        ),
        panImage: panImage,
        panImageName: _createUploadFileName(userName, 'pancardphoto', uploadId),
        aadhaarFrontImage: aadhaarFrontImage,
        aadhaarFrontImageName: _createUploadFileName(
          userName,
          'aadhaarfront',
          uploadId,
        ),
        aadhaarBackImage: aadhaarBackImage,
        aadhaarBackImageName: _createUploadFileName(
          userName,
          'aadhaarback',
          uploadId,
        ),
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

  String _createUploadFileName(
    String userName,
    String documentType,
    String uploadId,
  ) {
    final safeUserName = userName.replaceAll(RegExp(r'[^A-Za-z0-9]'), '');
    final filePrefix = safeUserName.isEmpty ? 'user' : safeUserName;
    return '$filePrefix$documentType$uploadId.jpg';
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
