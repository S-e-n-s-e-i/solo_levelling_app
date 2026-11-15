import 'package:isar/isar.dart';
import 'quest_record.dart'; // reusing the same StatType list from here

part 'quest_template.g.dart';

@collection
class QuestTemplate {
  Id id = Isar.autoIncrement;

  late String title;

  @enumerated
  late StatType statType;

  late int xpValue;

  // If false, the daily reset skips this recipe. Lets you pause a
  // recurring quest (e.g. resting an injury) without deleting it.
  bool isActive = true;
}
