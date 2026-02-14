import 'package:flutter/widgets.dart';
import 'package:foodlens_ai/data/exceptions/api_exception.dart';
import 'package:foodlens_ai/data/models/recipe_model.dart';
import 'package:foodlens_ai/data/models/recipe_response.dart';
import 'package:foodlens_ai/services/api_service.dart';
import 'package:foodlens_ai/static/recipe_list_result.dart';

class RecipeController extends ChangeNotifier {
  final ApiService _apiService;

  RecipeController({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  RecipeListResultState _state = RecipeListNoneState();
  RecipeListResultState get state => _state;

  String _currentQuery = '';
  String get currentQuery => _currentQuery;

  Future<void> searchRecipes(String query) async {
    if (query.isEmpty) {
      _state = RecipeListLoadedState(RecipeResponse(meals: []));
      notifyListeners();
      return;
    }

    _currentQuery = query;
    _state = RecipeListLoadingState();
    notifyListeners();

    try {
      final response = await _apiService.searchRecipes(query);
      _state = RecipeListLoadedState(response);
    } on ApiException catch (e) {
      _state = RecipeListErrorState(e);
    } catch (e) {
      final error = ApiException(
        'An unexpected error occurred',
        type: .unknown,
      );
      _state = RecipeListErrorState(error);
    } finally {
      notifyListeners();
    }
  }

  Future<void> retry() async {
    if (_currentQuery.isNotEmpty) {
      await searchRecipes(_currentQuery);
    }
  }

  void clear() {
    _state = RecipeListNoneState();
    _currentQuery = '';
    notifyListeners();
  }

  Future<RecipeModel?> getRecipeById(String id) async {
    try {
      return await _apiService.getRecipeById(id);
    } on ApiException catch (e) {
      _state = RecipeListErrorState(e);
      notifyListeners();
      return null;
    } catch (e) {
      final error = ApiException(
        'An unexpected error occurred',
        type: .unknown,
      );
      _state = RecipeListErrorState(error);
      notifyListeners();
      return null;
    }
  }
}
