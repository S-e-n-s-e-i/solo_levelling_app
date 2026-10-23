import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:provider/provider.dart';

import 'package:solo_levelling_app/player_state.dart';
import 'package:solo_levelling_app/quest_state.dart';
import 'package:solo_levelling_app/models/quest_record.dart'; 

class QuestsScreen extends StatefulWidget {
  const QuestsScreen({super.key});

  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> {
  bool _rewardClaimed = false;

  // Helper for System Colors
  Color _getStatColor(StatType type) {
    switch (type) {
      case StatType.strength: return Colors.orangeAccent;
      case StatType.intelligence: return const Color(0xFF00E5FF);
      case StatType.agility: return Colors.purpleAccent;
      case StatType.vitality: return Colors.lightGreenAccent;
      case StatType.perception: return Colors.amberAccent;
    }
  }

  // Helper for System Abbreviations
  String _getStatAbbreviation(StatType type) {
    switch (type) {
      case StatType.strength: return "STR";
      case StatType.intelligence: return "INT";
      case StatType.agility: return "AGI";
      case StatType.vitality: return "VIT";
      case StatType.perception: return "SEN";
    }
  }

    void _handleTaskToggle(QuestRecord task) async {
    if (task.isCompleted) {
      return;
    }

    final questState = context.read<QuestState>();
    final playerState = context.read<PlayerState>();

    // 1. Toggle the quest in the database
    await questState.toggleQuest(task);

    // 2. If it was just completed, grant the specific stat points!
    if (task.isCompleted) {
      playerState.addStatXp(task.statType, task.xpValue);
    }

    // 3. Check if ALL tasks are completed for the Grand Daily Reward
    bool allDone = questState.quests.isNotEmpty && questState.quests.every((q) => q.isCompleted);

    if (allDone && !_rewardClaimed) {
      _rewardClaimed = true;
      _showLevelUpDialog();  
    }
  }

  void _showLevelUpDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Dialog(
            backgroundColor: Colors.transparent,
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
                mainAxisSize: MainAxisSize.min,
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
                    "DAILY QUESTS CLEARED!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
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
                        Text("All Stats Up", style: TextStyle(color: Color(0xFF00E5FF), fontSize: 18)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00E5FF),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                      onPressed: () {
                        context.read<PlayerState>().grantLevelUpRewards();
                        Navigator.of(context).pop();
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

  void _showAddQuestDialog(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    StatType selectedStat = StatType.strength;
    int xpReward = 15; // Default XP
    bool isRecurring = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Dialog(
                backgroundColor: const Color(0xFF121A2A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: Color(0xFF00E5FF), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "NEW SYSTEM QUEST",
                        style: TextStyle(
                          color: Color(0xFF00E5FF),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: titleController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: "e.g. Study for exams, 100 Pushups...",
                          hintStyle: TextStyle(color: Colors.white38),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white24),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF00E5FF)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text("TARGET STAT:", style: TextStyle(color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<StatType>(
                            value: selectedStat,
                            dropdownColor: const Color(0xFF121A2A),
                            icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF00E5FF)),
                            isExpanded: true,
                            style: const TextStyle(color: Colors.white, fontSize: 16),
                            onChanged: (StatType? newValue) {
                              if (newValue != null) {
                                setDialogState(() => selectedStat = newValue);
                              }
                            },
                            items: StatType.values.map<DropdownMenuItem<StatType>>((StatType value) {
                              return DropdownMenuItem<StatType>(
                                value: value,
                                child: Text(value.name.toUpperCase()),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      SwitchListTile(
                        title: const Text(
                          'REPEATS DAILY',
                          style: TextStyle(color: Colors.white70),
                        ),
                        value: isRecurring,
                        onChanged: (bool newValue) {
                          setDialogState(() {
                            isRecurring = newValue;
                          });
                        },
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00E5FF).withOpacity(0.1),
                            foregroundColor: const Color(0xFF00E5FF),
                            side: const BorderSide(color: Color(0xFF00E5FF)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                         onPressed: () async {
                            if (titleController.text.isNotEmpty) {
                              final questState = context.read<QuestState>();

                              if (isRecurring) {
                                await questState.addRecurringQuest(
                                  titleController.text,
                                  selectedStat,
                                  xpReward,
                                );
                              } else {
                                await questState.addQuest(
                                  titleController.text,
                                  selectedStat,
                                  xpReward,
                                );
                              }

                              if (context.mounted) {
                                Navigator.pop(context);
                              }
                            }
                          },
                          child: const Text("ISSUE QUEST", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Watch the live database via Provider
    final questState = context.watch<QuestState>();
    final dailyQuests = questState.quests;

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
              // Penalty Warning Box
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
                        style: TextStyle(
                          color: Color(0xFFFF2E93),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Dynamic List of Quests from the Database
              Expanded(
                child: ListView.builder(
                  itemCount: dailyQuests.length,
                  itemBuilder: (context, index) {
                    final task = dailyQuests[index]; 
                    
                    return Dismissible(
                      key: Key(task.id.toString()), // Using task.id here
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red.withOpacity(0.8), 
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20.0),
                        child: const Icon(Icons.delete_sweep, color: Colors.white, size: 30),
                      ),
                      onDismissed: (direction) {
                        context.read<QuestState>().deleteQuest(task.id); // Using task.id here
                      },
                      child: GestureDetector(
                        onTap: () => _handleTaskToggle(task),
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
                              // Glowing Checkbox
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
                              
                              // Task Details (Title & Stat Badge)
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      task.title,
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: task.isCompleted ? Colors.white38 : Colors.white,
                                        decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    // The Stat Badge
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: _getStatColor(task.statType).withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(color: _getStatColor(task.statType).withOpacity(0.5), width: 0.8),
                                      ),
                                      child: Text(
                                        "${_getStatAbbreviation(task.statType)} +${task.xpValue} XP",
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: _getStatColor(task.statType),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF00E5FF).withOpacity(0.2),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Color(0xFF00E5FF)),
          borderRadius: BorderRadius.circular(8),
        ),
        onPressed: () => _showAddQuestDialog(context),
        child: const Icon(Icons.add, color: Color(0xFF00E5FF)),
      )
    );
  }
}