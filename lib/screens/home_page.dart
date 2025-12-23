import 'package:flutter/material.dart';
import 'food_searchpage.dart';
import '../widgets/ingredient_item.dart';
import '../widgets/menu_item.dart';
import 'menu_detail_page.dart';
import 'message_page.dart';
import 'settings_page.dart';
import 'elements_page.dart';
import 'logout_page.dart';
import 'my_orders_page.dart';
import 'notifications_page.dart';
import 'profile_screen.dart';
import '../services/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _apiService = ApiService();
  
  // Dummy Data - Ingredients (Now Categories)
  final List<Map<String, dynamic>> _dummyIngredients = const [
    {"image": "assets/images/grape.jpg", "title": "Grapes"},
    {"image": "assets/images/coconut.jpg", "title": "Coconut"},
    {"image": "assets/images/tomato.jpg", "title": "Tomato"},
    {"image": "assets/images/carrot.jpg", "title": "Carrot"},
    {"image": "assets/images/corn.jpg", "title": "Corn"},
    {"image": "assets/images/strawberry.jpg", "title": "Strawberry"},
    {"image": "assets/images/banana.jpg", "title": "Banana"},
    {"image": "assets/images/eggplant.jpg", "title": "Aubergine"},
  ];

  // Dummy Data - Menus
  final List<Map<String, dynamic>> _dummyMenus = const [
    {
      "image": "assets/images/food2.jpg",
      "title": "Chicken Egg Indonesia",
      "ingredients": "Egg, Chicken, Avocado",
      "rating": 4.5,
      "reviews": 128,
      "price": 9.2,
      "oldPrice": "\$12.4"
    },
    {
      "image": "assets/images/food3.jpg",
      "title": "Basil Leaves and Avocado on Slice",
      "ingredients": "Bread, Avocado, Basil",
      "rating": 4.7,
      "reviews": 152,
      "price": 5.8,
      "oldPrice": "\$9.9"
    },
    {
      "image": "assets/images/food4.jpg",
      "title": "Fresh Green Fruits Juice Combo",
      "ingredients": "Apple, Spinach, Kiwi",
      "rating": 4.6,
      "reviews": 97,
      "price": 9.2,
      "oldPrice": "\$12.4"
    },
    {
      "image": "assets/images/food1.jpg",
      "title": "Avocado Salad With Yoghurt",
      "ingredients": "Avocado, Lettuce, Yoghurt",
      "rating": 4.8,
      "reviews": 185,
      "price": 5.8,
      "oldPrice": "\$9.9"
    },
  ];

  List<Map<String, dynamic>> _ingredients = [];
  List<Map<String, dynamic>> _menus = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Initialize with dummy data
    _ingredients = List.from(_dummyIngredients);
    _menus = List.from(_dummyMenus);
    _fetchData();
  }

  Future<void> _fetchData() async {
    final categories = await _apiService.getCategories();
    final menus = await _apiService.getMenus();
    
    if (mounted) {
      setState(() {
        // Merge Categories into Ingredients
        // Mapping API category to Ingredient format: {"image": ..., "title": ...}
        for (var cat in categories) {
          _ingredients.add({
             "image": "assets/images/grape.jpg", // Placeholder as requested
             "title": cat['name'] ?? 'Unknown',
             "isApi": true, // Flag to identify if needed
          });
        }

        // Merge API Menus
        for (var menu in menus) {
          _menus.add({
            "image": "assets/images/food2.jpg", // Placeholder as requested
            "title": menu['name'] ?? 'No Name',
            "ingredients": menu['description'] ?? 'No description',
            "rating": 4.5, // Default rating
            "reviews": 0,
            "price": (menu['price'] is int) ? (menu['price'] as int).toDouble() : (menu['price'] ?? 0.0),
            "oldPrice": "", // No old price
            "isApi": true,
          });
        }
        
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F5F2),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.notifications_none_rounded, color: Colors.green),
          ),
        ],
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('User Name'),
              accountEmail: Text('user@example.com'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.green),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.green),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: Colors.black),
              title: const Text('My Order'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyOrdersPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.black),
              title: const Text('Notifications'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NotificationsPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_circle, color: Colors.black),
              title: const Text('Profile'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.message, color: Colors.black),
              title: const Text('Messages'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MessagesPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.apps, color: Colors.black),
              title: const Text('Elements'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ElementsPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text('Settings'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SettingsPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.black),
              title: const Text('Logout'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LogoutPage()),
                );
              },
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Sayur Healthy Food\nApp Version 1.0.1',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Find food here',
                    border: InputBorder.none,
                    icon: Icon(Icons.search),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Ingredients', // Label remains Ingredients as requested
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 18),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _ingredients.length,
                  separatorBuilder: (context, index) =>
                  const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final item = _ingredients[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                FoodSearchPage(query: item['title']),
                          ),
                        );
                      },
                      child: IngredientItem(
                        image: item['image'],
                        title: item['title'],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/food1.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(
                    child: Text(
                      'Fresh Inside\nHealthy Outside',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Top Rated Menus',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 18),
                ],
              ),
              const SizedBox(height: 20),
              GridView.builder( // Changed to builder to handle dynamic list
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.8,
                ),
                itemCount: _menus.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final menu = _menus[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MenuDetailPage(
                            image: menu['image'],
                            title: menu['title'],
                            ingredients: menu['ingredients'],
                            rating: menu['rating'],
                            reviews: menu['reviews'],
                            price: '\$${menu['price']}',
                          ),
                        ),
                      );
                    },
                    child: MenuItem(
                      image: menu['image'],
                      title: menu['title'],
                      oldPrice: menu['oldPrice'] ?? '',
                      newPrice: '\$${menu['price']}',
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
