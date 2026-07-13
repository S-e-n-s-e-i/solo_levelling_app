import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Scaffold provides the basic structure (App bars, floating buttons, body).
    return Scaffold(
      
      // 2. The SafeArea ensures our UI doesn't overlap with phone notches or status bars.
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0), // Adds 20 pixels of breathing room around the edges
          
          // 3. Column aligns its children vertically, from top to bottom.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to the left
            children: [
              
              const Text(
                "STATUS",
                style: TextStyle(
                  fontSize: 32,
                  letterSpacing: 4.0, // Spreads the letters out for a dramatic effect
                  color: Color(0xFF00E5FF),
                  shadows: [
                    // This creates our neon glow effect!
                    Shadow(color: Color(0xFF00E5FF), blurRadius: 10),
                  ],
                ),
              ),
              
              const SizedBox(height: 10), // A simple way to add vertical space
              
              const Text(
                "PLAYER: SUNG JIN-WOO",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              
              const SizedBox(height: 40),

              // A placeholder for where our stat bars will go
              Container(
                width: double.infinity, // Takes up full width
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF121A2A), // Slightly lighter panel color
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
                ),
                child: const Text(
                  "Level: 1\nJob: None\nFatigue: 0",
                  style: TextStyle(fontSize: 18, height: 1.5, color: Colors.white),
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}