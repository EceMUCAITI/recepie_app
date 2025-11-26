import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal_summary.dart';
import '../models/meal_detail.dart';


class ApiService {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';


  Future<List<Category>> fetchCategories() async {
    final res = await http.get(Uri.parse('$_base/categories.php'));
    if (res.statusCode != 200) throw Exception('Failed to load categories');
    final data = json.decode(res.body);
    final list = (data['categories'] as List).map((c) => Category.fromJson(c)).toList();
    return list;
  }


  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final res = await http.get(Uri.parse('$_base/filter.php?c=$category'));
    if (res.statusCode != 200) throw Exception('Failed to load meals');
    final data = json.decode(res.body);
    if (data['meals'] == null) return [];
    return (data['meals'] as List).map((m) => MealSummary.fromJson(m)).toList();
  }


  Future<List<MealSummary>> searchMeals(String query) async {
    final res = await http.get(Uri.parse('$_base/search.php?s=$query'));
    if (res.statusCode != 200) throw Exception('Search failed');
    final data = json.decode(res.body);
    if (data['meals'] == null) return [];
    return (data['meals'] as List).map((m) => MealSummary.fromJson(m)).toList();
  }


  Future<MealDetail?> fetchMealDetail(String id) async {
    final res = await http.get(Uri.parse('$_base/lookup.php?i=$id'));
    if (res.statusCode != 200) throw Exception('Failed to load meal detail');
    final data = json.decode(res.body);
    if (data['meals'] == null) return null;
    return MealDetail.fromJson(data['meals'][0]);
  }


  Future<MealDetail?> fetchRandomMeal() async {
    final res = await http.get(Uri.parse('$_base/random.php'));
    if (res.statusCode != 200) throw Exception('Failed to load random meal');
    final data = json.decode(res.body);
    if (data['meals'] == null) return null;
    return MealDetail.fromJson(data['meals'][0]);
  }
}