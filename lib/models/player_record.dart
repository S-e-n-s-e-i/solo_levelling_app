import 'package:isar/isar.dart';

part 'player_record.g.dart';

@collection
class PlayerRecord {
  // We will force this to always be ID 1, since there is only one player.
  Id id = 1;

  String name = "Sung Jin-Woo";
  String? personalGoal;
  String rank = "E-Rank";

  int level = 1;
  int currentXp = 0;
  int targetXp = 100;
  int unspentStatPoints = 0;

  String? lastDailyRewardDate;
  int strength = 10;
  int intelligence = 10;
  int agility = 10;
  int vitality = 10;
  int perception = 10;

  // Internal Mastery Trackers
  int strXp = 0;
  int intXp = 0;
  int agiXp = 0;
  int vitXp = 0;
  int senXp = 0;
}
