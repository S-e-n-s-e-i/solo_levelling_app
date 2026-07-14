import 'package:isar/isar.dart';

// 1. This tells Isar to generate database code for this specific file.
part 'player_record.g.dart'; // Don't worry if this shows a red error right now!

// 2. The @collection annotation tells Isar that this is a database table.
@collection
class PlayerRecord {
  // 3. Every Isar collection MUST have an ID. autoIncrement handles this automatically.
  Id id = Isar.autoIncrement;

  // The fields we want to save
  int level = 1;
  int availablePoints = 0;
  
  int str = 10;
  int vit = 10;
  int agi = 10;
  int intStat = 10;
  int sen = 10;
}