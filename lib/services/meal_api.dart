import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories: ${response.statusCode}');
    }

    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic>? categoryList = json['categories'] as List<dynamic>?;

    if (categoryList == null) {
      return [];
    }

    return categoryList
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final encodedCategory = Uri.encodeQueryComponent(category);
    final response = await http
        .get(Uri.parse('$baseUrl/filter.php?c=$encodedCategory'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals: ${response.statusCode}');
    }

    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic>? mealList = json['meals'] as List<dynamic>?;

    if (mealList == null) {
      return [];
    }

    return mealList
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Meal?> fetchMealById(String id) async {
    final encodedId = Uri.encodeQueryComponent(id);
    final response = await http
        .get(Uri.parse('$baseUrl/lookup.php?i=$encodedId'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details: ${response.statusCode}');
    }

    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic>? mealList = json['meals'] as List<dynamic>?;

    if (mealList == null || mealList.isEmpty) {
      return null;
    }

    return Meal.fromJson(mealList.first as Map<String, dynamic>);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final encodedQuery = Uri.encodeQueryComponent(query);
    final response = await http
        .get(Uri.parse('$baseUrl/search.php?s=$encodedQuery'));

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals: ${response.statusCode}');
    }

    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic>? mealList = json['meals'] as List<dynamic>?;

    if (mealList == null || mealList.isEmpty) {
      return [];
    }

    return mealList
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
