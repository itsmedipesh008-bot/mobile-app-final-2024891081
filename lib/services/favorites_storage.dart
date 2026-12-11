import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

/// Saves favorite meals on the device with shared_preferences,
/// so they are still there after the app is closed and opened again.
///
/// shared_preferences can store a `List<String>`, so each meal is
/// saved as one JSON string.
class FavoritesStorage {
  static const String _key = 'favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  Future<void> _saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> texts =
        meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, texts);
  }

  Future<bool> isFavorite(String mealId) async {
    final meals = await loadFavorites();
    return meals.any((meal) => meal.id == mealId);
  }

  /// Adds the meal if it is not a favorite yet, otherwise removes it.
  /// Returns true if the meal is a favorite after the change.
  Future<bool> toggleFavorite(Meal meal) async {
    final meals = await loadFavorites();
    final bool wasFavorite = meals.any((m) => m.id == meal.id);
    if (wasFavorite) {
      meals.removeWhere((m) => m.id == meal.id);
    } else {
      meals.add(meal);
    }
    await _saveFavorites(meals);
    return !wasFavorite;
  }
}
