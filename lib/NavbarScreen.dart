import 'package:flutter/material.dart';
import 'package:my_app/ChartScreen.dart';
import 'package:my_app/HomeScreen.dart';
import 'package:my_app/MessageScreen.dart';
import 'package:my_app/Profile.dart';
import 'package:my_app/UploadScreen.dart';
import 'package:my_app/widget/Images.dart';
import 'package:my_app/widget/Ratingbar.dart';
import 'package:unicons/unicons.dart';





class MyBottomNavBar extends StatefulWidget {
  const MyBottomNavBar({super.key});

  @override
  State<MyBottomNavBar> createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> pages = [ 
     const HomeScreen(),
      const UploadScreen(),
       ////////////// this is known as  generic list like we can add nay type of name in it like int string etc.
  
    const ChartScreen(),
   
    const Message(),
    const Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
         
          BottomNavigationBarItem(icon: Icon(UniconsLine.upload), label: 'Upload'),
          BottomNavigationBarItem(icon: Icon(UniconsLine.chart_pie), label: 'Chart'),
           BottomNavigationBarItem(icon: Icon(UniconsLine.home_alt), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(UniconsLine.comment_alt), label: 'SMS'),
          BottomNavigationBarItem(icon: Icon(UniconsLine.user_circle), label: 'Profile'),
        ],
      ),
    );
  }
}
