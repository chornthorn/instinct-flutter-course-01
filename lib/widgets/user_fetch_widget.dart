import 'package:flutter/material.dart';
import 'package:instinct_mobile/providers/user_provider.dart';

class UserFetchWidget extends StatelessWidget {
  const UserFetchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = UserProvider.of(context);

    return ElevatedButton(
      onPressed: userProvider?.fetchUser,
      child: Text('Fetch User'),
    );
  }
}
