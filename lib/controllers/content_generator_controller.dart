import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:foodlens_ai/data/exceptions/api_exception.dart';
import 'package:foodlens_ai/data/models/nutrition_model.dart';
import 'package:foodlens_ai/services/gemini_service.dart';
import 'package:foodlens_ai/static/nutrition_result.dart';

class ContentGeneratorController extends ChangeNotifier {
  final GeminiService _geminiService;

  ContentGeneratorController({GeminiService? geminiService})
    : _geminiService = geminiService ?? GeminiService();

  NutritionResultState _state = NutritionNoneState();
  NutritionResultState get state => _state;

  String _currentFoodName = '';
  String get currentFoodName => _currentFoodName;

  Future<void> generateNutritionFact(String foodName) async {
    if (foodName.isEmpty) {
      _state = NutritionNoneState();
      notifyListeners();
      return;
    }

    _currentFoodName = foodName;
    _state = NutritionLoadingState();
    notifyListeners();

    try {
      final responseText = await _geminiService.generateNutritionFact(foodName);
      final jsonData = jsonDecode(responseText) as Map<String, dynamic>;
      final nutrition = NutritionModel.fromJson(jsonData);
      _state = NutritionLoadedState(nutrition);
    } on ApiException catch (e) {
      _state = NutritionErrorState(e);
    } catch (e) {
      final error = ApiException(
        'Failed to generate nutrition facts',
        type: .unknown,
      );
      _state = NutritionErrorState(error);
    } finally {
      notifyListeners();
    }
  }

  Future<void> retry() async {
    if (_currentFoodName.isNotEmpty) {
      await generateNutritionFact(_currentFoodName);
    }
  }

  void clear() {
    _state = NutritionNoneState();
    _currentFoodName = '';
    notifyListeners();
  }
}
