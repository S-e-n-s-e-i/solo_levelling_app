import 'package:flutter/material.dart';
// Import your screens here! Update the quest screen import to match your actual file name
import 'package:solo_levelling_app/status_screen.dart';
import 'package:solo_levelling_app/quests_screen.dart'; // Uncomment and fix this import!

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 1; // Starting on 1 so it opens to the Status screen for now

  // The screens the navigation bar will switch between
  final List<Widget> _screens = [
    const QuestsScreen(), // Replace with your actual quest screen widget!
    const StatusScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      // IndexedStack remembers the state of your screens so they don't reload every time you tap
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: const Color(0xFF00E5FF).withOpacity(0.3), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF121A2A),
          currentIndex: _currentIndex,
          selectedItemColor: const Color(0xFF00E5FF), // System Neon Blue
          unselectedItemColor: Colors.white54,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
          unselectedLabelStyle: const TextStyle(letterSpacing: 1.0),
          onTap: (index) {
            setState(() {
              _currentIndex = index; // This changes the active tab!
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_late_outlined),
              activeIcon: Icon(Icons.assignment),
              label: 'QUESTS',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'STATUS',
            ),
          ],
        ),
      ),
    );
  }
}