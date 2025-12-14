import 'package:flutter/material.dart';

class LessonAboutButton extends StatelessWidget {
  const LessonAboutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lesson About Button')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onLongPress: () {},
              onPressed: () async {
                await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Alert'),
                    content: Text('Are you sure you want to click me?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          print('User clicked Cancel');
                          Navigator.of(context).pop();
                        },
                        child: Text('Cancel'),
                      ),
                      ElevatedButton(onPressed: () {}, child: Text('OK')),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                elevation: 4,
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(36),
                ),
              ),
              child: Row(
                mainAxisSize: .min,
                children: [Icon(Icons.add), Text('Click me')],
              ),
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {},
              child: Text('Click me'),
              style: OutlinedButton.styleFrom(),
            ),
            SizedBox(height: 20),
            TextButton(onPressed: () {}, child: Text('Click me')),
            SizedBox(height: 20),
            IconButton(onPressed: () {}, icon: Icon(Icons.add)),
            SizedBox(height: 20),
            FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add),
              label: Text('Click me'),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
          SizedBox(width: 10),
          FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
