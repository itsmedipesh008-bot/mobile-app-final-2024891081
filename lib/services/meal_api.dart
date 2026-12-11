import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

/// All calls to TheMealDB are in this one class, not in the widgets.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Sends a GET request and returns the decoded JSON.
  /// Throws an Exception if the request fails, so the screen can show
  /// an error message with a Retry button.
  Future<Map<String, dynamic>> _getJson(
    String path, [
    Map<String, String>? params,
  ]) async {
    // Uri.replace(queryParameters: ...) safely encodes text like "beef stew".
    final uri = Uri.parse('$baseUrl/$path').replace(queryParameters: params);
    final response =
        await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Server error (${response.statusCode})');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Turns the "meals" list into Meal objects.
  /// When nothing is found the API sends {"meals": null}, not an empty list,
  /// so we check for null first. Otherwise the app would crash.
  List<Meal> _parseMeals(Map<String, dynamic> data) {
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  /// Home screen: all categories.
  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('categories.php');
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  /// Meal list screen: meals in one category (only id, name, thumbnail).
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _getJson('filter.php', {'c': category});
    return _parseMeals(data);
  }

  /// Detail screen: the full recipe of one meal.
  Future<Meal> fetchMealDetail(String id) async {
    final data = await _getJson('lookup.php', {'i': id});
    final meals = _parseMeals(data);
    if (meals.isEmpty) {
      throw Exception('Meal not found');
    }
    return meals.first;
  }

  /// Search screen: meals whose name matches the text.
  Future<List<Meal>> searchMeals(String query) async {
    final data = await _getJson('search.php', {'s': query});
    return _parseMeals(data);
  }
}
