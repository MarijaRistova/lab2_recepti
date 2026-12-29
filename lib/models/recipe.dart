import 'meal.dart';

class Recipe {
  final Meal meal;
  final String instructions;
  final List<String> ingredients;
  final String youtube;

  const Recipe({
    required this.meal,
    required this.instructions,
    required this.ingredients,
    required this.youtube,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      String ingredient =
          (json['strIngredient$i'] ?? '').toString().trim();

      String measure =
          (json['strMeasure$i'] ?? '').toString().trim();

      if (ingredient.isNotEmpty) {
        ingredients.add('$measure $ingredient'.trim());
      }
    }

    return Recipe(
      meal: Meal.fromJson(json),
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
      youtube: json['strYoutube'] ?? '',
    );
  }
}