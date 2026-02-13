import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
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

  @override
  void initState() {
    super.initState();

    if (mounted) {
      _controller = context.read<MyCameraController>();
      _controller.initCamera();
    }
  }

  @override
  void dispose() {
    _controller.closeCamera();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<MyCameraController>(
          builder: (_, camera, _) {
            if (!camera.isCameraInitialized || camera.instance == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return Stack(
              fit: StackFit.expand,
              children: [
                CameraPreview(camera.instance!),

                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .15),
                      shape: .circle,
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .15),
                      shape: .circle,
                    ),
                    child: IconButton(
                      onPressed: () => camera.switchCamera(),
                      icon: const Icon(
                        Icons.flip_camera_ios,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 32,
                  left: 0,
                  right: 0,
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      AnalysisPreview(
                        value: 'Nasi Goreng',
                        confidencesScore: 90.56,
                      ),

                      const SizedBox(height: 16),

                      GestureDetector(
                        onTap: () async {
                          final file = await camera.takePicture();
                          if (file != null && context.mounted) {
                            // Handle captured image
                            debugPrint('Picture saved to: ${file.path}');
                          }
                        },
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: .circle,
                            border: .all(color: Colors.white, width: 4),
                            color: Colors.transparent,
                          ),
                          child: Center(
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: const BoxDecoration(
                                shape: .circle,
                                color: Colors.white,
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
