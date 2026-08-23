import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int index) onTap;
  const BottomBar({super.key, required this.onTap, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      unselectedItemColor: Colors.blueGrey,
      selectedItemColor: Colors.pink,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Search'),
        // BottomNavigationBarItem(icon: Icon(Icons.plus_one), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.shop_2_outlined), label: 'category'),
        BottomNavigationBarItem(icon: Icon(Icons.save_alt_sharp), label: 'save'),
      ],
    );
  }
}
