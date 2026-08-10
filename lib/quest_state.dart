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
        final failedQuest = yesterdayQuests.firstWhere(
          (quest) => quest.isCompleted == false,
          
          // 2. The Fallback
          orElse: () => QuestRecord()..title = 'SAFE',
        );
        
        // 3. The New Trap
        if (failedQuest.title != 'SAFE') {
          await prefs.setBool('is_in_penalty', true);
          
          // 4. Save the specific stat that failed
          await prefs.setString('penalty_stat', failedQuest.statType.name);
        }
      }
      
  
      // ---> END AUDIT PHASE <---
    // 1. The clock has struck midnight. Wipe the current quests.
    await isar.writeTxn(() async {
      await isar.questRecords.clear(); 
    });

    // 3. Update the timestamp to today
    await prefs.setString('last_login_date', todayStr);
    
    // 4. Refresh the UI
    await _loadQuests();
  }
}
    // ---> THE ESCAPE METHOD <---
  Future<void> escapePenalty() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. Wipe the locks from device storage
    await prefs.remove('is_in_penalty');
    await prefs.remove('penalty_stat');
    
    // 2. Update the active RAM state
    _isInPenalty = false;
    
    // 3. Blast the signal to the UI to teleport out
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