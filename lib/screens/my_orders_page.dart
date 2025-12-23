import 'package:flutter/material.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({Key? key}) : super(key: key);

  // Sample order data for demonstration purposes
  final List<Map<String, dynamic>> orders = const [
    {
      "orderId": "12345",
      "items": "Chicken Egg Indonesia, Basil Leaves and Avocado",
      "totalPrice": "\$15.0",
      "status": "Delivered",
    },
    {
      "orderId": "12346",
      "items": "Fresh Green Fruits Juice Combo",
      "totalPrice": "\$9.2",
      "status": "On the way",
    },
    {
      "orderId": "12347",
      "items": "Avocado Salad With Yoghurt",
      "totalPrice": "\$5.8",
      "status": "Delivered",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  'Order #${order['orderId']}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Items: ${order['items']}',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Total Price: ${order['totalPrice']}',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Status: ${order['status']}',
                      style: TextStyle(
                        fontSize: 14,
                        color: order['status'] == 'Delivered'
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded),
                  onPressed: () {
                    // Navigate to the order details page (if necessary)
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
