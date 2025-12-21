import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:instinct_mobile/screens/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? _image;

  // pick image from gallery
  void pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _image = File(image.path);
      });
    }
  }

  List<MyBottomItem> items = [
    MyBottomItem(icon: Icons.home, label: "Home", index: 0),
    MyBottomItem(icon: Icons.qr_code, label: "QR Code", index: 1),
    MyBottomItem(icon: Icons.settings, label: "Settings", index: 2),
    MyBottomItem(icon: Icons.logout, label: "Logout", index: 3),
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Core Layout")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final args = ProfilePageArguments(
                  title: "Hello From Home Page",
                  counter: 10,
                );
                Navigator.pushReplacementNamed(
                  context,
                  "/profile",
                  // arguments: {"counter": 10, "title": "Hello From Home Page"},
                  arguments: args,
                );
              },
              child: Text("Profile"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/favorite");
              },
              child: Text("Favorite"),
            ),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Text(
                      "Hello សួរស្ដី",
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: pickImage, child: Text("Pick Image")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: pickImage, child: Text("Pick Image")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: pickImage,
        child: Icon(Icons.add_a_photo),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var item in items)
            GestureDetector(
              onTap: () {
                setState(() {
                  currentIndex = item.index;
                });
              },
              child: Column(
                children: [
                  Icon(
                    item.icon,
                    size: 24,
                    color: currentIndex == item.index
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  SizedBox(height: 10),
                  Text(
                    item.label,
                    style: TextStyle(
                      color: currentIndex == item.index
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class MyBottomItem {
  final IconData icon;
  final String label;
  final int index;

  MyBottomItem({required this.icon, required this.label, required this.index});
}
