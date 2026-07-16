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
  Future<void> addQuest(String title, StatType statType, int xpValue) async {
    final newQuest = QuestRecord()
      ..title = title
      ..statType = statType
      ..xpValue = xpValue
      ..isCompleted = false;
    
    await isar.writeTxn(() async {
      await isar.questRecords.put(newQuest);
    });
    
    await _loadQuests();
  }

  // 3. Toggle completions
  Future<void> toggleQuest(QuestRecord quest) async {
    quest.isCompleted = !quest.isCompleted;
    notifyListeners(); // Immediate UI update
    
    await isar.writeTxn(() async {
      await isar.questRecords.put(quest);
    });
  }
}