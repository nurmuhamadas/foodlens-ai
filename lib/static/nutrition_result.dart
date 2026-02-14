import 'package:foodlens_ai/data/exceptions/api_exception.dart';
import 'package:foodlens_ai/data/models/nutrition_model.dart';

sealed class NutritionResultState {}

class NutritionNoneState extends NutritionResultState {}

class NutritionLoadingState extends NutritionResultState {}

class NutritionLoadedState extends NutritionResultState {
  final NutritionModel data;

  NutritionLoadedState(this.data);
}

class NutritionErrorState extends NutritionResultState {
  final ApiException error;

  NutritionErrorState(this.error);
}
