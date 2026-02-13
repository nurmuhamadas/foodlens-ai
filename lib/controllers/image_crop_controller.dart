import 'package:flutter/widgets.dart';
import 'package:image_cropper/image_cropper.dart';

class ImageCropController extends ChangeNotifier {
  String? _originalImagePath;
  String? get originalImagePath => _originalImagePath;

  String? _croppedImagePath;
  String? get croppedImagePath => _croppedImagePath;

  bool _isCropping = false;
  bool get isCropping => _isCropping;

  void setOriginalImage(String path) {
    _originalImagePath = path;
    _croppedImagePath = null;
    notifyListeners();
  }

  Future<void> cropImage() async {
    if (_originalImagePath == null) return;

    _isCropping = true;
    notifyListeners();

    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _originalImagePath!,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        compressFormat: .jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: const Color(0xFF000000),
            toolbarWidgetColor: const Color(0xFFFFFFFF),
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            aspectRatioLockEnabled: true,
            resetAspectRatioEnabled: false,
          ),
        ],
      );

      if (croppedFile != null) {
        _croppedImagePath = croppedFile.path;
      }
    } catch (e) {
      debugPrint('Error cropping image: $e');
    } finally {
      _isCropping = false;
      notifyListeners();
    }
  }

  void clear() {
    _originalImagePath = null;
    _croppedImagePath = null;
    _isCropping = false;
    notifyListeners();
  }
}
