import 'package:flutter/material.dart';
import 'signup_screen.dart'; // Make sure to import the signup screen

class LogoutPage extends StatelessWidget {
  const LogoutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logout'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Perform logout action, like clearing session
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const SignUpScreen()), // Navigate to SignUpScreen or LoginScreen
            );
          },
          child: const Text('Logout'),
        ),
      ),
    );
  }
}
