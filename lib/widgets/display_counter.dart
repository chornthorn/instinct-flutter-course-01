import 'package:flutter/material.dart';

class DisplayCounter extends StatelessWidget {
  const DisplayCounter({super.key, required this.counter});

  final int counter;

  @override
  Widget build(BuildContext context) {
    return Text('$counter');
  }
}
