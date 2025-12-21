import 'package:flutter/material.dart';

class ProfilePageArguments {
  final String title;
  final int counter;

  ProfilePageArguments({required this.title, required this.counter});
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.arguments});

  final ProfilePageArguments arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(arguments.title)),
      body: Center(child: Text('Counter: ${arguments.counter}')),
    );
  }
}
