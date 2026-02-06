import 'package:flutter/material.dart';
import 'package:mini_ecommerce/screens/product_screen.dart';
import 'package:mini_ecommerce/screens/cart_screen.dart';
import 'package:mini_ecommerce/screens/profile_screen.dart';
import 'package:mini_ecommerce/screens/wishlist_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  List<String> titles = [
    'Home Screen',
    'Cart Screen',
    'Wishlist Screen',
    'Profile Screen',
  ];

  List<Widget> body = [
    ProductScreen(),
    CartScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Haptic Feedback
    // call 60fps
    // onTap
    // onPressed
    // currentIndex = 2

    // state management
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        title: Text('Smart Shop'),
        centerTitle: true,
        // leading: Text('Hello'),
        actions: [
          IconButton(
            onPressed: () {
              print('Clicked on Cart Icon!');
            },
            icon: Icon(Icons.shopping_cart_outlined),
          ),
          // IconButton(
          //   onPressed: () {
          //     print('Clicked on Cart Icon!');
          //   },
          //   icon: Icon(Icons.shopping_cart_outlined),
          // ),
        ],
      ),
      body: body[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.black,
        enableFeedback: true,
        onTap: (int index) {
          // setState
          setState(() {
            _currentIndex = index;
          });
          print('My current index $_currentIndex');
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline_rounded),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_2), label: 'Profile'),
        ],
      ),
    );
  }
}

// 2 Types of Widgets
//  1. State-less widget
//  2. State-ful widget

// diff algo (compare between old widget tree / new widget tree )
// User can see the change..

// widget tree - id: 50
// diff algo
// widget tree - id: 78
