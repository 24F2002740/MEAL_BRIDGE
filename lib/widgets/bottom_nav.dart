import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/donate_screen.dart';
import '../screens/volunteer_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/map_screen.dart';

class BottomNav extends StatefulWidget {
  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int currentIndex = 0;

 final List<Widget> screens = [
  const HomeScreen(),
  const DonateScreen(),
  const MapScreen(),
  const VolunteerScreen(), // ✅ FIXED
  const ProfileScreen(), // ✅ FIXED
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea( // ✅ prevents overflow
        child: screens[currentIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: "Donate"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Volunteer"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}