import 'package:flutter/material.dart';

class FoodDetailsPage extends StatelessWidget {
  final String foodTitle;
  final double foodPrice;
  final String foodImage;

  const FoodDetailsPage({
    super.key,
    required this.foodTitle,
    required this.foodPrice,
    required this.foodImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(foodTitle)),
      body: Column(
        children: [
          Image.asset(foodImage),
          Text(foodTitle, style: TextStyle(fontSize: 24)),
          Text('\$$foodPrice', style: TextStyle(fontSize: 20)),
          // Additional details here
        ],
      ),
    );
  }
}
