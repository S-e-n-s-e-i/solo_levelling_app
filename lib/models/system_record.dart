import 'package:isar/isar.dart';
part 'system_record.g.dart';

/// One durable checkpoint for daily rollover, recovery and preferences.
@collection
class SystemRecord {
  Id id = 1;
  String? activeDay;
  DateTime? penaltyEndsAt;
  List<String> penaltyStats = [];
  bool animationsEnabled = true;
  bool hapticsEnabled = true;
  bool onboardingComplete = false;
  bool tutorialPending = false;
  int schemaVersion = 1;
}
