import 'package:flutter/material.dart';
import 'package:instinct_mobile/screens/favorite_page.dart';
import 'package:instinct_mobile/screens/home_screen.dart';
import 'package:instinct_mobile/screens/profile_page.dart';

class AppRouter {
  static final AppRouter _instance = AppRouter._internal();

  factory AppRouter() {
    return _instance;
  }

  AppRouter._internal();

  static AppRouter get instance => _instance;

  Route<dynamic>? generateRoute(RouteSettings settings) {
    if (settings.name == "/") {
      return MaterialPageRoute(builder: (context) => HomePage());
    } else if (settings.name == "/favorite") {
      return MaterialPageRoute(builder: (context) => FavoritePage());
    } else if (settings.name == "/profile") {
      final arg = settings.arguments as ProfilePageArguments;
      return MaterialPageRoute(
        builder: (context) => ProfilePage(arguments: arg),
      );
    }
    return null;
  }
}
