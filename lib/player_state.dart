import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// 1. ChangeNotifier allows this class to yell "Hey, my data changed!" to the rest of the app.
class PlayerState extends ChangeNotifier {
  // Player Stats
  int level = 1;
  int availablePoints = 0; // Let's start at 0 so you have to earn them!
  
  int str = 10;
  int vit = 10;
  int agi = 10;
  int intStat = 10;
  int sen = 10;

  // 2. The function to allocate points (Moved here from StatusScreen)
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
      
      // 3. This is the magic trigger! It tells any screen looking at this data to redraw.
      notifyListeners();
    }
  }

  // 4. The function to grant rewards when a quest is finished
  void grantLevelUpRewards() {
    level++;
    availablePoints += 3; // Grants 3 stat points
    
    notifyListeners(); // Updates the UI instantly!
  }
}