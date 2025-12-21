import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:instinct_mobile/router/app_router.dart';
import 'package:instinct_mobile/screens/favorite_page.dart';
import 'package:instinct_mobile/screens/profile_page.dart';
import 'package:instinct_mobile/theme.dart';

import 'screens/demo_page.dart';
import 'screens/home_screen.dart';
import 'screens/lesson_about_button.dart';
import 'screens/lesson_text_field.dart';
import 'screens/product_list_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    print('MainApp build');

    return MaterialApp(
      themeMode: ThemeMode.light,
      theme: ThemeData(colorScheme: MaterialTheme.lightScheme()),
      darkTheme: ThemeData(colorScheme: MaterialTheme.darkScheme()),
      // home: DemoPage(defaultCounter: 5),
      initialRoute: "/",
      // routes: {
      //   "/": (context) => HomePage(),
      //   "/favorite": (context) => FavoritePage(),
      //   "/profile": (context) => ProfilePage(),
      // },
      onGenerateRoute: AppRouter.instance.generateRoute, // tear-off
    );
  }
}
