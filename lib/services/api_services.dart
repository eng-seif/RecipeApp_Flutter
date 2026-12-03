import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipeapp/models/recipe.dart';

class ApiServices {
  static const String baseUrl = "https://dummyjson.com";

  static Future<bool> Login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse("http://192.168.1.6:5176/api/Auth/login"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'emailOrUsername': username, 'password': password}),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> Register(
    String name,
    String username,
    String email,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("http://192.168.1.6:5176/api/Auth/register"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'username': username,
          'email': email,
          'password': password,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<List<Recipe>> getRecipe() async {
    final response = await http.get(
      Uri.parse("$baseUrl/recipes"),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final list = body['recipes'] as List<dynamic>;
      return list
          .map((e) => Recipe.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('failed');
    }
  }

  Future<Recipe> getSingleRecipe(int id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/recipes/$id"),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return Recipe.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception("failed");
    }
  }

  Future<bool> addRecipe(
    String name,
    List<String> ingredients,
    List<String> instructions,
    int time,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/recipes/add"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'ingredients': ingredients,
          'instructions': instructions,
          'time': time,
        }),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}
