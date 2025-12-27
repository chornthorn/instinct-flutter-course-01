import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:instinct_mobile/common/constants/app_const.dart';
import 'package:instinct_mobile/data/models/user.dart';

class UserViewModel extends ChangeNotifier {
  User? user;
  bool isLoading = false;

  Future<void> fetchUser() async {
    isLoading = true;
    notifyListeners(); // setState()

    final baseUrl = AppConst.baseUrl;
    final response = await http.get(Uri.parse('$baseUrl/users/1'));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final user = User(
        id: json['id'].toString(),
        name: json['name'],
        email: json['email'],
      );

      this.user = user;
    }

    isLoading = false;
    notifyListeners();
  }
}
