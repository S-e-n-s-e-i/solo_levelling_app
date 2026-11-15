import 'models/player_record.dart';
import 'models/quest_record.dart';

/// Pure progression rules. QuestState owns persistence so completion and all
/// earned rewards are committed together, never as competing player saves.
class PlayerProgression {
  static void validate(PlayerRecord player) {
    if (player.level < 1 ||
        player.targetXp < 1 ||
        player.currentXp < 0 ||
        player.unspentStatPoints < 0 ||
        StatType.values.any(
          (s) => value(player, s) < 0 || mastery(player, s) < 0,
        )) {
      throw StateError(
        'Your saved player needs repair. Progress has not been reset.',
      );
    }
  }

  static int addCharacterXp(PlayerRecord player, int xp) {
    validate(player);
    if (xp < 0) throw ArgumentError('XP cannot be negative.');
    final previousLevel = player.level;
    player.currentXp += xp;
    while (player.currentXp >= player.targetXp) {
      player.currentXp -= player.targetXp;
      player.level++;
      player.unspentStatPoints++;
      player.targetXp = (player.targetXp * 1.5).toInt();
    }
    player.rank = rankFor(player.level);
    return player.level - previousLevel;
  }

  static String rankFor(int level) {
    if (level >= 80) return 'S';
    if (level >= 50) return 'A';
    if (level >= 30) return 'B';
    if (level >= 15) return 'C';
    if (level >= 5) return 'D';
    return 'E';
  }

  static void addMastery(PlayerRecord player, StatType stat, int xp) {
    if (xp < 0) throw ArgumentError('XP cannot be negative.');
    final total = mastery(player, stat) + xp;
    increaseStat(player, stat, total ~/ 100);
    final remainder = total % 100;
    switch (stat) {
      case StatType.strength:
        player.strXp = remainder;
      case StatType.intelligence:
        player.intXp = remainder;
      case StatType.agility:
        player.agiXp = remainder;
      case StatType.vitality:
        player.vitXp = remainder;
      case StatType.perception:
        player.senXp = remainder;
    }
  }

  static int value(PlayerRecord p, StatType stat) => switch (stat) {
    StatType.strength => p.strength,
    StatType.intelligence => p.intelligence,
    StatType.agility => p.agility,
    StatType.vitality => p.vitality,
    StatType.perception => p.perception,
  };

  static int mastery(PlayerRecord p, StatType stat) => switch (stat) {
    StatType.strength => p.strXp,
    StatType.intelligence => p.intXp,
    StatType.agility => p.agiXp,
    StatType.vitality => p.vitXp,
    StatType.perception => p.senXp,
  };

  static void increaseStat(PlayerRecord p, StatType stat, int amount) {
    switch (stat) {
      case StatType.strength:
        p.strength += amount;
      case StatType.intelligence:
        p.intelligence += amount;
      case StatType.agility:
        p.agility += amount;
      case StatType.vitality:
        p.vitality += amount;
      case StatType.perception:
        p.perception += amount;
    }
  }
}
