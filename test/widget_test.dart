import 'package:flutter_test/flutter_test.dart';
import 'package:lab2_recepti/models/recipe.dart';

void main() {
  test('Recipe is correctly created from JSON', () {
    final recipe = Recipe.fromJson({
      'idMeal': '1',
      'strMeal': 'Chicken Soup',
      'strCategory': 'Chicken',
      'strMealThumb': '',
      'strInstructions': 'Cook the chicken.',
      'strIngredient1': 'Chicken',
      'strMeasure1': '500g',
      'strIngredient2': 'Salt',
      'strMeasure2': '1 tsp',
      'strYoutube': '',
    });

    expect(recipe.meal.name, 'Chicken Soup');
    expect(recipe.meal.category, 'Chicken');
    expect(recipe.ingredients.length, 2);
    expect(recipe.ingredients.first, '500g Chicken');
    expect(recipe.youtube, isEmpty);
  });
}