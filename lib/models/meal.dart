/// One meal from TheMealDB.
///
/// filter.php only returns id, name and thumbnail, so the other fields
/// can be null. lookup.php and search.php return all fields.
class Meal {
  final String id;
  final String name;
  final String thumbnail; // image URL
  final String? category;
  final String? area; // country, for example "Japanese"
  final String? instructions;
  final String? youtube;
  final List<String> ingredients; // for example "3/4 cup soy sauce"

  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
    this.area,
    this.instructions,
    this.youtube,
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // The API does not give a list of ingredients. It gives 20 separate
    // fields: strIngredient1..20 and strMeasure1..20. Unused ones are
    // empty or null, so we keep only the non-empty ones.
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (name != null && name.toString().trim().isNotEmpty) {
        ingredients.add('${measure ?? ''} $name'.trim());
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      youtube: json['strYoutube'],
      ingredients: ingredients,
    );
  }

  /// Used to save a favorite on the device. We only save what the
  /// Favorites list needs; the full recipe is loaded again from the API.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
    };
  }
}
