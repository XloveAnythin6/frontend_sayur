import 'package:flutter/material.dart';
import 'FoodDetailsPage.dart'; // Pastikan halaman ini sudah ada

class FoodSearchPage extends StatelessWidget {
  final String query;

  const FoodSearchPage({super.key, required this.query});

  // Daftar makanan yang disaring berdasarkan query
  final List<Map<String, dynamic>> foodItems = const [
    {
      "image": "assets/images/food5.png",
      "title": "Avocado Blend with Topping Egg",
      "price": "\$5.8",
      "oldPrice": "\$9.9",
      "rating": 3.6,
    },
    {
      "image": "assets/images/food6.png",
      "title": "Slices of Avocados at Original Bread",
      "price": "\$5.8",
      "oldPrice": "\$9.9",
      "rating": 3.6,
    },
    {
      "image": "assets/images/food7.png",
      "title": "Green Avocados with Oats Bread",
      "price": "\$5.8",
      "oldPrice": "\$9.9",
      "rating": 3.6,
    },
    {
      "image": "assets/images/food8.png",
      "title": "Basil Leaves and Avocado on Sliced Bread",
      "price": "\$5.8",
      "oldPrice": "\$9.9",
      "rating": 3.6,
    },
    {
      "image": "assets/images/food9.png",
      "title": "Original Avocados from Medan",
      "price": "\$5.8",
      "oldPrice": "\$9.9",
      "rating": 3.6,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Results for $query'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Menampilkan daftar makanan berdasarkan pencarian
              ListView.builder(
                itemCount: foodItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = foodItems[index];
                  
                  // Perbaikan: Cek apakah item['price'] memiliki simbol \$ dan kemudian parsing harga
                  double parsedPrice = double.tryParse(item['price'].replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
                  
                  return GestureDetector(
                    onTap: () {
                      // Arahkan ke halaman detail makanan (bisa menggunakan parameter)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FoodDetailsPage(
                            foodTitle: item['title'],
                            foodPrice: parsedPrice,
                            foodImage: item['image'],
                          ),
                        ),
                      );
                    },
                    child: Card(
                      child: Column(
                        children: [
                          Image.asset(item['image'], width: 100, height: 100),
                          Text(item['title']),
                          Text('\$${parsedPrice.toString()}'), // Menampilkan harga dengan format yang benar
                          Row(
                            children: List.generate(
                              item['rating'].toInt(),
                              (index) => const Icon(Icons.star, size: 14, color: Colors.orange),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
