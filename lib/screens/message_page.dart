import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages List'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMessageItem('Sam Verdinand', 'Read', 'OK. Lorem ipsum dolor sect...', '2m ago'),
          _buildMessageItem('Freddie Ronan', 'Pending', 'OK. Lorem ipsum dolor sect...', '2m ago'),
          _buildMessageItem('Ethan Jacoby', 'Read', 'OK. Lorem ipsum dolor sect...', '2m ago'),
          _buildMessageItem('Alfie Mason', 'Pending', 'OK. Lorem ipsum dolor sect...', '2m ago'),
          _buildMessageItem('Archie Parker', 'Read', 'OK. Lorem ipsum dolor sect...', '2m ago'),
        ],
      ),
    );
  }

  Widget _buildMessageItem(String name, String status, String message, String time) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
      trailing: Text(
        status,
        style: TextStyle(
          color: status == 'Read' ? Colors.green : Colors.orange,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: () {},
    );
  }
}
