import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solo_levelling_app/player_state.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the player state so the UI updates the millisecond you gain XP
    final player = context.watch<PlayerState>();

    if (player.isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF0A0E17),
        body: Center(child: CircularProgressIndicator(color: Color(0xFF00E5FF))),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17), // Deep System Black/Blue
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. TITLE HEADER
              const Text(
                "STATUS",
                style: TextStyle(
                  fontSize: 32,
                  letterSpacing: 4.0,
                  color: Color(0xFF00E5FF),
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: Color(0xFF00E5FF), blurRadius: 10)],
                ),
              ),
              const SizedBox(height: 24),

              // 2. MAIN PROFILE WINDOW
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF121A2A),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00E5FF).withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "NAME: ${player.name}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                        Text(
                          "LEVEL: ${player.level}",
                          style: const TextStyle(
                            color: Color(0xFF00E5FF),
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            shadows: [Shadow(color: Color(0xFF00E5FF), blurRadius: 8)],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "CLASS: None",
                      style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "RANK: ${player.rank}",
                      style: const TextStyle(color: Color(0xFFFF2E93), fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // XP BAR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("XP", style: TextStyle(color: Colors.white70, fontSize: 12)),
                        Text("${player.currentXp} / ${player.targetXp}", style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: player.currentXp / player.targetXp,
                        minHeight: 8,
                        backgroundColor: Colors.black45,
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5FF)),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 3. AVAILABLE POINTS ALERT
              if (player.unspentStatPoints > 0)
                Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E5FF).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xFF00E5FF)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.arrow_upward, color: Color(0xFF00E5FF)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "AVAILABLE STAT POINTS: ${player.unspentStatPoints}",
                          style: const TextStyle(
                            color: Color(0xFF00E5FF),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // 4. STATS GRID
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF121A2A),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  children: [
                    _buildStatRow("STRENGTH", "STR", player.strength, Colors.orangeAccent),
                    const Divider(color: Colors.white12, height: 24),
                    _buildStatRow("VITALITY", "VIT", player.vitality, Colors.lightGreenAccent),
                    const Divider(color: Colors.white12, height: 24),
                    _buildStatRow("AGILITY", "AGI", player.agility, Colors.purpleAccent),
                    const Divider(color: Colors.white12, height: 24),
                    _buildStatRow("INTELLIGENCE", "INT", player.intelligence, const Color(0xFF00E5FF)),
                    const Divider(color: Colors.white12, height: 24),
                    _buildStatRow("PERCEPTION", "SEN", player.perception, Colors.amberAccent),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to keep the stat rows clean and uniform
  Widget _buildStatRow(String name, String abbr, int value, Color statColor) {
    return Row(
      children: [
        // Stat Abbreviation Badge
        Container(
          width: 50,
          padding: const EdgeInsets.symmetric(vertical: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: statColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: statColor.withOpacity(0.5)),
          ),
          child: Text(
            abbr,
            style: TextStyle(color: statColor, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
        const SizedBox(width: 16),
        // Full Stat Name
        Expanded(
          child: Text(
            name,
            style: const TextStyle(color: Colors.white70, fontSize: 16, letterSpacing: 1.2),
          ),
        ),
        // Stat Value
        Text(
          value.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}