import 'dart:async';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';

class KycCameraCaptureScreen extends StatefulWidget {
  const KycCameraCaptureScreen({super.key, required this.camera});

  final CameraDescription camera;

  @override
  State<KycCameraCaptureScreen> createState() => _KycCameraCaptureScreenState();
}

class _KycCameraCaptureScreenState extends State<KycCameraCaptureScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  Future<void>? _initializing;
  String? _errorMessage;
  bool _shouldRunCamera = true;
  bool _isCapturing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_startCamera());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    final controller = _controller;
    _controller = null;
    if (controller != null) unawaited(controller.dispose());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _shouldRunCamera = false;
      final controller = _controller;
      _controller = null;
      if (controller != null) unawaited(controller.dispose());
      if (mounted) setState(() {});
    } else if (state == AppLifecycleState.resumed) {
      _shouldRunCamera = true;
      _errorMessage = null;
      unawaited(_startCamera());
    }
  }

  Future<void> _startCamera() {
    if (!_shouldRunCamera || !mounted) return Future<void>.value();
    final initializing = _initializing;
    if (initializing != null) return initializing;

    final future = _initializeCamera();
    _initializing = future;
    return future.whenComplete(() {
      if (identical(_initializing, future)) _initializing = null;
      if (_shouldRunCamera &&
          mounted &&
          _controller == null &&
          _errorMessage == null) {
        unawaited(_startCamera());
      }
    });
  }

  Future<void> _initializeCamera() async {
    final controller = CameraController(
      widget.camera,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );
    _controller = controller;

    try {
      await controller.initialize();
      if (!mounted ||
          !_shouldRunCamera ||
          !identical(_controller, controller)) {
        await controller.dispose();
        return;
      }
      setState(() => _errorMessage = null);
    } on CameraException catch (error) {
      await controller.dispose();
      if (!mounted || !identical(_controller, controller)) return;
      _controller = null;
      setState(() => _errorMessage = _cameraErrorMessage(error));
    } on Exception catch (error) {
      await controller.dispose();
      if (!mounted || !identical(_controller, controller)) return;
      _controller = null;
      setState(() => _errorMessage = error.toString());
    }
  }

  String _cameraErrorMessage(CameraException error) {
    switch (error.code) {
      case 'CameraAccessDenied':
        return 'Camera permission was denied.';
      case 'CameraAccessDeniedWithoutPrompt':
        return 'Allow camera access in Settings to take a photo.';
      case 'CameraAccessRestricted':
        return 'Camera access is restricted on this device.';
      default:
        return error.description?.isNotEmpty == true
            ? error.description!
            : 'Could not open the camera.';
    }
  }

  Future<void> _takePicture() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized || _isCapturing) {
      return;
    }

    setState(() => _isCapturing = true);
    try {
      final photo = await controller.takePicture();
      final bytes = await photo.readAsBytes();
      if (mounted) Navigator.of(context).pop(bytes);
    } on CameraException catch (error) {
      if (mounted) {
        setState(() => _errorMessage = _cameraErrorMessage(error));
      }
    } on Exception catch (error) {
      if (mounted) setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final cameraReady = controller?.value.isInitialized == true;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Take photo'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: _errorMessage != null
                    ? Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          _errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white),
                        ),
                      )
                    : cameraReady
                    ? AspectRatio(
                        aspectRatio: controller!.value.aspectRatio,
                        child: CameraPreview(controller),
                      )
                    : const CircularProgressIndicator(color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: IconButton(
                onPressed: cameraReady && !_isCapturing ? _takePicture : null,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  fixedSize: const Size(68, 68),
                ),
                icon: _isCapturing
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.camera_alt_outlined),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
