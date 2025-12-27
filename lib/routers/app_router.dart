import 'package:flutter/material.dart';
import 'package:instinct_mobile/pages/home_page.dart';
import 'package:instinct_mobile/pages/user_profile_page.dart';

class AppRouter {
  static const String home = '/';
  static const String userProfile = '/user-profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (context) => HomePage());
      case userProfile:
        return MaterialPageRoute(builder: (context) => UserProfilePage());
      default:
        return MaterialPageRoute(builder: (context) => HomePage());
    }
  }
}
