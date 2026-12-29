import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/meal_category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String endpoint) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$endpoint'),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } else {
      throw Exception('Failed to load data');
    }
  }

  // 1. Get all categories
  Future<List<MealCategory>> getCategories() async {
    final data = await _get('categories.php');

    final List categories = data['categories'] ?? [];

    return categories
        .map((item) => MealCategory.fromJson(item))
        .toList();
  }

  // 2. Get meals by category
  Future<List<Meal>> getMeals(String category) async {
    final encodedCategory = Uri.encodeQueryComponent(category);

    final data = await _get('filter.php?c=$encodedCategory');

    final List meals = data['meals'] ?? [];

    return meals
        .map((item) => Meal.fromJson(item))
        .toList();
  }

  // 3. Search meals by name and category
  Future<List<Meal>> searchMeals(
    String category,
    String query,
  ) async {
    if (query.trim().isEmpty) {
      return getMeals(category);
    }

    final encodedQuery = Uri.encodeQueryComponent(query.trim());

    final data = await _get('search.php?s=$encodedQuery');

    final List meals = data['meals'] ?? [];

    return meals
        .map((item) => Meal.fromJson(item))
        .where((meal) =>
            meal.category.toLowerCase() ==
            category.toLowerCase())
        .toList();
  }

  // 4. Get recipe details
  Future<Recipe> getRecipe(String id) async {
    final data = await _get('lookup.php?i=$id');

    final List meals = data['meals'] ?? [];

    if (meals.isEmpty) {
      throw Exception('Recipe not found');
    }

    return Recipe.fromJson(meals.first);
  }

  // 5. Get random recipe
  Future<Recipe> getRandomRecipe() async {
    final data = await _get('random.php');

    final List meals = data['meals'] ?? [];

    if (meals.isEmpty) {
      throw Exception('Recipe not found');
    }

    return Recipe.fromJson(meals.first);
  }
}