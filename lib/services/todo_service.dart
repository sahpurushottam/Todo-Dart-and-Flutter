// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:http/http.dart' as http;

// All todo api call will be here

class TodoService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  // 🔴 DELETE
  static Future<bool> deleteById(String id) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');

      final response = await http.delete(uri);

      print('DELETE Status: ${response.statusCode}');
      print('DELETE Body: ${response.body}');

      return response.statusCode == 200;
    } catch (e) {
      print('Delete Exception: $e');
      return false;
    }
  }

  // 🟢 FETCH
  static Future<List?> fetchTodo() async {
    try {
      final uri = Uri.parse(baseUrl);

      print('Fetching todos from: $uri');

      final response = await http.get(uri);

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as List;
        return result;
      } else {
        print('Fetch Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Fetch Exception: $e');
      return null;
    }
  }

  // 🟡 UPDATE
  static Future<bool> updateTodo(String id, Map body) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');

      final response = await http.put(
        uri,
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json'},
      );

      print('UPDATE Status: ${response.statusCode}');
      print('UPDATE Body: ${response.body}');

      return response.statusCode == 200;
    } catch (e) {
      print('Update Exception: $e');
      return false;
    }
  }

  // 🔵 ADD
  static Future<bool> addTodo(Map body) async {
    try {
      final uri = Uri.parse(baseUrl);

      final response = await http.post(
        uri,
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json'},
      );

      print('ADD Status: ${response.statusCode}');
      print('ADD Body: ${response.body}');

      return response.statusCode == 201;
    } catch (e) {
      print('Add Exception: $e');
      return false;
    }
  }
}
