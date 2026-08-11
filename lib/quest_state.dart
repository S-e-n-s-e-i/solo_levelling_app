import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'models/quest_record.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuestState extends ChangeNotifier {
  final Isar isar;
  List<QuestRecord> quests = [];

  bool _isInPenalty = false;
  bool get isInPenalty => _isInPenalty;
  // 1. The Synchronous Constructor
  QuestState({required this.isar}) {
    // Fire off the async pipeline
    _initialize();
  }

  // 2. The Asynchronous Pipeline
  Future<void> _initialize() async {
    // 1. Read the penalty flag immediately on boot
    final prefs = await SharedPreferences.getInstance();
    _isInPenalty = prefs.getBool('is_in_penalty') ?? false;

    // 2. Run the midnight check (which might trigger a NEW penalty)
    await checkDailyReset(); 

    // 3. Re-read the penalty flag just in case the midnight check changed it
    _isInPenalty = prefs.getBool('is_in_penalty') ?? false;

    // 4. Load UI data
    await _loadQuests();     
  }

  Future<void> checkDailyReset() async {
  final prefs = await SharedPreferences.getInstance();
  final lastLoginDate = prefs.getString('last_login_date');
  
  // Get today's date formatted as a simple string (e.g., "2026-08-03")
  final now = DateTime.now();
  final todayStr = "${now.year}-${now.month}-${now.day}";

  // If there is no saved date (first launch) or the dates don't match (new day)
  if (lastLoginDate != todayStr) {

      // If lastLoginDate is not null, it means they played before. 
      // Let's check if they left anything unfinished yesterday.
      if (lastLoginDate != null) {
        final yesterdayQuests = await isar.questRecords.where().findAll();
        
        // ---> THE UPGRADED AUDIT <---
        // 1. Find the specific quest that was failed
        final failedQuests = yesterdayQuests.where((quest) => !quest.isCompleted).toList();
        
        if (failedQuests.isNotEmpty) {
          // 2. Transform into unique stat names using Set deduplication
          final List<String> failedStats = failedQuests
              .map((quest) => quest.statType.name)
              .toSet()
              .toList();

          // 3. Persist the array and trap flag to local storage
          await prefs.setBool('is_in_penalty', true);
          await prefs.setStringList('penalty_stats', failedStats);
        }
      }

      // Clear yesterday's records and re-seed for today
      await isar.writeTxn(() async {
        await isar.questRecords.clear(); 
      });

      await prefs.setString('last_login_date', todayStr);
      await _loadQuests();
    }
  }
        
        
    // ---> THE ESCAPE METHOD <---
  Future<void> escapePenalty() async {
    final prefs = await SharedPreferences.getInstance();

    // Wipe all persistent penalty keys from Android XML storage
    await prefs.remove('is_in_penalty');
    await prefs.remove('penalty_stats');
    await prefs.remove('penalty_stat'); // Cleans up legacy single-stat key if present

    _isInPenalty = false;
    notifyListeners();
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