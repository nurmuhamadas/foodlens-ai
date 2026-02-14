import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/image_classification_controller.dart';
import 'package:foodlens_ai/controllers/image_crop_controller.dart';
import 'package:foodlens_ai/controllers/my_camera_controller.dart';
import 'package:foodlens_ai/widgets/analysis_preview.dart';
import 'package:provider/provider.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late MyCameraController _controller;
  late final imageClassModel = context.read<ImageClassificationController>();
  late final imageCropController = context.read<ImageCropController>();

  @override
  void initState() {
    super.initState();

    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    if (mounted) {
      _controller = context.read<MyCameraController>();

      await imageClassModel.init();

      _controller.initCamera((cameraImage) async {
        await imageClassModel.runClassification(cameraImage);
      });
    }
  }

  Future<void> _takePictureAndCrop() async {
    final file = await _controller.takePicture();
    if (file != null && mounted) {
      imageCropController.setOriginalImage(file.path);
      await imageCropController.cropImage();

      if (mounted && imageCropController.croppedImagePath != null) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  void dispose() {
    _controller.closeCamera();
    Future.microtask(() async => await imageClassModel.close());

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Camera')),
      body: SafeArea(
        child: Consumer2<MyCameraController, ImageCropController>(
          builder: (_, camera, cropController, _) {
            if (camera.errorMessage != null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      Icon(
                        Icons.camera_alt_outlined,
                        size: 64,
                        color: colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Camera Access Required',
                        style: textTheme.titleLarge,
                        textAlign: .center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        camera.errorMessage!,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        textAlign: .center,
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => _initializeCamera(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (!camera.isCameraInitialized || camera.instance == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final croppedImagePath = cropController.croppedImagePath;

            return CustomScrollView(
              shrinkWrap: true,
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            if (croppedImagePath != null)
                              Center(
                                child: Image.file(
                                  File(croppedImagePath),
                                  fit: .contain,
                                ),
                              )
                            else
                              CameraPreview(camera.instance!),
                            Positioned(
                              top: 12,
                              left: 0,
                              right: 0,
                              child: Consumer<ImageClassificationController>(
                                builder: (_, controller, _) {
                                  final name = controller.classificationName;
                                  final score = controller.classificationScore;

                                  if (name == null || score == null) {
                                    return const SizedBox.shrink();
                                  }

                                  return Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      AnalysisPreview(
                                        name: name,
                                        confidencesScore: score.toDouble(),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: .infinity,
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: GestureDetector(
                          onTap: cropController.isCropping
                              ? null
                              : _takePictureAndCrop,
                          child: Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              shape: .circle,
                              border: .all(
                                color: colorScheme.primary,
                                width: 4,
                              ),
                              color: Colors.transparent,
                            ),
                            child: Center(
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  shape: .circle,
                                  color: cropController.isCropping
                                      ? colorScheme.primary.withAlpha(128)
                                      : colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
