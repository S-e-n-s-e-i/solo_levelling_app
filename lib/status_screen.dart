import 'package:flutter/material.dart';

// 1. Upgraded to StatefulWidget so it can remember and change data!
class StatusScreen extends StatefulWidget {
  const StatusScreen({super.key});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  // 2. These are our State variables. When these change, the UI updates.
  int availablePoints = 5;
  
  int str = 15;
  int vit = 12;
  int agi = 14;
  int intStat = 10;
  int sen = 11;

  // 3. The function to increase a stat and decrease available points
  void _allocatePoint(String statName) {
    if (availablePoints > 0) {
      // setState() is magic. It updates the variables AND redraws the screen.
      setState(() {
        availablePoints--;
        
        switch (statName) {
          case 'STR': str++; break;
          case 'VIT': vit++; break;
          case 'AGI': agi++; break;
          case 'INT': intStat++; break;
          case 'SEN': sen++; break;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
              const Text(
                "PLAYER: SUNG JIN-WOO",
                style: TextStyle(fontSize: 16, color: Colors.white70),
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
                child: const Text(
                  "Level: 1\nJob: None\nFatigue: 0",
                  style: TextStyle(fontSize: 18, height: 1.5, color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),
              
              // This text now dynamically reads the availablePoints variable!
              Text(
                "AVAILABLE POINTS: $availablePoints",
                style: const TextStyle(
                  fontSize: 14, 
                  color: Color(0xFF00E5FF), 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),

              // 4. We pass the variables and the function down to our StatBars
              StatBar(
                label: "STR", 
                value: str, 
                showAddButton: availablePoints > 0,
                onAdd: () => _allocatePoint('STR'),
              ),
              StatBar(
                label: "VIT", 
                value: vit, 
                showAddButton: availablePoints > 0,
                onAdd: () => _allocatePoint('VIT'),
              ),
              StatBar(
                label: "AGI", 
                value: agi, 
                showAddButton: availablePoints > 0,
                onAdd: () => _allocatePoint('AGI'),
              ),
              StatBar(
                label: "INT", 
                value: intStat, 
                showAddButton: availablePoints > 0,
                onAdd: () => _allocatePoint('INT'),
              ),
              StatBar(
                label: "SEN", 
                value: sen, 
                showAddButton: availablePoints > 0,
                onAdd: () => _allocatePoint('SEN'),
              ),

            ],
          ),
        ),
      ),
    );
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
  final VoidCallback? onAdd; // This allows us to pass a function as a parameter!

  const StatBar({
    super.key,
    required this.label,
    required this.value,
    this.maxProgress = 100,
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
          
          // 5. The Add Button (Only shows if there are available points)
          const SizedBox(width: 10),
          SizedBox(
            width: 32,
            height: 32,
            child: showAddButton
                ? IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.add_box, color: Color(0xFF00E5FF)),
                    onPressed: onAdd, // Triggers the function passed from above
                  )
                : const SizedBox.shrink(), // Takes up no space if hidden
          ),
        ],
      ),
    );
  }
}