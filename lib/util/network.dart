import 'dart:convert';

import 'package:flutter_network_call_base/models/user.dart';
import 'package:http/http.dart' as http;

const String baseUrl = "https://dummyjson.com/";

Future<List<User>> getUserList() async {
  final response = await http.get(Uri.parse("${baseUrl}users?per_page=12"));
  var jsonData = json.decode(response.body);
  return User.parseList(jsonData["users"]);
}

Future<User> getUserDetail(int userId) async {
  final response = await http.get(Uri.parse("${baseUrl}users/$userId"));
  var jsonData = json.decode(response.body);
  return User.fromJson(jsonData);
}
