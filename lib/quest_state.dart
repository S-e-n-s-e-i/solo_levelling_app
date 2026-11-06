import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'models/quest_record.dart';
import 'models/quest_template.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuestState extends ChangeNotifier {
  final Isar isar;
  List<QuestRecord> quests = [];

  Future<void>? _dailyResetFuture;
  AppLifecycleListener? _lifecycleListener;

  bool _isInPenalty = false;
  bool get isInPenalty => _isInPenalty;
  // 1. The Synchronous Constructor
  QuestState({required this.isar}) {
    _lifecycleListener = AppLifecycleListener(
      onResume: () async {
        await checkDailyReset();
      },
    );

    // Fire off the async pipeline
    _initialize();
  }

  @override
  void dispose() {
    _lifecycleListener?.dispose();
    super.dispose();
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

   // NEW FUNCTION - looks at yesterday's quests, flags penalties, then cleans up correctly
  Future<void> _auditYesterdayAndClean(SharedPreferences prefs) async {
    final currentQuests = await isar.questRecords.where().findAll();

    final failedRecurring = currentQuests
        .where((q) => q.templateId != null && !q.isCompleted)
        .toList();

    if (failedRecurring.isNotEmpty) {
      final failedStats = failedRecurring.map((q) => q.statType.name).toSet().toList();
      await prefs.remove('penalty_end_time_ms');
      await prefs.setBool('is_in_penalty', true);
      await prefs.setStringList('penalty_stats', failedStats);    }

    await isar.writeTxn(() async {
      for (final q in currentQuests) {
        final isRecurring = q.templateId != null;
        final isFinishedToDo = q.templateId == null && q.isCompleted;
        if (isRecurring || isFinishedToDo) {
          await isar.questRecords.delete(q.id);
        }
        // An unfinished to-do matches neither condition above, so it
        // falls through here completely untouched - that's the carry-over.
      }
    });
  }

    // NEW FUNCTION - makes today's fresh copy of every active recurring quest
  Future<void> _generateTodaysRecurringQuests() async {
    final activeTemplates = await isar.questTemplates.filter().isActiveEqualTo(true).findAll();
    final now = DateTime.now();

    await isar.writeTxn(() async {
      for (final template in activeTemplates) {
        final freshQuest = QuestRecord()
          ..title = template.title
          ..statType = template.statType
          ..xpValue = template.xpValue
          ..templateId = template.id
          ..isCompleted = false
          ..dateCreated = now;
        await isar.questRecords.put(freshQuest);
      }
    });
  }

  
  Future<void> checkDailyReset() {
    final runningReset = _dailyResetFuture;

    if (runningReset != null) {
      return runningReset;
    }

    final reset = () async {
      final prefs = await SharedPreferences.getInstance();
      final lastLoginDate = prefs.getString('last_login_date');
      final now = DateTime.now();
      final todayStr = "${now.year}-${now.month}-${now.day}";

      if (lastLoginDate == todayStr) {
        return;
      }

      if (lastLoginDate != null) {
        await _auditYesterdayAndClean(prefs);
      }

      await _generateTodaysRecurringQuests();

      await prefs.setString('last_login_date', todayStr);
      _isInPenalty = prefs.getBool('is_in_penalty') ?? false;
      await _loadQuests();
    }();

    final trackedReset = reset.whenComplete(() {
      _dailyResetFuture = null;
    });

    _dailyResetFuture = trackedReset;
    return trackedReset;
  }
        
        
    // ---> THE ESCAPE METHOD <---
  Future<void> escapePenalty() async {
    final prefs = await SharedPreferences.getInstance();

    // Wipe all persistent penalty keys from Android XML storage
    await prefs.remove('is_in_penalty');
    await prefs.remove('penalty_stats');
    await prefs.remove('penalty_stat'); // Cleans up legacy single-stat key if present
    await prefs.remove('penalty_end_time_ms');
    _isInPenalty = false;
    notifyListeners();
  }

  // 1. Load all quests from Isar
  Future<void> _loadQuests() async {
    quests = await isar.questRecords.where().findAll();
    notifyListeners();
  }

  // 2. Add custom quests with custom stats and XP
  // Add this inside your QuestState class!
  Future<void> addQuest(String title, StatType statType, int xpReward) async {
    final newQuest = QuestRecord()
      ..title = title
      ..statType = statType
      ..xpValue = xpReward
      ..isCompleted = false
      ..dateCreated = DateTime.now();

    await isar.writeTxn(() async {
      await isar.questRecords.put(newQuest);
    });
    
    // Refresh the list after adding
    await _loadQuests(); // Assuming you have a loadQuests() method, or just update your local list
    notifyListeners();
  }

    // Add a recurring recipe and its first quest for today.
  Future<void> addRecurringQuest(
    String title,
    StatType statType,
    int xpReward,
  ) async {
    final template = QuestTemplate();
    template.title = title;
    template.statType = statType;
    template.xpValue = xpReward;
    template.isActive = true;

    await isar.writeTxn(() async {
      final templateId = await isar.questTemplates.put(template);

      final todaysQuest = QuestRecord();
      todaysQuest.title = template.title;
      todaysQuest.statType = template.statType;
      todaysQuest.xpValue = template.xpValue;
      todaysQuest.templateId = templateId;
      todaysQuest.isCompleted = false;
      todaysQuest.dateCreated = DateTime.now();

      await isar.questRecords.put(todaysQuest);
    });

    await _loadQuests();
  }

  bool areDailyRecurringQuestsComplete() {
    bool hasRecurringQuest = false;

    for (final quest in quests) {
      if (quest.templateId != null) {
        hasRecurringQuest = true;

        if (!quest.isCompleted) {
          return false;
        }
      }
    }

    return hasRecurringQuest;
  }

  int calculateDailyClearBonusXp() {
    int totalRecurringXp = 0;

    for (final quest in quests) {
      if (quest.templateId != null) {
        totalRecurringXp += quest.xpValue;
      }
    }

    return totalRecurringXp ~/ 2;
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