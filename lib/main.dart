import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'screens/home_page.dart';
import 'screens/cart_page.dart';

// app starting point
void main() {
  runApp(const MyApp());
}

// main app widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping App',

      // remove debug banner
      debugShowCheckedModeBanner: false,

      // app theme and colors
      theme: ThemeData(
        primaryColor: AppColors.primaryColor,
        fontFamily: 'Roboto',
      ),

      // first screen when app opens
      home: const MainPage(),
    );
  }
}

// main page with bottom navigation
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  // store current selected tab index
  int _currentIndex = 0;

  // list of pages for navigation
  final List<Widget> _pages = [
    const HomePage(), // home screen
    const CartPage(), // cart screen
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // show page based on selected index
      body: _pages[_currentIndex],

      // bottom navigation container
      bottomNavigationBar: Container(

        // add shadow above navbar
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),

        // bottom navigation bar
        child: BottomNavigationBar(

          // current active tab
          currentIndex: _currentIndex,

          // when user clicks a tab
          onTap: (index) {

            // allow only home and cart tabs
            if (index == 0 || index == 1) {
              setState(() {
                _currentIndex = index; // change active page
              });
            }
          },

          // keep icons fixed
          type: BottomNavigationBarType.fixed,

          // background color
          backgroundColor: Colors.white,

          // active icon color
          selectedItemColor: AppColors.primaryColor,

          // inactive icon color
          unselectedItemColor: Colors.grey,

          // hide labels
          showSelectedLabels: false,
          showUnselectedLabels: false,

          // navigation items
          items: [

            // home tab
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),

            // cart tab
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),

            // favorite (not working yet)
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Favorite',
            ),

            // messages (not working yet)
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'Messages',
            ),

            // profile (not working yet)
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
