import 'package:flutter/material.dart';

class ConfigProvider extends InheritedWidget {
  const ConfigProvider({
    super.key,
    required super.child,
    required this.baseUrl,
    required this.apiKey,
  });

  final String baseUrl;
  final String apiKey;

  static ConfigProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ConfigProvider>();
  }

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}
