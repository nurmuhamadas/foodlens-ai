import 'dart:developer';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';

class MyCameraController extends ChangeNotifier {
  List<CameraDescription> _cameras = [];

  bool _isCameraInitialized = false;
  bool get isCameraInitialized => _isCameraInitialized;

  CameraController? _instance;
  CameraController? get instance => _instance;

  bool _isProcessing = false;

  void initCamera(Function(CameraImage cameraImage)? onImage) async {
    if (_cameras.isEmpty) {
      _cameras = await availableCameras();
    }

    final previousCameraController = _instance;
    final cameraController = CameraController(
      _cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid
          ? ImageFormatGroup.yuv420
          : ImageFormatGroup.bgra8888,
    );
    await previousCameraController?.dispose();

    try {
      await cameraController.initialize();
      _instance = cameraController;
      _isCameraInitialized = _instance!.value.isInitialized;

      _instance?.startImageStream((CameraImage image) async {
        if (_isProcessing) {
          return;
        }

        _isProcessing = true;
        if (onImage != null) {
          await onImage(image);
        }
        _isProcessing = false;
      });

      notifyListeners();
    } on CameraException catch (e) {
      log('Error initializing camera: $e');
    }
  }

  void closeCamera() async {
    await _instance?.dispose();
    _instance = null;
    _isCameraInitialized = false;
    notifyListeners();
  }

  Future<XFile?> takePicture() async {
    if (_instance == null || !_instance!.value.isInitialized) {
      return null;
    }
    try {
      final XFile file = await _instance!.takePicture();
      return file;
    } on CameraException catch (e) {
      log('Error taking picture: $e');
      return null;
    }
  }
}
