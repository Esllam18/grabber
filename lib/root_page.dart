import 'package:flutter/material.dart';
import 'package:grabber/core/consts/app_colors.dart';

import 'package:grabber/features/home/views/pages/home_view_body.dart';
import 'package:grabber/test.dart'; // Assuming GoRouter for navigation

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  bool isAdmin = false;

  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = <Widget>[
      HomeViewBody(),
      FavoritesPage(),
      ProfileView(),
      SearchPage(),
      MenuView(),
    ];
    return Scaffold(
      backgroundColor: AppColors.white,
      body: widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: botton_navigation_Bar(),
    );
  }

  // ignore: non_constant_identifier_names
  BottomNavigationBar botton_navigation_Bar() {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border_outlined),
          label: 'Favourite',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_2_outlined),
          label: 'Profile',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
      ],
      currentIndex: _selectedIndex,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.black,
      onTap: _onItemTapped,
      backgroundColor: AppColors.white,
    );
  }
}
