// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:holticare_app/screens/history_page.dart';
import 'package:holticare_app/screens/home_page.dart';
import 'package:holticare_app/screens/info_page.dart';
import 'package:holticare_app/screens/detection_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const HistoryPage(),
    const InfoPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DetectionPage()),
          );
        },
        backgroundColor: const Color(0xFF83AF91),
        elevation: 2.0,
        child: const Icon(Icons.camera_alt, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            IconButton(
              icon: Icon(Icons.home, color: _selectedIndex == 0 ? const Color(0xFF075F23) : Colors.grey),
              onPressed: () => _onItemTapped(0),
            ),
            IconButton(
              icon: Icon(Icons.history, color: _selectedIndex == 1 ? const Color(0xFF075F23) : Colors.grey),
              onPressed: () => _onItemTapped(1),
            ),
            const SizedBox(width: 40), // Placeholder for FAB
            IconButton(
              icon: Icon(Icons.info, color: _selectedIndex == 2 ? const Color(0xFF075F23) : Colors.grey),
              onPressed: () => _onItemTapped(2),
            ),
             IconButton(
              icon: Icon(Icons.logout, color: Colors.grey),
              onPressed: () {
                FirebaseAuth.instance.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}