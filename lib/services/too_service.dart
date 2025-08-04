import 'dart:convert';

import 'package:http/http.dart'as http;
//All todo api call will be here
class TodoService{

  static Future<bool> deleteById(id) async {
    final url = 'https://todoeasy.pythonanywhere.com/rejalar/$id/';
    final uri = Uri.parse(url);
    final response = await http.delete(uri);
    return response.statusCode == 200 || response.statusCode == 204;
  }


  static Future<List?> fetchTodos()async{
    final url = 'https://todoeasy.pythonanywhere.com/rejalar/';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body) as List;
      return result;
    }else {
      return null;
    }
  }
  static Future<bool> updateTodo(int id, Map body) async{

    final url = 'https://todoeasy.pythonanywhere.com/rejalar/$id/';
    final uri = Uri.parse(url);

    final response = await http.put(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 200;
  }
  static Future<bool> addTodo(Map body) async {
    final url = 'https://todoeasy.pythonanywhere.com/rejalar/';
    final uri = Uri.parse(url);

    final response = await http.post(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 201;
  }
}