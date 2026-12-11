import 'package:flutter_test/flutter_test.dart';

import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Meal.fromJson keeps only the non-empty ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strMeal': 'Test Meal',
      'strMealThumb': 'https://example.com/a.jpg',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': '',
      'strMeasure2': '',
      'strIngredient3': null,
      'strMeasure3': null,
    });

    expect(meal.name, 'Test Meal');
    expect(meal.ingredients, ['3/4 cup soy sauce']);
  });
}
