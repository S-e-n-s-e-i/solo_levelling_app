import 'quest_record.dart';

/// An onboarding choice, saved only when the hunter finishes setup.
class StarterQuest {
  const StarterQuest(this.title, this.stat, {this.xp = 15});
  final String title;
  final StatType stat;
  final int xp;
}

const starterQuests = [
  StarterQuest('Move your body for 15 minutes', StatType.strength),
  StarterQuest('Learn something for 20 minutes', StatType.intelligence),
  StarterQuest('Finish one task without distractions', StatType.agility),
  StarterQuest('Take a restorative break', StatType.vitality),
  StarterQuest('Reflect on your day for 5 minutes', StatType.perception),
];
