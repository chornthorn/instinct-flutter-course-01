import 'package:flutter/material.dart';
import 'package:instinct_mobile/pages/home_page.dart';
import 'package:instinct_mobile/pages/user_profile_page.dart';
import 'package:instinct_mobile/providers/config_provider.dart';
import 'package:instinct_mobile/providers/user_provider.dart';
import 'package:instinct_mobile/providers/user_viewmodel.dart';

void main() {
  final userViewModel = UserViewModel();

  runApp(
    ConfigProvider(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      apiKey: '1234567890',
      child: UserProvider(notifier: userViewModel, child: App()),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: UserProfilePage.routeName,
      onGenerateRoute: (settings) {
        if (settings.name == HomePage.routeName) {
          return MaterialPageRoute(builder: (context) => HomePage());
        } else if (settings.name == UserProfilePage.routeName) {
          return MaterialPageRoute(builder: (context) => UserProfilePage());
        }

        return null;
      },
    );
  }
}
