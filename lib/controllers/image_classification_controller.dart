import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';
import 'package:foodlens_ai/services/image_classification_service.dart';

class ImageClassificationController extends ChangeNotifier {
  final ImageClassificationService _service;
  bool _isInitialized = false;

  ImageClassificationController(this._service);

  Future<void> init() async {
    if (!_isInitialized) {
      await _service.initHelper();
      _isInitialized = true;
    }
  }

  String? _classificationName;
  String? get classificationName => _classificationName;

  double? _classificationScore;
  double? get classificationScore => _classificationScore;

  Future<void> runClassification(CameraImage camera) async {
    if (!_isInitialized) {
      await init();
    }
    final result = await _service.inferenceCameraFrame(camera);
    final bestResult = result.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    _classificationName = bestResult.first.key;
    _classificationScore = bestResult.first.value.toDouble();
    notifyListeners();
  }

  Future<void> close() async {
    await _service.close();
    _isInitialized = false;
    _classificationName = null;
    _classificationScore = null;
    notifyListeners();
  }
}
