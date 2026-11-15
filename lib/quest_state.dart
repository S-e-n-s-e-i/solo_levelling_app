import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/player_record.dart';
import 'models/quest_record.dart';
import 'models/quest_template.dart';
import 'models/system_record.dart';
import 'models/quest_log.dart';
import 'models/boss_record.dart';
import 'models/starter_quest.dart';
import 'player_state.dart';

const gameSchemas = [
  PlayerRecordSchema,
  QuestRecordSchema,
  QuestTemplateSchema,
  SystemRecordSchema,
  QuestLogSchema,
  BossRecordSchema,
];

String dayKey(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

DateTime? parseDay(String? value) {
  if (value == null) return null;
  final parts = value.split('-').map(int.tryParse).toList();
  if (parts.length != 3 || parts.any((p) => p == null)) return null;
  return DateTime(parts[0]!, parts[1]!, parts[2]!);
}

class CompletionResult {
  const CompletionResult({
    this.xp = 0,
    this.dailyBonus = 0,
    this.bossBonus = 0,
    this.levels = 0,
    this.completed = false,
  });
  final int xp;
  final int dailyBonus;
  final int bossBonus;
  final int levels;
  final bool completed;
}

/// One writer coordinates the game. Quest completion and every earned reward
/// share one transaction; the UI receives a snapshot only after saving.
class QuestState extends ChangeNotifier {
  QuestState({
    required this.isar,
    DateTime Function()? now,
    bool observeLifecycle = true,
  }) : _now = now ?? DateTime.now {
    if (observeLifecycle) {
      _listener = AppLifecycleListener(onResume: refresh);
      _timer = Timer.periodic(const Duration(seconds: 30), (_) => refresh());
    }
    ready = initialize();
  }

  final Isar isar;
  final DateTime Function() _now;
  late final Future<void> ready;
  AppLifecycleListener? _listener;
  Timer? _timer;
  bool _disposed = false;
  bool busy = false;
  bool isLoading = true;
  String? error;
  PlayerRecord player = PlayerRecord();
  SystemRecord system = SystemRecord();
  List<QuestRecord> quests = [];
  List<QuestTemplate> templates = [];
  List<QuestLog> history = [];
  List<BossRecord> bosses = [];

  DateTime get now => _now();
  bool get isInPenalty => system.penaltyEndsAt != null;
  bool get clockMovedBack =>
      (parseDay(
        system.activeDay,
      )?.isAfter(DateTime(now.year, now.month, now.day))) ??
      false;
  bool get canAct => !busy && !isLoading && error == null && !clockMovedBack;
  List<QuestRecord> get recurring =>
      quests.where((q) => q.templateId != null).toList();
  List<QuestRecord> get todos =>
      quests.where((q) => q.templateId == null).toList();
  bool get dailyCleared =>
      recurring.isNotEmpty && recurring.every((q) => q.isCompleted);
  bool get bonusClaimed =>
      dayKey(parseDay(player.lastDailyRewardDate) ?? DateTime(1970)) ==
      system.activeDay;
  int get dailyBonus =>
      recurring.fold<int>(0, (sum, q) => sum + q.xpValue) ~/ 2;
  BossRecord? get activeBoss {
    for (final boss in bosses) {
      if (boss.defeatedAt == null && !boss.retired) return boss;
    }
    return null;
  }

  void _emit() {
    if (!_disposed) notifyListeners();
  }

  Future<void> initialize() async {
    if (busy) return;
    busy = true;
    isLoading = true;
    error = null;
    _emit();
    try {
      final prefs = await SharedPreferences.getInstance();
      await isar.writeTxn(() async {
        var checkpoint = await isar.systemRecords.get(1);
        var savedPlayer = await isar.playerRecords.get(1);
        final existing =
            savedPlayer != null ||
            await isar.questRecords.count() > 0 ||
            await isar.questTemplates.count() > 0;
        if (savedPlayer == null) {
          savedPlayer = PlayerRecord();
          await isar.playerRecords.put(savedPlayer);
        }
        PlayerProgression.validate(savedPlayer);
        if (checkpoint == null) {
          checkpoint = SystemRecord()
            ..activeDay = parseDay(prefs.getString('last_login_date')) == null
                ? null
                : dayKey(parseDay(prefs.getString('last_login_date'))!)
            ..onboardingComplete = existing;
          if (prefs.getBool('is_in_penalty') ?? false) {
            checkpoint.penaltyStats =
                prefs.getStringList('penalty_stats') ??
                [prefs.getString('penalty_stat') ?? 'perception'];
            final ms = prefs.getInt('penalty_end_time_ms');
            checkpoint.penaltyEndsAt = ms == null
                ? now.add(Duration(minutes: checkpoint.penaltyStats.length * 5))
                : DateTime.fromMillisecondsSinceEpoch(ms);
          }
          // Import completed legacy records without inventing earned XP.
          final oldQuests = await isar.questRecords.where().findAll();
          for (final q in oldQuests.where((q) => q.isCompleted)) {
            await isar.questLogs.put(
              QuestLog()
                ..title = q.title
                ..occurredAt = q.dateCreated
                ..kind = 'imported'
                ..recurring = q.templateId != null
                ..statType = q.statType,
            );
          }
          await isar.systemRecords.put(checkpoint);
        }
        await _rollover(now);
      });
      await _loadSnapshot();
    } catch (e) {
      error = _message(e);
    } finally {
      busy = false;
      isLoading = false;
      _emit();
    }
  }

  Future<void> _loadSnapshot() async {
    await isar.txn(() async {
      player = (await isar.playerRecords.get(1))!;
      system = (await isar.systemRecords.get(1))!;
      quests = await isar.questRecords.where().findAll();
      templates = await isar.questTemplates.where().findAll();
      history = await isar.questLogs
          .where()
          .sortByOccurredAtDesc()
          .limit(500)
          .findAll();
      bosses = await isar.bossRecords.where().findAll();
    });
  }

  Future<void> refresh() async {
    if (_disposed || busy || isLoading) return;
    busy = true;
    _emit();
    try {
      await isar.writeTxn(() => _rollover(now));
      await _loadSnapshot();
      error = null;
    } catch (e) {
      error = _message(e);
    } finally {
      busy = false;
      _emit();
    }
  }

  /// The entire rollover is one transaction, including the checkpoint and
  /// recovery deadline. It can commit even when a stale UI action is rejected.
  Future<void> _rollover(DateTime time) async {
    final checkpoint = (await isar.systemRecords.get(1))!;
    final today = DateTime(time.year, time.month, time.day);
    final previous = parseDay(checkpoint.activeDay);
    if (previous != null && !today.isAfter(previous)) return;
    final old = await isar.questRecords.where().findAll();
    if (previous != null) {
      final failed = old
          .where((q) => q.templateId != null && !q.isCompleted)
          .toList();
      if (failed.isNotEmpty) {
        final stats = failed.map((q) => q.statType.name).toSet();
        checkpoint.penaltyStats = {
          ...checkpoint.penaltyStats,
          ...stats,
        }.toList();
        final end = time.add(Duration(minutes: stats.length * 5));
        if (checkpoint.penaltyEndsAt == null ||
            end.isAfter(checkpoint.penaltyEndsAt!)) {
          checkpoint.penaltyEndsAt = end;
        }
        for (final q in failed) {
          await isar.questLogs.put(
            QuestLog()
              ..title = q.title
              ..occurredAt = previous.add(
                const Duration(hours: 23, minutes: 59),
              )
              ..completed = false
              ..recurring = true
              ..statType = q.statType,
          );
        }
      }
      for (final q in old) {
        if (q.templateId != null || q.isCompleted) {
          await isar.questRecords.delete(q.id);
        }
      }
    }
    final activeTemplates = await isar.questTemplates
        .filter()
        .isActiveEqualTo(true)
        .findAll();
    final existingTemplateIds = previous == null
        ? old.map((q) => q.templateId).toSet()
        : <int?>{};
    for (final template in activeTemplates) {
      if (!existingTemplateIds.contains(template.id)) {
        await isar.questRecords.put(_copyTemplate(template, time));
      }
    }
    checkpoint.activeDay = dayKey(time);
    await isar.systemRecords.put(checkpoint);
  }

  QuestRecord _copyTemplate(QuestTemplate template, DateTime time) =>
      QuestRecord()
        ..title = template.title
        ..statType = template.statType
        ..xpValue = template.xpValue
        ..templateId = template.id
        ..dateCreated = time;

  Future<T> _write<T>(
    Future<T> Function(DateTime time) action, {
    bool duringPenalty = false,
  }) async {
    if (!canAct) {
      throw StateError('Please wait for the System to finish updating.');
    }
    busy = true;
    _emit();
    try {
      final time = now;
      await isar.writeTxn(() => _rollover(time));
      return await isar.writeTxn(() async {
        final checkpoint = (await isar.systemRecords.get(1))!;
        if (parseDay(
          checkpoint.activeDay,
        )!.isAfter(DateTime(time.year, time.month, time.day))) {
          throw StateError(
            'Restore your device date before changing progress.',
          );
        }
        if (!duringPenalty && checkpoint.penaltyEndsAt != null) {
          throw StateError(
            'Complete your recovery before starting another quest.',
          );
        }
        return action(time);
      });
    } finally {
      try {
        await _loadSnapshot();
      } catch (e) {
        error = _message(e);
      }
      busy = false;
      _emit();
    }
  }

  static String _message(Object e) => e is StateError
      ? e.message.toString()
      : 'The System could not load your progress. Please retry.';

  static void validateQuest(String title, int xp) {
    if (title.trim().isEmpty || title.trim().length > 100) {
      throw ArgumentError('Use a quest title between 1 and 100 characters.');
    }
    if (xp < 1 || xp > 10000) {
      throw ArgumentError('Choose XP between 1 and 10,000.');
    }
  }

  Future<void> addQuest(
    String title,
    StatType stat,
    int xp, {
    bool recurring = false,
  }) => _write((time) async {
    validateQuest(title, xp);
    int? templateId;
    if (recurring) {
      final template = QuestTemplate()
        ..title = title.trim()
        ..statType = stat
        ..xpValue = xp;
      templateId = await isar.questTemplates.put(template);
    }
    await isar.questRecords.put(
      QuestRecord()
        ..title = title.trim()
        ..statType = stat
        ..xpValue = xp
        ..templateId = templateId
        ..dateCreated = time,
    );
  });

  Future<CompletionResult> completeQuest(int id) => _write((time) async {
    final quest = await isar.questRecords.get(id);
    if (quest == null) {
      throw StateError(
        'This quest belongs to an earlier day. Your list has refreshed.',
      );
    }
    if (quest.isCompleted) return const CompletionResult();
    final p = (await isar.playerRecords.get(1))!;
    final initialLevel = p.level;
    quest.isCompleted = true;
    PlayerProgression.addCharacterXp(p, quest.xpValue);
    PlayerProgression.addMastery(p, quest.statType, quest.xpValue);
    await isar.questRecords.put(quest);
    await isar.questLogs.put(
      QuestLog()
        ..title = quest.title
        ..occurredAt = time
        ..recurring = quest.templateId != null
        ..characterXp = quest.xpValue
        ..statXp = quest.xpValue
        ..statType = quest.statType,
    );

    int bonus = 0;
    final daily = (await isar.questRecords.where().findAll())
        .where((q) => q.templateId != null)
        .toList();
    final claimDate = parseDay(p.lastDailyRewardDate);
    final today = DateTime(time.year, time.month, time.day);
    if (daily.isNotEmpty &&
        daily.every((q) => q.isCompleted) &&
        (claimDate == null || claimDate.isBefore(today))) {
      bonus = daily.fold<int>(0, (sum, q) => sum + q.xpValue) ~/ 2;
      PlayerProgression.addCharacterXp(p, bonus);
      p.lastDailyRewardDate = dayKey(time);
      await isar.questLogs.put(
        QuestLog()
          ..title = 'Daily quests cleared'
          ..kind = 'daily'
          ..occurredAt = time
          ..characterXp = bonus,
      );
    }

    int bossBonus = 0;
    for (final boss in await isar.bossRecords.where().findAll()) {
      if (boss.defeatedAt != null || boss.retired) continue;
      boss.damage = math.min(boss.targetXp, boss.damage + quest.xpValue);
      if (boss.damage == boss.targetXp) {
        boss.defeatedAt = time;
        bossBonus = boss.rewardXp;
        PlayerProgression.addCharacterXp(p, bossBonus);
        await isar.questLogs.put(
          QuestLog()
            ..title = boss.title
            ..kind = 'boss'
            ..occurredAt = time
            ..characterXp = bossBonus,
        );
      }
      await isar.bossRecords.put(boss);
      break;
    }
    await isar.playerRecords.put(p);
    return CompletionResult(
      xp: quest.xpValue,
      dailyBonus: bonus,
      bossBonus: bossBonus,
      levels: p.level - initialLevel,
      completed: true,
    );
  });

  Future<void> deleteTodo(int id) => _write((time) async {
    final quest = await isar.questRecords.get(id);
    if (quest == null) return;
    if (quest.templateId != null) {
      throw StateError(
        'Manage the recurring recipe instead. Today’s quest stays in place.',
      );
    }
    if (!quest.isCompleted) {
      await isar.questLogs.put(
        QuestLog()
          ..title = quest.title
          ..occurredAt = time
          ..kind = 'removed'
          ..completed = false
          ..statType = quest.statType,
      );
    }
    await isar.questRecords.delete(id);
  });

  Future<void> updateTemplate(
    int id,
    String title,
    StatType stat,
    int xp,
    bool active,
  ) => _write((time) async {
    validateQuest(title, xp);
    final template = await isar.questTemplates.get(id);
    if (template == null) {
      throw StateError('This recurring quest no longer exists.');
    }
    template
      ..title = title.trim()
      ..statType = stat
      ..xpValue = xp
      ..isActive = active;
    await isar.questTemplates.put(template);
  }, duringPenalty: true);

  Future<void> allocatePoint(StatType stat) => _write((time) async {
    final p = (await isar.playerRecords.get(1))!;
    PlayerProgression.validate(p);
    if (p.unspentStatPoints < 1) {
      throw StateError('No stat points are available.');
    }
    p.unspentStatPoints--;
    PlayerProgression.increaseStat(p, stat, 1);
    await isar.playerRecords.put(p);
  });

  Future<void> escapePenalty() => _write((time) async {
    final checkpoint = (await isar.systemRecords.get(1))!;
    final end = checkpoint.penaltyEndsAt;
    if (end == null) return;
    if (time.isBefore(end)) {
      throw StateError('Your recovery timer is still running.');
    }
    checkpoint
      ..penaltyEndsAt = null
      ..penaltyStats = [];
    await isar.systemRecords.put(checkpoint);
    await isar.questLogs.put(
      QuestLog()
        ..title = 'Recovery completed'
        ..kind = 'recovery'
        ..occurredAt = time,
    );
  }, duringPenalty: true);

  Future<void> updateSettings({
    bool? animations,
    bool? haptics,
    String? name,
    String? personalGoal,
  }) => _write((time) async {
    final checkpoint = (await isar.systemRecords.get(1))!;
    if (animations != null) checkpoint.animationsEnabled = animations;
    if (haptics != null) checkpoint.hapticsEnabled = haptics;
    await isar.systemRecords.put(checkpoint);
    if (name != null || personalGoal != null) {
      if (name != null && (name.trim().isEmpty || name.trim().length > 30)) {
        throw ArgumentError('Use a hunter name between 1 and 30 characters.');
      }
      _validateGoal(personalGoal);
      final p = (await isar.playerRecords.get(1))!;
      if (name != null) p.name = name.trim();
      if (personalGoal != null) p.personalGoal = personalGoal.trim();
      await isar.playerRecords.put(p);
    }
  }, duringPenalty: true);

  Future<void> awaken(
    String name,
    Set<StatType> focuses, {
    bool createQuests = false,
    String personalGoal = '',
    List<StarterQuest>? selectedQuests,
    bool showTutorial = false,
  }) => _write((time) async {
    final checkpoint = (await isar.systemRecords.get(1))!;
    if (checkpoint.onboardingComplete) return;
    if (name.trim().isEmpty || name.trim().length > 30) {
      throw ArgumentError('Enter a hunter name between 1 and 30 characters.');
    }
    _validateGoal(personalGoal);
    final p = (await isar.playerRecords.get(1))!
      ..name = name.trim()
      ..personalGoal = personalGoal.trim();
    await isar.playerRecords.put(p);
    if (createQuests) {
      final choices =
          selectedQuests ??
          starterQuests.where((q) => focuses.contains(q.stat)).toList();
      for (final choice in choices) {
        validateQuest(choice.title, choice.xp);
        final template = QuestTemplate()
          ..title = choice.title.trim()
          ..statType = choice.stat
          ..xpValue = choice.xp;
        await isar.questTemplates.put(template);
        await isar.questRecords.put(_copyTemplate(template, time));
      }
    }
    checkpoint.onboardingComplete = true;
    checkpoint.tutorialPending = showTutorial;
    await isar.systemRecords.put(checkpoint);
  });

  static void _validateGoal(String? goal) {
    if (goal != null && goal.trim().length > 160) {
      throw ArgumentError('Keep your personal goal within 160 characters.');
    }
  }

  Future<void> finishTutorial() => _write((time) async {
    final checkpoint = (await isar.systemRecords.get(1))!;
    checkpoint.tutorialPending = false;
    await isar.systemRecords.put(checkpoint);
  }, duringPenalty: true);

  /// Called only after explicit confirmation in Settings. Keep a new checkpoint
  /// so old preferences cannot be imported as a returning hunter after reset.
  Future<void> resetApp() async {
    if (busy || isLoading || _disposed) {
      throw StateError('Please wait for the System to finish updating.');
    }
    busy = true;
    _emit();
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!await prefs.clear()) {
        throw StateError('Could not clear saved preferences. Please retry.');
      }
      await isar.writeTxn(() async {
        await isar.clear();
        await isar.playerRecords.put(PlayerRecord());
        await isar.systemRecords.put(SystemRecord()..activeDay = dayKey(now));
      });
      await _loadSnapshot();
      error = null;
    } finally {
      busy = false;
      _emit();
    }
  }

  Future<void> startBoss(String title, int target) => _write((time) async {
    if (title.trim().isEmpty ||
        title.trim().length > 60 ||
        target < 100 ||
        target > 10000) {
      throw ArgumentError(
        'Name your challenge and choose a target from 100 to 10,000 XP.',
      );
    }
    final existing = await isar.bossRecords.where().findAll();
    if (existing.any((b) => b.defeatedAt == null && !b.retired)) {
      throw StateError('Finish or retire your active boss first.');
    }
    await isar.bossRecords.put(
      BossRecord()
        ..title = title.trim()
        ..targetXp = target
        ..rewardXp = target ~/ 4
        ..startedAt = time,
    );
  });

  Future<void> retireBoss(int id) => _write((time) async {
    final boss = await isar.bossRecords.get(id);
    if (boss != null && boss.defeatedAt == null) {
      boss.retired = true;
      await isar.bossRecords.put(boss);
    }
  });

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _listener?.dispose();
    super.dispose();
  }
}
