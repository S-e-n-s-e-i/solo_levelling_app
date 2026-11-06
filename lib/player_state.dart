import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:solo_levelling_app/models/quest_record.dart';
import 'package:solo_levelling_app/models/player_record.dart'; // New Import!

class PlayerState extends ChangeNotifier {
  final Isar isar;
  late PlayerRecord _record;
  bool isLoading = true;

  PlayerState({required this.isar}) {
    _loadPlayer();
  }

  // --- Getters for the UI ---
  String get name => _record.name;
  String get rank => _record.rank;
  int get level => _record.level;
  int get currentXp => _record.currentXp;
  int get targetXp => _record.targetXp;
  int get unspentStatPoints => _record.unspentStatPoints;
  int get strength => _record.strength;
  int get intelligence => _record.intelligence;
  int get agility => _record.agility;
  int get vitality => _record.vitality;
  int get perception => _record.perception;

  Future<void> _loadPlayer() async {
    // Look for player with ID 1
    var player = await isar.playerRecords.get(1);
    
    if (player == null) {
      player = PlayerRecord();
      await isar.writeTxn(() async {
        await isar.playerRecords.put(player!);
      });
    }
    
    _record = player;

    // --- CORRUPTION FIX ---
    // If Isar saved uninitialized data (the massive negative numbers),
    // this will detect it and reset the stats to default!
    if (_record.level <= 0 || _record.strength < 0) {
      _record.name = "SUNG JIN-WOO";
      _record.rank = "E";
      _record.level = 1;
      _record.currentXp = 0;
      _record.targetXp = 100;
      _record.unspentStatPoints = 5;
      _record.strength = 10;
      _record.vitality = 10;
      _record.agility = 10;
      _record.intelligence = 10;
      _record.perception = 10;
      
      // Save the fixed data back to the database
      await isar.writeTxn(() async {
        await isar.playerRecords.put(_record);
      });
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> _savePlayer() async {
    await isar.writeTxn(() async {
      await isar.playerRecords.put(_record);
    });
    notifyListeners();
  }

  /// Adds XP to both Global Level and Specific Stat Mastery
  void addStatXp(StatType type, int xpValue) {
    if (isLoading) return;

    // 1. Global XP
    _record.currentXp += xpValue;
    while (_record.currentXp >= _record.targetXp) {
      _levelUpGlobal();
    }

     // 2. Mastery XP
    switch (type) {
      case StatType.strength:
        _record.strXp += xpValue;
        while (_record.strXp >= 100) { _record.strXp -= 100; _record.strength += 1; }
        break;
      case StatType.intelligence:
        _record.intXp += xpValue;
        while (_record.intXp >= 100) { _record.intXp -= 100; _record.intelligence += 1; }
        break;
      case StatType.agility:
        _record.agiXp += xpValue;
        while (_record.agiXp >= 100) { _record.agiXp -= 100; _record.agility += 1; }
        break;
      case StatType.vitality:
        _record.vitXp += xpValue;
        while (_record.vitXp >= 100) { _record.vitXp -= 100; _record.vitality += 1; }
        break;
      case StatType.perception:
        _record.senXp += xpValue;
        while (_record.senXp >= 100) { _record.senXp -= 100; _record.perception += 1; }
        break;
    }

    _savePlayer(); // Saves to database instantly!
  }

  void _levelUpGlobal() {
    _record.level += 1;
    _record.currentXp -= _record.targetXp;
    _record.targetXp = (_record.targetXp * 1.5).toInt();
    _record.unspentStatPoints += 1;
  }

  Future<bool> grantDailyClearXpBonus(int bonusXp) async {
    if (isLoading || bonusXp <= 0) {
      return false;
    }

    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';

    final updatedPlayer = await isar.writeTxn<PlayerRecord?>(() async {
      final player = await isar.playerRecords.get(1);

      if (player == null) {
        throw StateError('Cannot grant a bonus: player record is missing.');
      }

      if (player.lastDailyRewardDate == today) {
        return null;
      }

      if (player.targetXp <= 0) {
        throw StateError('Cannot grant a bonus: XP target must be positive.');
      }

      player.currentXp += bonusXp;

      while (player.currentXp >= player.targetXp) {
        player.currentXp -= player.targetXp;
        player.level += 1;
        player.targetXp = (player.targetXp * 1.5).toInt();
        player.unspentStatPoints += 1;
      }

      player.lastDailyRewardDate = today;

      await isar.playerRecords.put(player);
      return player;
    });

    if (updatedPlayer == null) {
      return false;
    }

    _record = updatedPlayer;
    notifyListeners();
    return true;
  }

  Future<bool> grantLevelUpRewards() async {
    if (isLoading) {
      return false;
    }

    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';

    final updatedPlayer = await isar.writeTxn<PlayerRecord?>(() async {
      final player = await isar.playerRecords.get(1);

      if (player == null) {
        throw StateError('Cannot grant a reward: player record is missing.');
      }

      if (player.lastDailyRewardDate == today) {
        return null;
      }

      player.level += 1;
      player.targetXp = (player.targetXp * 1.5).toInt();

      player.strength += 1;
      player.intelligence += 1;
      player.agility += 1;
      player.vitality += 1;
      player.perception += 1;

      player.lastDailyRewardDate = today;

      await isar.playerRecords.put(player);
      return player;
    });

    if (updatedPlayer == null) {
      return false;
    }

    _record = updatedPlayer;
    notifyListeners();
    return true;
  }
    /// Spends an unspent stat point to manually increase a stat
  void allocatePoint(String stat) {
    if (isLoading || _record.unspentStatPoints <= 0) return;

    switch (stat) {
      case 'STR':
        _record.strength += 1;
        break;
      case 'VIT':
        _record.vitality += 1;
        break;
      case 'AGI':
        _record.agility += 1;
        break;
      case 'INT':
        _record.intelligence += 1;
        break;
      case 'SEN':
        _record.perception += 1;
        break;
    }
    
    _record.unspentStatPoints -= 1;
    _savePlayer(); // Boom! Automatically saves the new stat to your database
  }
}