import 'package:flutter/material.dart';
import 'package:instinct_mobile/providers/user_viewmodel.dart';

class UserProvider extends InheritedNotifier<UserViewModel> {
  const UserProvider({
    super.key,
    required super.child,
    required UserViewModel notifier,
  }) : super(notifier: notifier);

  static UserViewModel? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<UserProvider>()!.notifier;
  }

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}
