import 'package:isar/isar.dart';
import 'quest_record.dart';
part 'quest_log.g.dart';

/// Immutable snapshots survive deletion of daily quest instances.
@collection
class QuestLog {
  Id id = Isar.autoIncrement;
  late String title;
  late DateTime occurredAt;
  String kind = 'quest';
  bool completed = true;
  bool recurring = false;
  int characterXp = 0;
  int statXp = 0;
  @enumerated
  StatType statType = StatType.perception;
}
