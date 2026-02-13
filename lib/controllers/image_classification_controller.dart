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

  String? _finalName;
  String? get finalName => _finalName;

  double? _finalScore;
  double? get finalScore => _finalScore;

  bool _isAnalyzing = false;
  bool get isAnalyzing => _isAnalyzing;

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

  Future<void> runClassificationFromPath(String imagePath) async {
    if (!_isInitialized) {
      await init();
    }
    _isAnalyzing = true;
    notifyListeners();

    try {
      final result = await _service.inferenceImagePath(imagePath);
      final bestResult = result.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      _finalName = bestResult.first.key;
      _finalScore = bestResult.first.value.toDouble();
    } catch (e) {
      debugPrint('Error running classification: $e');
      _finalName = null;
      _finalScore = null;
    } finally {
      _isAnalyzing = false;
      notifyListeners();
    }
  }

  void clearFinalResult() {
    _finalName = null;
    _finalScore = null;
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
