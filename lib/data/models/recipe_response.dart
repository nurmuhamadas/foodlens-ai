import 'package:foodlens_ai/data/models/recipe_model.dart';

class RecipeResponse {
  final List<RecipeModel> meals;

  RecipeResponse({required this.meals});

  factory RecipeResponse.fromJson(Map<String, dynamic> json) {
    if (json['meals'] == null) {
      return RecipeResponse(meals: []);
    }

    final mealsList = (json['meals'] as List)
        .map((meal) => RecipeModel.fromJson(meal as Map<String, dynamic>))
        .toList();

    return RecipeResponse(meals: mealsList);
  }
}
