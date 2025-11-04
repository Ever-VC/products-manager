import 'package:flutter/material.dart';
import 'package:producs_manager/presentation/screens/home_screen.dart';
import 'package:producs_manager/presentation/screens/product_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  final lstScreens = [HomeScreen(), ProductScreen()];
  int selScreenIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selScreenIndex, children: lstScreens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selScreenIndex,
        onTap: (value) {
          setState(() {
            selScreenIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            label: 'Inicio',
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
          ),
          BottomNavigationBarItem(
            label: 'Productos',
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag_rounded),
          ),
        ],
      ),
    );
  }
}
