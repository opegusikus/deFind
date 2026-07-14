import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../l10n/l10n.dart';
import '../services/image_quality_checker.dart';
import 'result_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with WidgetsBindingObserver {
  CameraController? _controller;
  bool _isInitialized = false;
  bool _isLoading = false;
  String? _permissionError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive) {
      if (_controller == null || !_controller!.value.isInitialized) return;
      _controller?.dispose();
      setState(() {
        _controller = null;
        _isInitialized = false;
      });
    } else if (state == AppLifecycleState.resumed && !_isInitialized) {
      _initCamera();
    }
  }

  Future<void> _initCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      if (mounted) {
        setState(() => _permissionError = context.l10n.cameraPermissionRequired);
      }
      return;
    }

    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      if (mounted) {
        setState(() => _permissionError = context.l10n.cameraNoCamerasFound);
      }
      return;
    }

    final controller = CameraController(
      cameras.first,
      ResolutionPreset.max,
      enableAudio: false,
    );

    await controller.initialize();
    if (!mounted) {
      await controller.dispose();
      return;
    }

    setState(() {
      _controller = controller;
      _isInitialized = true;
      _permissionError = null;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    if (!_isInitialized || _controller == null || _isLoading) return;
    setState(() => _isLoading = true);
    try {
      final photo = await _controller!.takePicture();
      await _processImage(File(photo.path));
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _pickFromGallery() async {
    if (_isLoading) return;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    setState(() => _isLoading = true);
    try {
      await _processImage(File(picked.path));
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _processImage(File imageFile) async {
    if (!mounted) return;

    QualityResult result;
    try {
      result = await ImageQualityChecker.check(imageFile);
    } catch (_) {
      result = const QualityResult.ok();
    }

    if (!mounted) return;

    if (result.passed) {
      _navigateToResult(imageFile);
      return;
    }

    final proceed = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _QualityWarningSheet(issue: result.issue!),
    );

    if (!mounted) return;
    if (proceed == true) _navigateToResult(imageFile);
  }

  void _navigateToResult(File imageFile) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(imageFile: imageFile),
      ),
    );
  }

  void _showError(String message) {
    if (!mounted) return;
    final l10n = context.l10n;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.cameraError),
        content: Text(l10n.cameraCouldNotAnalyze(message)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cameraCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cameraRetry),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: MediaQuery.of(context).padding.top + 8),
              if (_isInitialized && _controller != null)
                AspectRatio(
                  aspectRatio: _controller!.value.previewSize!.height /
                      _controller!.value.previewSize!.width,
                  child: CameraPreview(_controller!),
                )
              else
                Expanded(
                  child: Center(
                    child: _permissionError != null
                        ? Padding(
                            padding: const EdgeInsets.all(32),
                            child: Text(
                              _permissionError!,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 16),
                              textAlign: TextAlign.center,
                            ),
                          )
                        : const CircularProgressIndicator(color: Colors.white),
                  ),
                ),
              if (_isInitialized && _controller != null)
                Expanded(
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.photo_library,
                              color: Colors.white, size: 32),
                          onPressed: _isLoading ? null : _pickFromGallery,
                          tooltip: l10n.cameraPickFromGallery,
                        ),
                        const SizedBox(width: 24),
                        _ShutterButton(
                          onTap: _isLoading ? null : _takePhoto,
                        ),
                        const SizedBox(width: 72),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          if (_isLoading)
            const Positioned.fill(
              child: ColoredBox(
                color: Colors.black54,
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _QualityWarningSheet extends StatelessWidget {
  final QualityIssue issue;
  const _QualityWarningSheet({required this.issue});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (IconData icon, Color color, String message) = switch (issue) {
      QualityIssue.blurry => (
          Icons.blur_on,
          Colors.orange,
          l10n.cameraQualityBlurry,
        ),
      QualityIssue.tooDark => (
          Icons.brightness_3,
          Colors.blueGrey,
          l10n.cameraQualityTooDark,
        ),
      QualityIssue.tooBright => (
          Icons.wb_sunny,
          Colors.amber.shade700,
          l10n.cameraQualityTooBright,
        ),
    };

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 32),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: color),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l10n.cameraRetakePhoto),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l10n.cameraUseAnyway),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShutterButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _ShutterButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
        ),
        child: Container(
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: onTap != null ? Colors.white : Colors.white38,
          ),
        ),
      ),
    );
  }
}
