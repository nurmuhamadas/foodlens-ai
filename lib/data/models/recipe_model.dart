class RecipeModel {
  final String idMeal;
  final String strMeal;
  final String? strCategory;
  final String? strArea;
  final String? strInstructions;
  final String? strMealThumb;
  final String? strTags;
  final String? strYoutube;
  final List<String> ingredients;
  final List<String> measures;

  RecipeModel({
    required this.idMeal,
    required this.strMeal,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    this.strMealThumb,
    this.strTags,
    this.strYoutube,
    required this.ingredients,
    required this.measures,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    List<String> measures = [];

    for (int i = 1; i <= 20; i++) {
      String? ingredient = json['strIngredient$i'] as String?;
      String? measure = json['strMeasure$i'] as String?;

      if (ingredient != null && ingredient.isNotEmpty) {
        ingredients.add(ingredient);
      }
      if (measure != null && measure.isNotEmpty) {
        measures.add(measure);
      }
    }

    return RecipeModel(
      idMeal: json['idMeal'] as String,
      strMeal: json['strMeal'] as String,
      strCategory: json['strCategory'] as String?,
      strArea: json['strArea'] as String?,
      strInstructions: json['strInstructions'] as String?,
      strMealThumb: json['strMealThumb'] as String?,
      strTags: json['strTags'] as String?,
      strYoutube: json['strYoutube'] as String?,
      ingredients: ingredients,
      measures: measures,
    );
  }

  List<String> get tagsList {
    if (strTags == null || strTags!.isEmpty) return [];
    return strTags!.split(',').map((tag) => tag.trim()).toList();
  }

  String get formattedCategory {
    return strCategory ?? 'Unknown Category';
  }

  String get formattedArea {
    return strArea ?? 'Unknown Area';
  }

  String get formattedImageUrl {
    return strMealThumb ?? '';
  }
}
