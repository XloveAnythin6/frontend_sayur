import 'package:flutter/material.dart';

class ElementsPage extends StatelessWidget {
  const ElementsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Framework7 Elements'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildElementItem('Accordion'),
          _buildElementItem('Action Sheet'),
          _buildElementItem('Appbar'),
          _buildElementItem('Autocomplete'),
          _buildElementItem('Badge'),
          _buildElementItem('Buttons'),
        ],
      ),
    );
  }

  Widget _buildElementItem(String elementName) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      leading: const Icon(Icons.extension),
      title: Text(elementName),
      onTap: () {
        // Navigate to detailed page for the selected element
      },
    );
  }
}
