import 'package:flutter/material.dart';
import 'package:instinct_mobile/providers/user_provider.dart';
import 'package:instinct_mobile/widgets/user_card.dart';
import 'package:instinct_mobile/widgets/user_fetch_widget.dart';

class UserProfilePage extends StatefulWidget {
  static const String routeName = '/user-profile';

  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  @override
  Widget build(BuildContext context) {
    final userProvider = UserProvider.of(context);
    print('profile page built');

    return Scaffold(
      appBar: AppBar(title: Text('User Profile')),
      body: ListenableBuilder(
        listenable: userProvider!,
        builder: (context, child) {
          print('listenable builder built');
          return Column(
            spacing: 20,
            children: [
              if (userProvider.isLoading)
                Center(child: CircularProgressIndicator())
              else
                userProvider.user != null
                    ? Center(child: UserCard(user: userProvider.user!))
                    : Center(child: Text('No user found')),

              UserFetchWidget(),
            ],
          );
        },
      ),
    );
  }
}
