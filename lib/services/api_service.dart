import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo_model.dart';

class ApiService {
  final String baseUrl =
      "https://todo-restapi-crud-render.onrender.com";

  //GET
  Future<List<Todo>> getTodos() async {
    final response =
    await http.get(Uri.parse("$baseUrl/get_all_todo"));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);


      if (decoded is List) {
        return decoded.map((e) => Todo.fromJson(e)).toList();
      }


      if (decoded is Map && decoded.containsKey('data')) {
        return (decoded['data'] as List)
            .map((e) => Todo.fromJson(e))
            .toList();
      }

      return [];
    } else {
      throw Exception("Failed to load todos");
    }
  }

  //CREATE
  Future<void> createTodo(String title, String description) async {
    final response = await http.post(
      Uri.parse("$baseUrl/create_todo"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": title,
        "description": description,
      }),
    );

    if (response.statusCode != 201 &&
        response.statusCode != 200) {
      throw Exception("Failed to create todo");
    }
  }

  //UPDATE
  Future<void> updateTodo(
      String id, String title, String description) async {
    final response = await http.put(
      Uri.parse("$baseUrl/update_todo_by_id/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": title,
        "description": description,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update todo");
    }
  }

  //DELETE
  Future<void> deleteTodo(String id) async {
    final response =
    await http.delete(Uri.parse("$baseUrl/delete_todo_by_id/$id"));

    if (response.statusCode != 200) {
      throw Exception("Failed to delete todo");
    }
  }
}