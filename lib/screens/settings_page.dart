import 'package:flutter/material.dart';
import '../theme/app_theme.dart'; // This imports the app theme.

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // You can change the theme or add settings functionality here
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AppBarTheme()),
            );
          },
          child: const Text('Change App Theme'),
        ),
      ),
    );
  }
}
