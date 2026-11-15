import 'package:isar/isar.dart';
part 'boss_record.g.dart';

/// A self-chosen milestone. Future quest XP deals damage.
@collection
class BossRecord {
  Id id = Isar.autoIncrement;
  late String title;
  int targetXp = 300;
  int damage = 0;
  int rewardXp = 75;
  late DateTime startedAt;
  DateTime? defeatedAt;
  bool retired = false;
}
