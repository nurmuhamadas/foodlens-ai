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

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void initCamera(Function(CameraImage cameraImage)? onImage) async {
    _errorMessage = null;
    notifyListeners();

    if (_cameras.isEmpty) {
      try {
        _cameras = await availableCameras();
      } on CameraException {
        _errorMessage =
            'Unable to access camera. Please check your camera permissions.';
        notifyListeners();
        return;
      }
    }

    if (_cameras.isEmpty) {
      _errorMessage = 'No cameras available on this device.';
      notifyListeners();
      return;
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
      if (e.code == 'CameraAccessDenied') {
        _errorMessage =
            'Camera permission denied. Please grant camera access in your device settings.';
      } else if (e.code == 'CameraAccessDeniedWithoutPrompt') {
        _errorMessage =
            'Camera permission permanently denied. Please enable camera access in your device settings.';
      } else {
        _errorMessage = 'Failed to initialize camera. Please try again.';
      }
      notifyListeners();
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
    } on CameraException {
      return null;
    }
  }
}
