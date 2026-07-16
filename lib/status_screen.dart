import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solo_levelling_app/player_state.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final playerState = context.watch<PlayerState>();
    
    // 1. Check if the database is still loading!
    if (playerState.isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF0A0E17),
        body: Center(child: CircularProgressIndicator(color: Color(0xFF00E5FF))),
      );
    }
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "STATUS",
                style: TextStyle(
                  fontSize: 32,
                  letterSpacing: 4.0,
                  color: Color(0xFF00E5FF),
                  shadows: [Shadow(color: Color(0xFF00E5FF), blurRadius: 10)],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "PLAYER: ${playerState.name}", // Pulled from Isar!
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF121A2A),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
                ),
                child: Text(
                  // Now showing your actual Rank and XP progress from the database
                  "Level: ${playerState.level}\nRank: ${playerState.rank}\nXP: ${playerState.currentXp} / ${playerState.targetXp}\nFatigue: 0",
                  style: const TextStyle(fontSize: 18, height: 1.5, color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),
              
              // 2. Updated to use 'unspentStatPoints'
              Text(
                "AVAILABLE POINTS: ${playerState.unspentStatPoints}",
                style: const TextStyle(
                  fontSize: 14, 
                  color: Color(0xFF00E5FF), 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),

              // 3. Updated all the variables to match your new PlayerState getters
              StatBar(
                label: "STR", 
                value: playerState.strength, 
                showAddButton: playerState.unspentStatPoints > 0,
                onAdd: () => playerState.allocatePoint('STR'),
              ),
              StatBar(
                label: "VIT", 
                value: playerState.vitality, 
                showAddButton: playerState.unspentStatPoints > 0,
                onAdd: () => playerState.allocatePoint('VIT'),
              ),
              StatBar(
                label: "AGI", 
                value: playerState.agility, 
                showAddButton: playerState.unspentStatPoints > 0,
                onAdd: () => playerState.allocatePoint('AGI'),
              ),
              StatBar(
                label: "INT", 
                value: playerState.intelligence, 
                showAddButton: playerState.unspentStatPoints > 0,
                onAdd: () => playerState.allocatePoint('INT'),
              ),
              StatBar(
                label: "SEN", 
                value: playerState.perception, 
                showAddButton: playerState.unspentStatPoints > 0,
                onAdd: () => playerState.allocatePoint('SEN'),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}

// ==========================================
// CUSTOM WIDGET: The Reusable Stat Bar
// ==========================================
class StatBar extends StatelessWidget {
  final String label;
  final int value;
  final double maxProgress;
  final bool showAddButton;
  final VoidCallback? onAdd;

  const StatBar({
    super.key,
    required this.label,
    required this.value,
    this.maxProgress = 100, // You can increase this if stats go over 100!
    this.showAddButton = false,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    double fillPercentage = value / maxProgress;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              value.toString(),
              style: const TextStyle(
                color: Color(0xFF00E5FF),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 10,
              decoration: BoxDecoration(
                color: const Color(0xFF121A2A),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fillPercentage.clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E5FF),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: const [
                      BoxShadow(color: Color(0xFF00E5FF), blurRadius: 6, spreadRadius: 1),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 32,
            height: 32,
            child: showAddButton
                ? IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.add_box, color: Color(0xFF00E5FF)),
                    onPressed: onAdd, 
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}