import 'package:flutter/material.dart';

class LessonTextField extends StatefulWidget {
  const LessonTextField({super.key});

  @override
  State<LessonTextField> createState() => _LessonTextFieldState();
}

class _LessonTextFieldState extends State<LessonTextField> {
  String name = '';
  bool isPasswordHidden = true;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // save to API
  void saveToAPI() async {
    print('Saving to API: ${nameController.text}');

    if (formKey.currentState!.validate()) {
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Form is valid'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Name: ${nameController.text}'),
              Text('Email: ${emailController.text}'),
              Text('Password: ${passwordController.text}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text('Form is invalid')),
      );
    }

    print('Name: ${nameController.text}');
    print('Email: ${emailController.text}');
    print('Password: ${passwordController.text}');
  }

  // email regex
  bool isEmailValid(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lesson Text Field')),
      body: Padding(
        padding: const EdgeInsets.all(36),
        child: Center(
          child: Form(
            key: formKey,
            autovalidateMode: .onUserInteraction,
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  onChanged: (value) {
                    name = value;

                    setState(() {});
                  },
                  decoration: InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter your name',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Your name is $name",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    } else if (!isEmailValid(value)) {
                      return 'Email is not valid, example: example@example.com';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: passwordController,
                  obscureText: isPasswordHidden,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    } else if (value.length < 8) {
                      return 'Password must be at least 8 characters long';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          // if (isPasswordHidden) {
                          //   isPasswordHidden = false;
                          // } else {
                          //   isPasswordHidden = true;
                          // }
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                      icon: Icon(Icons.visibility),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter your address',
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.location_on),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                ),
                TextField(),

                ElevatedButton(onPressed: saveToAPI, child: Text('Save')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
