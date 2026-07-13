import 'package:flutter/material.dart';

// 1. Data Model: A simple blueprint for a single task.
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
  // 2. State: Our list of daily tasks. 
  final List<QuestTask> dailyQuests = [
    QuestTask(title: "100 Push-ups"),
    QuestTask(title: "100 Sit-ups"),
    QuestTask(title: "100 Squats"),
    QuestTask(title: "10km Run"),
    QuestTask(title: "Code for 2 Hours"),
  ];

  // 3. Function to toggle a task's status
  void _toggleTask(int index) {
    setState(() {
      dailyQuests[index].isCompleted = !dailyQuests[index].isCompleted;
    });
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
              // Header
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

              // 4. The Penalty Warning Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF2E93).withOpacity(0.1), // Faint red background
                  border: Border.all(color: const Color(0xFFFF2E93)), // Crimson border
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF2E93).withOpacity(0.2),
                      blurRadius: 15,
                    ),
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

              // 5. ListView is used when you have a list of items that might scroll
              Expanded(
                child: ListView.builder(
                  itemCount: dailyQuests.length,
                  itemBuilder: (context, index) {
                    final task = dailyQuests[index];
                    
                    // 6. GestureDetector lets us tap anything, not just buttons
                    return GestureDetector(
                      onTap: () => _toggleTask(index),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF121A2A),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            // Border turns blue if completed, otherwise dim gray
                            color: task.isCompleted 
                                ? const Color(0xFF00E5FF) 
                                : Colors.white12,
                          ),
                        ),
                        child: Row(
                          children: [
                            // 7. Custom Glowing Checkbox!
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300), // Smooth animation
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
                                  : null, // No icon if not completed
                            ),
                            const SizedBox(width: 16),
                            
                            // Task Title
                            Text(
                              task.title,
                              style: TextStyle(
                                fontSize: 18,
                                color: task.isCompleted ? Colors.white38 : Colors.white,
                                // Add a strikethrough if completed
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