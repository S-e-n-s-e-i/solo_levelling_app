import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'models/quest_record.dart';

class QuestState extends ChangeNotifier {
  final Isar isar;
  List<QuestRecord> quests = [];

  QuestState({required this.isar}) {
    _loadQuests();
  }

  // 1. Load all quests from Isar
  Future<void> _loadQuests() async {
    quests = await isar.questRecords.where().findAll();
    
    // If empty, seed our new stat-based daily quest list
    if (quests.isEmpty) {
      await addQuest("100 Push-ups", StatType.strength, 15);
      await addQuest("Write Flutter Code for 1 hour", StatType.intelligence, 25);
      await addQuest("Wake up immediately at alarm", StatType.agility, 10);
      await addQuest("Drink 3L of water", StatType.vitality, 10);
      await addQuest("10 minutes of deep meditation", StatType.perception, 15);
      
      quests = await isar.questRecords.where().findAll();
    }
    notifyListeners();
  }

  // 2. Add custom quests with custom stats and XP
  // Add this inside your QuestState class!
  Future<void> addQuest(String title, StatType statType, int xpReward) async {
    final newQuest = QuestRecord()
      ..title = title
      ..statType = statType
      ..xpValue = xpReward
      ..isCompleted = false;

    await isar.writeTxn(() async {
      await isar.questRecords.put(newQuest);
    });
    
    // Refresh the list after adding
    await _loadQuests(); // Assuming you have a loadQuests() method, or just update your local list
    notifyListeners();
  }

  // 3. Toggle completions
  Future<void> toggleQuest(QuestRecord quest) async {
    quest.isCompleted = !quest.isCompleted;
    notifyListeners(); // Immediate UI update
    
    await isar.writeTxn(() async {
      await isar.questRecords.put(quest);
    });
  }
  // ---> PASTE THIS NEW FUNCTION <---
  Future<void> deleteQuest(int id) async {
    await isar.writeTxn(() async {
      await isar.questRecords.delete(id);
    });
    // This forces the UI to redraw without the deleted item
    await _loadQuests(); 
  }
}