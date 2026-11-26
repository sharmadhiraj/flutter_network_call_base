import 'dart:convert';

import 'package:flutter_network_call_base/models/user.dart';
import 'package:http/http.dart' as http;

const String _baseUrl = "https://dummyjson.com";

Future<List<User>> fetchUsers() async {
  final Map<String, dynamic> json = await _get("/users?limit=12");
  return User.parseList(json["users"]);
}

Future<User> fetchUser(int id) async {
  final Map<String, dynamic> json = await _get("/users/$id");
  return User.fromJson(json);
}

Future<Map<String, dynamic>> _get(String path) async {
  final http.Response response = await http.get(Uri.parse("$_baseUrl$path"));
  if (response.statusCode != 200) {
    throw Exception("Request failed: ${response.statusCode}");
  }
  return jsonDecode(response.body) as Map<String, dynamic>;
}
