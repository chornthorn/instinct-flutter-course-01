import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:instinct_mobile/data/models/user.dart';

class UserServiceApi {
  final String baseUrl;

  UserServiceApi({required this.baseUrl});

  Future<User> getUser(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/users/$id'));
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return User.fromJson(json);
  }
}
