import 'package:flutter/material.dart';
import 'product.dart';
import 'product_block.dart';
import 'cart_page.dart';
import 'profile_page.dart';
import 'login_page.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNavIndex = 0;
  final PageController _pageController = PageController();
  final List<String> categories = ['All', 'Best Seller', 'Chocolate', 'Caramel', 'Gummy'];
  final TextEditingController _searchController = TextEditingController();
  String? selectedCategory; // Track the selected category

  List<Product> products = [
    Product('Chocolate Bar', 'Chocolate', 1.49, 'assets/chocolate_bar.jpeg'),
    Product('Caramel Squares', 'Caramel', 1.99, 'assets/caramelSquare.jpg'),
    Product('Gummy Bears', 'Gummy', 3.99, 'assets/gummy_bear.jpg'),
    Product('Chocolate PB Cup', 'Best Seller', 2.99, 'assets/osheas_PB_cup.jpg'),
    Product('mini Pretzel', 'Chocolate', 4.99, 'assets/mini-pretzels.jpeg'),
    Product('Cordial Cherries', 'Chocolate', 4.49, 'assets/cherries.jpg'),
    Product('Gummy Worm', 'Gummy', 3.89, 'assets/gummy_worm.jpg'),
    Product('Strawberries', 'Best Seller', 5.49, 'assets/Strawberries.jpg'),
    Product('Assorted Clusters', 'Chocolate', 7.99, 'assets/AsstClusters.jpg'),
    Product('Almond Bark', 'Chocolate', 6.49, 'assets/almondbark.jpeg'),
    Product('Marshmallow', 'Best Seller', 4.99, 'assets/marshmellow.jpg'),
    Product('Caramel Turtles', 'Caramel', 8.99, 'assets/turtles.jpg'),
    Product('Jumbo Spice', 'Gummy', 5.99, 'assets/jumbospice.jpeg'),
    Product('Clear Toy', 'Gummy', 4.99, 'assets/clearToy.jpg'),
    Product('Potato Chip', 'Chocolate', 3.99, 'assets/potato-chip.jpg'),
    Product('Caramel Corn', 'Caramel', 2.99, 'assets/Corn.jpg'),
    // Add more products here...
  ];

  List<Product> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = products; // Initially display all products

    // Add a listener to filter the products as the user types
    _searchController.addListener(() {
      _filterProducts();
    });
  }

  void _filterProducts() {
    final searchQuery = _searchController.text.toLowerCase();
    setState(() {
      filteredProducts = products
          .where((product) =>
              product.name.toLowerCase().contains(searchQuery) &&
              (selectedCategory == null || selectedCategory == 'All' || product.category == selectedCategory))
          .toList();
    });
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedNavIndex = index;
    });

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CartPage()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProfilePage()),  // Navigate to Profile Page
      );
    } else if (index == 3) {

    }
  }

  void _setCategory(String category) {
    setState(() {
      selectedCategory = category;
      _filterProducts(); // Reapply the filter when the category is changed
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
      ),
      body: Column(
        children: [
          // Header with logo and title
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Image.asset(
                  'assets/OSheas_logo.png',
                  height: 100,
                ),
                SizedBox(width: 10),
                Text(
                  "Welcome to Oshea's!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
              ],
            ),
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          // Category filter with scrolling
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selectedCategory == category,
                      onSelected: (isSelected) {
                        if (isSelected) {
                          _setCategory(category); // Set the selected category
                        }
                      },
                      selectedColor: Colors.brown[400],
                      backgroundColor: Colors.brown[200],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Product grid
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2x2 grid
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                return ProductBlock(product: filteredProducts[index]);
              },
            ),
          ),
        ],
      ),

      // Bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedNavIndex,
        onTap: _onNavItemTapped,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.brown[300],
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),  // Profile icon
        ],
      ),
    );
  }
}
