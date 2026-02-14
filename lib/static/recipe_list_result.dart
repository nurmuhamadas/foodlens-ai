import 'package:foodlens_ai/data/exceptions/api_exception.dart';
import 'package:foodlens_ai/data/models/recipe_response.dart';

sealed class RecipeListResultState {}

class RecipeListNoneState extends RecipeListResultState {}

class RecipeListLoadingState extends RecipeListResultState {}

class RecipeListLoadedState extends RecipeListResultState {
  final RecipeResponse data;

  RecipeListLoadedState(this.data);
}

class RecipeListErrorState extends RecipeListResultState {
  final ApiException error;

  RecipeListErrorState(this.error);
}
