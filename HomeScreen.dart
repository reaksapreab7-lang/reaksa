import 'package:flutter/material.dart';
import 'package:flutter_application_8/CartScreen.dart';
import 'package:flutter_application_8/CoffeeListScreen.dart';
import 'package:flutter_application_8/FavoritesScreen.dart';
import 'package:flutter_application_8/Models.dart';
import 'package:flutter_application_8/ProfileScreen.dart';
import 'package:flutter_application_8/SampleData.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<CartItem> cartItems = [];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void addToCart(CartItem item) {
    setState(() {
      final existingIndex = cartItems.indexWhere(
        (cartItem) =>
            cartItem.coffee.name == item.coffee.name &&
            cartItem.chocolateType == item.chocolateType &&
            cartItem.size == item.size,
      );

      if (existingIndex != -1) {
        cartItems[existingIndex].quantity += item.quantity;
      } else {
        cartItems.add(item);
      }
    });
  }

  void removeFromCart(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  void updateQuantity(int index, int quantity) {
    setState(() {
      if (quantity > 0) {
        cartItems[index].quantity = quantity;
      } else {
        cartItems.removeAt(index);
      }
    });
  }

  void toggleFavorite(Coffee coffee) {
    setState(() {
      coffee.isFavorite = !coffee.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      CoffeeListScreen(
        coffeeList: coffeeList,
        addToCart: addToCart,
        toggleFavorite: toggleFavorite,
      ),
      FavoritesScreen(
        coffeeList: coffeeList,
        addToCart: addToCart,
        toggleFavorite: toggleFavorite,
      ),
      CartScreen(
        cartItems: cartItems,
        removeFromCart: removeFromCart,
        updateQuantity: updateQuantity,
      ),
      ProfileScreen(),
    ];

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF6F4E37),
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'ទំព័រដើម',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_rounded),
              label: 'សំណព្វ',
            ),
            BottomNavigationBarItem(
              icon: Stack(
                children: [
                  Icon(Icons.shopping_cart_rounded),
                  if (cartItems.isNotEmpty)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${cartItems.length}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
              label: 'កន្ត្រក',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'គណនី',
            ),
          ],
        ),
      ),
    );
  }
}
