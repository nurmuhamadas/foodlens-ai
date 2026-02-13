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

  Future<void> onNewCameraSelected(CameraDescription cameraDescription) async {
    final previousCameraController = _instance;
    final cameraController = CameraController(
      cameraDescription,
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
      notifyListeners();
    } on CameraException catch (e) {
      log('Error initializing camera: $e');
    }
  }

  void initCamera() async {
    if (_cameras.isEmpty) {
      _cameras = await availableCameras();
    }
    await onNewCameraSelected(_cameras.first);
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

  void switchCamera() async {
    if (_cameras.length < 2) return;
    final currentCamera = _instance?.description;
    final newCamera = _cameras.firstWhere(
      (camera) => camera.lensDirection != currentCamera?.lensDirection,
      orElse: () => _cameras.first,
    );
    await onNewCameraSelected(newCamera);
  }
}
