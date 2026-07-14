import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solo_levelling_app/player_state.dart';
import 'main_layout.dart'; // Import the main layout

// 1. The main() function is the starting point of every Dart program.
void main() {
  runApp(
    // 1. We wrap the app in ChangeNotifierProvider so every screen can access PlayerState
    ChangeNotifierProvider(
      create: (context) => PlayerState(),
      child: const SoloLevelingApp(),
    ),
  );
}

// 2. We use a StatelessWidget because our app's overall theme doesn't change on the fly.
class SoloLevelingApp extends StatelessWidget {
  const SoloLevelingApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 3. MaterialApp is a wrapper that gives us navigation and theming for free.
    return MaterialApp(
      title: 'Solo Leveling System',
      debugShowCheckedModeBanner: false, // Hides the annoying "DEBUG" banner
      
      // 4. This is where we define our global "System" theme
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF080C14), // Deep sapphire black
        primaryColor: const Color(0xFF00E5FF), // Neon System Blue
        // Default text style for the app
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          headlineLarge: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold),
        ),
      ),
      
      // The first screen the user sees
      home: const MainLayout(), 
    );
  }
}