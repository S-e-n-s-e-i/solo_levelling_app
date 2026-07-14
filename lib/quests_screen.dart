import 'dart:ui'; // Needed for the BackdropFilter (blur effect)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solo_levelling_app/player_state.dart';

class QuestTask {
  String title;
  bool isCompleted;

  QuestTask({required this.title, this.isCompleted = false});
}

class QuestsScreen extends StatefulWidget {
  const QuestsScreen({super.key});

  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> {
  final List<QuestTask> dailyQuests = [
    QuestTask(title: "100 Push-ups"),
    QuestTask(title: "100 Sit-ups"),
    QuestTask(title: "100 Squats"),
    QuestTask(title: "10km Run"),
    QuestTask(title: "Code for 2 Hours"),
  ];

  // 1. A flag to ensure we only show the popup once per day/session
  bool _rewardClaimed = false;

  void _toggleTask(int index) {
    setState(() {
      dailyQuests[index].isCompleted = !dailyQuests[index].isCompleted;
    });

    // 2. Check if ALL tasks are completed
    // .every() goes through the list and returns true ONLY if every single item matches the condition.
    bool allDone = dailyQuests.every((task) => task.isCompleted);

    if (allDone && !_rewardClaimed) {
      _rewardClaimed = true; // Mark as claimed so it doesn't pop up again
      _showLevelUpDialog();  // Trigger the popup!
    }
  }

  // 3. The function that builds and displays our glowing overlay
  void _showLevelUpDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Forces the user to tap the "Accept" button
      builder: (BuildContext context) {
        // BackdropFilter blurs everything behind the popup
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Dialog(
            backgroundColor: Colors.transparent, // We make the default background invisible
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF121A2A).withOpacity(0.9),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF00E5FF)),
                boxShadow: const [
                  BoxShadow(color: Color(0xFF00E5FF), blurRadius: 20, spreadRadius: -5),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Makes the box wrap tightly around its contents
                children: [
                  const Text(
                    "SYSTEM ALERT",
                    style: TextStyle(
                      color: Color(0xFF00E5FF),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "DAILY QUEST COMPLETED!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Reward details
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Column(
                      children: [
                        Text("Rewards:", style: TextStyle(color: Colors.white70)),
                        SizedBox(height: 8),
                        Text("+1 Level", style: TextStyle(color: Color(0xFF00E5FF), fontSize: 18)),
                        Text("+3 Stat Points", style: TextStyle(color: Color(0xFF00E5FF), fontSize: 18)),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Accept Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00E5FF),
                        foregroundColor: Colors.black, // Text color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      onPressed: () {
                        context.read<PlayerState>().grantLevelUpRewards();
                        Navigator.of(context).pop(); // Closes the dialog!
                      },
                      child: const Text(
                        "ACCEPT",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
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
                "DAILY QUESTS",
                style: TextStyle(
                  fontSize: 32,
                  letterSpacing: 4.0,
                  color: Color(0xFF00E5FF),
                  shadows: [Shadow(color: Color(0xFF00E5FF), blurRadius: 10)],
                ),
              ),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF2E93).withOpacity(0.1),
                  border: Border.all(color: const Color(0xFFFF2E93)),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFFFF2E93).withOpacity(0.2), blurRadius: 15),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Color(0xFFFF2E93)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "WARNING: Failure to complete daily quests will result in a penalty zone teleportation.",
                        style: TextStyle(color: Color(0xFFFF2E93), fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              Expanded(
                child: ListView.builder(
                  itemCount: dailyQuests.length,
                  itemBuilder: (context, index) {
                    final task = dailyQuests[index];
                    return GestureDetector(
                      onTap: () => _toggleTask(index),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF121A2A),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: task.isCompleted ? const Color(0xFF00E5FF) : Colors.white12,
                          ),
                        ),
                        child: Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: task.isCompleted ? const Color(0xFF00E5FF) : Colors.transparent,
                                border: Border.all(
                                  color: task.isCompleted ? const Color(0xFF00E5FF) : Colors.white38,
                                ),
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: task.isCompleted
                                    ? [const BoxShadow(color: Color(0xFF00E5FF), blurRadius: 10)]
                                    : [],
                              ),
                              child: task.isCompleted
                                  ? const Icon(Icons.check, size: 18, color: Colors.black)
                                  : null,
                            ),
                            const SizedBox(width: 16),
                            Text(
                              task.title,
                              style: TextStyle(
                                fontSize: 18,
                                color: task.isCompleted ? Colors.white38 : Colors.white,
                                decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}