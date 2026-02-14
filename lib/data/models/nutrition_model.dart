class NutritionModel {
  final int calories;
  final int carbs;
  final int protein;
  final int fat;
  final int fiber;

  NutritionModel({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
    required this.fiber,
  });

  factory NutritionModel.fromJson(Map<String, dynamic> json) {
    final nutrition = json['nutrition'] as Map<String, dynamic>;

    return NutritionModel(
      calories: nutrition['calories'] as int,
      carbs: nutrition['carbs'] as int,
      protein: nutrition['protein'] as int,
      fat: nutrition['fat'] as int,
      fiber: nutrition['fiber'] as int,
    );
  }
}
