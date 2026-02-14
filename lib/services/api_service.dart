import 'dart:convert';
import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:foodlens_ai/data/exceptions/api_exception.dart';
import 'package:foodlens_ai/data/models/recipe_response.dart';
import 'package:http/http.dart' as http;
import 'package:foodlens_ai/data/models/recipe_model.dart';

class ApiService {
  static const String _baseUrl = 'www.themealdb.com';

  Future<RecipeResponse> searchRecipes(String query) async {
    try {
      final uri = Uri.https(_baseUrl, '/api/json/v1/1/search.php', {
        's': query,
      });

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return RecipeResponse.fromJson(jsonData);
      }

      throw _handleStatusCode(response.statusCode);
    } on Exception catch (e) {
      debugPrint(e.toString());
      throw _handleError(e);
    }
  }

  Future<RecipeModel?> getRecipeById(String id) async {
    try {
      final uri = Uri.https(_baseUrl, '/api/json/v1/1/lookup.php', {'i': id});

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        final recipeResponse = RecipeResponse.fromJson(jsonData);

        return recipeResponse.meals.isNotEmpty
            ? recipeResponse.meals.first
            : null;
      }

      throw _handleStatusCode(response.statusCode);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  ApiException _handleStatusCode(int statusCode) {
    if (statusCode >= 500) {
      return ApiException(
        'Server error occurred. Please try again later.',
        type: ApiErrorType.server,
      );
    } else if (statusCode >= 400) {
      return ApiException(
        'Client error occurred. Please check your request.',
        type: ApiErrorType.client,
      );
    } else {
      return ApiException(
        'Failed to load data: $statusCode',
        type: ApiErrorType.unknown,
      );
    }
  }

  ApiException _handleError(Exception e) {
    if (e is SocketException || e is HttpException) {
      return ApiException(
        'No internet connection. Please check your network.',
        type: ApiErrorType.network,
      );
    } else if (e is FormatException) {
      return ApiException(
        'Invalid response format from server.',
        type: ApiErrorType.server,
      );
    } else {
      return ApiException(
        'An unexpected error occurred: $e',
        type: ApiErrorType.unknown,
      );
    }
  }
}
