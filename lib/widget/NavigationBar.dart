import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final IconData icon;
  final String label;
  final int currentIndex;
  final String selectedItemColor;
  final String unselectedItemColor;

  const Navbar({
    super.key,
    required this.icon,
    required this.label, 
   required this.selectedItemColor,
     required this.currentIndex,
     required this.unselectedItemColor,
     
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
         unselectedItemColor: Colors.grey,
         selectedItemColor: Colors.amber[800],
             items: [
        BottomNavigationBarItem(
          icon: Icon(icon),
          label: label,
        ),
      ],
    );
  }
}
