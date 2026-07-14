import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'models/quest_record.dart';

class QuestState extends ChangeNotifier {
  final Isar isar;
  List<QuestRecord> quests = [];

  QuestState({required this.isar}) {
    _loadQuests();
  }

  // 1. Read all quests from the database
  Future<void> _loadQuests() async {
    // Find all records in the questRecords collection
    quests = await isar.questRecords.where().findAll();
    
    // If the database is empty (first launch), create the default daily quests
    if (quests.isEmpty) {
      await addQuest("100 Push-ups");
      await addQuest("100 Sit-ups");
      await addQuest("100 Squats");
      await addQuest("10km Run");
      
      // Fetch them again now that we've added them
      quests = await isar.questRecords.where().findAll();
    }
    notifyListeners(); // Tell the UI to draw the list
  }

  // 2. Add a new quest
  Future<void> addQuest(String title) async {
    final newQuest = QuestRecord()..title = title;
    
    await isar.writeTxn(() async {
      await isar.questRecords.put(newQuest);
    });
    
    await _loadQuests(); // Refresh the list
  }

  // 3. Toggle completion status
  Future<void> toggleQuest(QuestRecord quest) async {
    // Flip the boolean
    quest.isCompleted = !quest.isCompleted;
    
    // Optimistically update UI so the checkbox feels instant
    notifyListeners(); 
    
    // Save the new state in the background
    await isar.writeTxn(() async {
      await isar.questRecords.put(quest);
    });
  }
}