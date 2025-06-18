import 'package:flutter/material.dart';
import 'package:car_rental_aaplication/bottomnavigation/chart.dart';
import 'package:car_rental_aaplication/bottomnavigation/booking_cares_list.dart';
import 'package:car_rental_aaplication/bottomnavigation/profile.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/car_rental_homepage.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = [
    CarRentalHomePage(),
    BookingList(),
    ChartPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: currentIndex,
          onTap: (int index) {
            setState(() {
              currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.amber,
          unselectedItemColor: Colors.white70,
          showUnselectedLabels: true,
          items: [
            buildItem(Icons.home, "Home", 0),
            buildItem(Icons.book_online, "Booking", 1),
            buildItem(Icons.graphic_eq, "Chart", 2),
            buildItem(Icons.person, "Profile", 3),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem buildItem(IconData icon, String label, int index) {
    final bool isSelected = currentIndex == index;
    return BottomNavigationBarItem(
      label: label,
      icon: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? const Color.fromARGB(255, 29, 28, 28).withOpacity(0.3)
                  : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 2,
          ),
        ),
        child: Icon(icon, size: 24),
      ),
    );
  }
}
