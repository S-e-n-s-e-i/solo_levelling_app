import 'package:isar/isar.dart';

part 'quest_record.g.dart';

// The 5 core attributes from our System Abstract
enum StatType {
  strength,     // STR (Fitness, workouts)
  intelligence, // INT (Coding, learning)
  agility,      // AGI (Discipline, punctuality)
  vitality,     // VIT (Sleep, hydration, recovery)
  perception,   // SEN (Meditation, deep focus)
}

@collection
class QuestRecord {
  Id id = Isar.autoIncrement;

  late String title;
  
  @Index() // Indexing this allows us to query completed/incomplete tasks fast
  bool isCompleted = false;

  @enumerated // Tells Isar to store this enum as its integer index safely
  late StatType statType;

  late int xpValue; // How much XP this task is worth

  // NEW: which recipe (QuestTemplate) this plate was cooked from.
  // Left blank (null) means this is a one-time to-do with no recipe.
  int? templateId;

  // NEW: the exact moment this quest instance was created. Lets us
  // work out how many days an unfinished to-do has been sitting around.
  late DateTime dateCreated;
}