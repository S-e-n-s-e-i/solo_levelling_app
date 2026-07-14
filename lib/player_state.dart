import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'models/player_record.dart'; // Import our Isar model

class PlayerState extends ChangeNotifier {
  final Isar isar; // 1. Store the active database connection

  // Default player stats in case no database record exists yet
  int level = 1;
  int availablePoints = 0;
  
  int str = 10;
  int vit = 10;
  int agi = 10;
  int intStat = 10;
  int sen = 10;

  // 2. The constructor now expects the open Isar instance
  PlayerState({required this.isar}) {
    _loadDataFromDatabase(); // Load saved stats as soon as this class is created!
  }

  // 3. ASYNC INITIALIZATION: Fetch existing data or create a default row
  Future<void> _loadDataFromDatabase() async {
    // Look for a record with ID = 1 (the single player record we will reuse)
    final savedRecord = await isar.playerRecords.get(1);

    if (savedRecord != null) {
      // If a record exists, overwrite our default stats with the saved ones!
      level = savedRecord.level;
      availablePoints = savedRecord.availablePoints;
      str = savedRecord.str;
      vit = savedRecord.vit;
      agi = savedRecord.agi;
      intStat = savedRecord.intStat;
      sen = savedRecord.sen;
      
      notifyListeners(); // Refresh the screens to show the loaded data
    } else {
      // If the database is completely empty (first run), save our default level 1 stats
      await _saveDataToDatabase();
    }
  }

  // 4. THE SAVE METHOD: Write stats to disk inside a transaction
  Future<void> _saveDataToDatabase() async {
    // Every write operation in Isar MUST happen inside a transaction
    await isar.writeTxn(() async {
      final record = PlayerRecord()
        ..id = 1 // We force the ID to always be 1 to overwrite our single player slot
        ..level = level
        ..availablePoints = availablePoints
        ..str = str
        ..vit = vit
        ..agi = agi
        ..intStat = intStat
        ..sen = sen;

      // Put inserts a new record or updates it if the ID already exists
      await isar.playerRecords.put(record);
    });
  }

  // 5. Updated allocatePoint to trigger an automatic database save
  void allocatePoint(String statName) {
    if (availablePoints > 0) {
      availablePoints--;
      
      switch (statName) {
        case 'STR': str++; break;
        case 'VIT': vit++; break;
        case 'AGI': agi++; break;
        case 'INT': intStat++; break;
        case 'SEN': sen++; break;
      }
      
      notifyListeners(); // 1. Snappily update the UI first (Optimistic UI Update)
      _saveDataToDatabase(); // 2. Save to database in the background
    }
  }

  // 6. Updated Level Up rewards to save automatically
  void grantLevelUpRewards() {
    level++;
    availablePoints += 3;
    
    notifyListeners(); // Update the UI
    _saveDataToDatabase(); // Save the level-up permanently
  }
}