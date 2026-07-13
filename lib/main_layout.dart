import 'package:flutter/material.dart';
import 'status_screen.dart'; // Import our existing screen
import 'quests_screen.dart'; // Import the new screen

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  // 1. This variable tracks which tab is currently active (0 = Status, 1 = Quests)
  int _currentIndex = 0;

  // 2. A list of the screens we want to switch between
  final List<Widget> _screens = [
    const StatusScreen(),
    const QuestsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 3. The body displays whichever screen matches the _currentIndex
      body: _screens[_currentIndex],
      
      // 4. Wrapping the nav bar in a Container lets us add the glowing border!
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          // Adds a glowing blue line at the top of the nav bar
          border: Border(
            top: BorderSide(color: const Color(0xFF00E5FF).withOpacity(0.5), width: 1),
          ),
          boxShadow: [
            // A negative Y offset (0, -5) casts the shadow UPWARDS
            BoxShadow(
              color: const Color(0xFF00E5FF).withOpacity(0.15), 
              blurRadius: 15, 
              offset: const Offset(0, -5),
            ),
          ],
        ),
        
        // 5. The actual Flutter navigation widget
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF080C14),
          selectedItemColor: const Color(0xFF00E5FF), // Neon blue when selected
          unselectedItemColor: Colors.white38,        // Dim gray when not
          
          currentIndex: _currentIndex,
          
          // 6. When a tab is tapped, update the index and redraw the screen
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person), // Solid icon when active
              label: "Status",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              activeIcon: Icon(Icons.assignment),
              label: "Quests",
            ),
          ],
        ),
      ),
    );
  }
}