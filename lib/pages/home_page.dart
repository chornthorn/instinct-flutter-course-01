import 'package:flutter/material.dart';
import 'package:instinct_mobile/pages/user_profile_page.dart';
import 'package:instinct_mobile/providers/user_provider.dart';

class HomePage extends StatelessWidget {
  static const String routeName = '/';

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = UserProvider.of(context);

    final user = userProvider?.user;

    return ListenableBuilder(
      listenable: userProvider!,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(title: Text('Home Page')),
          body: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, UserProfilePage.routeName);
                },
                child: Text('View Profile'),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              userProvider.fetchUser();
            },
            child: Icon(Icons.refresh),
          ),
        );
      },
    );
  }
}
