import 'dart:io';
import 'dart:isolate';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:foodlens_ai/services/firebase_ml_service.dart';
import 'package:foodlens_ai/services/isolate_inference.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class ImageClassificationService {
  final FirebaseMlService _firebaseMlService;

  ImageClassificationService(this._firebaseMlService);

  late IsolateInference isolateInference;

  final labelsPath = 'assets/lite_rt/labels.txt';

  late File modelFile;
  late Interpreter interpreter;
  late List<String> labels;
  late Tensor inputTensor;
  late Tensor outputTensor;
  bool _isInitialized = false;

  Future<void> _loadModel() async {
    final options = InterpreterOptions()
      ..useNnApiForAndroid = true
      ..useMetalDelegateForIOS = true;

    modelFile = await _firebaseMlService.loadModel();
    interpreter = Interpreter.fromFile(modelFile, options: options);

    // Get tensor input shape [1, 224, 224, 3]
    inputTensor = interpreter.getInputTensors().first;
    // Get tensor output shape [1, 2024]
    outputTensor = interpreter.getOutputTensors().first;
  }

  Future<void> _loadLabels() async {
    final labelTxt = await rootBundle.loadString(labelsPath);
    labels = labelTxt.split('\n');
  }

  Future<void> initHelper() async {
    if (_isInitialized) return;

    await _loadLabels();
    await _loadModel();
    isolateInference = IsolateInference();
    await isolateInference.start();
    _isInitialized = true;
  }

  Future<Map<String, double>> inferenceCameraFrame(
    CameraImage cameraImage,
  ) async {
    var isolateModel = InferenceModel(
      cameraImage: cameraImage,
      interpreterAddress: interpreter.address,
      labels: labels,
      inputShape: inputTensor.shape,
      outputShape: outputTensor.shape,
    );

    ReceivePort responsePort = ReceivePort();
    isolateInference.sendPort.send(
      isolateModel..responsePort = responsePort.sendPort,
    );

    var results = await responsePort.first;
    return results;
  }

  Future<Map<String, double>> inferenceImagePath(String imagePath) async {
    var isolateModel = InferenceModel(
      imagePath: imagePath,
      interpreterAddress: interpreter.address,
      labels: labels,
      inputShape: inputTensor.shape,
      outputShape: outputTensor.shape,
    );

    ReceivePort responsePort = ReceivePort();
    isolateInference.sendPort.send(
      isolateModel..responsePort = responsePort.sendPort,
    );

    var results = await responsePort.first;
    return results;
  }

  Future<void> close() async {
    if (_isInitialized) {
      await isolateInference.close();
      _isInitialized = false;
    }
  }
}
