import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:solo_levelling_app/models/player_record.dart';
import 'package:solo_levelling_app/models/quest_record.dart';
import 'package:solo_levelling_app/models/system_record.dart';
import 'package:solo_levelling_app/models/starter_quest.dart';
import 'package:solo_levelling_app/models/quest_template.dart';
import 'package:solo_levelling_app/models/quest_log.dart';
import 'package:solo_levelling_app/models/boss_record.dart';
import 'package:solo_levelling_app/player_state.dart';
import 'package:solo_levelling_app/quest_state.dart';

Future<void> initializeTestIsar() async {
  final config =
      jsonDecode(File('.dart_tool/package_config.json').readAsStringSync())
          as Map<String, dynamic>;
  final pkg = (config['packages'] as List)
      .cast<Map<String, dynamic>>()
      .firstWhere((p) => p['name'] == 'isar_flutter_libs');
  final root = Directory.fromUri(
    File(
      '.dart_tool/package_config.json',
    ).absolute.uri.resolve(pkg['rootUri'] as String),
  ).uri;
  final library = Platform.isWindows
      ? root.resolve('windows/isar.dll')
      : Platform.isMacOS
      ? root.resolve('macos/libisar.dylib')
      : root.resolve('linux/libisar.so');
  await Isar.initializeIsarCore(
    libraries: {Abi.current(): File.fromUri(library).path},
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late Isar db;
  late QuestState game;
  var clock = DateTime(2026, 11, 15, 12);
  int counter = 0;

  setUpAll(initializeTestIsar);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    dir = await Directory.systemTemp.createTemp('solo_test_');
    db = await Isar.open(
      gameSchemas,
      directory: dir.path,
      name: 'test_${counter++}',
      inspector: false,
    );
    clock = DateTime(2026, 11, 15, 12);
    game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
    await game.ready;
    expect(game.error, isNull);
  });
  tearDown(() async {
    game.dispose();
    await db.close(deleteFromDisk: true);
    await dir.delete(recursive: true);
  });

  test('new installation is empty and has optional onboarding', () {
    expect(game.quests, isEmpty);
    expect(game.templates, isEmpty);
    expect(game.system.onboardingComplete, false);
    expect(game.player.level, 1);
  });

  test('awakening creates only explicitly selected recipes once', () async {
    await game.awaken('Arnav', {
      StatType.intelligence,
      StatType.vitality,
    }, createQuests: true);
    expect(game.player.name, 'Arnav');
    expect(game.quests.length, 2);
    await game.awaken('Other', {StatType.strength}, createQuests: true);
    expect(game.quests.length, 2);
    expect(game.player.name, 'Arnav');
  });

  test('blank titles and invalid XP leave database unchanged', () async {
    await expectLater(
      game.addQuest('  ', StatType.strength, 15),
      throwsArgumentError,
    );
    await expectLater(
      game.addQuest('Read', StatType.intelligence, 0),
      throwsArgumentError,
    );
    expect(game.quests, isEmpty);
    expect(game.templates, isEmpty);
  });

  test('customized onboarding and optional tour survive reopening', () async {
    await game.awaken(
      '  Nova  ',
      {},
      createQuests: true,
      personalGoal: '  Prepare for placements  ',
      showTutorial: true,
      selectedQuests: const [
        StarterQuest('Read five pages', StatType.intelligence),
      ],
    );
    game.dispose();
    final databaseName = db.name;
    await db.close();
    db = await Isar.open(
      gameSchemas,
      directory: dir.path,
      name: databaseName,
      inspector: false,
    );
    game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
    await game.ready;
    expect(game.player.name, 'Nova');
    expect(game.player.personalGoal, 'Prepare for placements');
    expect(game.recurring.single.title, 'Read five pages');
    expect(game.templates.single.title, 'Read five pages');
    expect(game.system.tutorialPending, true);
    await game.finishTutorial();
    await game.updateSettings(personalGoal: '');
    await game.initialize();
    expect(game.system.tutorialPending, false);
    expect(game.player.personalGoal, '');
  });

  test(
    'empty-board onboarding creates nothing even with stale selections',
    () async {
      await game.awaken(
        'Nova',
        {StatType.strength},
        createQuests: false,
        selectedQuests: starterQuests,
        showTutorial: false,
      );
      expect(game.quests, isEmpty);
      expect(game.templates, isEmpty);
      expect(game.system.tutorialPending, false);
      expect(game.system.onboardingComplete, true);
    },
  );

  test(
    'invalid onboarding rolls back the profile and every starter quest',
    () async {
      await expectLater(
        game.awaken(
          'Nova',
          {},
          createQuests: true,
          selectedQuests: const [
            StarterQuest('Valid', StatType.strength),
            StarterQuest('  ', StatType.vitality),
          ],
        ),
        throwsArgumentError,
      );
      expect(game.system.onboardingComplete, false);
      expect(game.player.name, isNot('Nova'));
      expect(game.templates, isEmpty);
      expect(game.quests, isEmpty);
      await expectLater(
        game.awaken('Nova', {}, personalGoal: 'a' * 161),
        throwsArgumentError,
      );
      expect(game.system.onboardingComplete, false);
    },
  );

  test(
    'reset erases every collection and legacy flag, survives reopening, and permits fresh setup',
    () async {
      await game.awaken(
        'Old hunter',
        {StatType.strength, StatType.intelligence},
        createQuests: true,
        personalGoal: 'Old goal',
        showTutorial: true,
      );
      await game.updateSettings(animations: false, haptics: false);
      await game.startBoss('Old boss', 100);
      await game.addQuest('Old completed task', StatType.perception, 200);
      await game.completeQuest(game.todos.single.id);
      await game.addQuest('Old unfinished task', StatType.vitality, 15);
      clock = clock.add(const Duration(days: 1));
      await game.refresh();
      expect(game.isInPenalty, true);
      expect(game.player.level, greaterThan(1));
      expect(game.history, isNotEmpty);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_in_penalty', true);
      await prefs.setString('last_login_date', '2026-11-16');
      await prefs.setStringList('penalty_stats', ['strength']);
      await game.resetApp();
      expect(prefs.getKeys(), isEmpty);
      expect(await db.questRecords.count(), 0);
      expect(await db.questTemplates.count(), 0);
      expect(await db.questLogs.count(), 0);
      expect(await db.bossRecords.count(), 0);
      expect(await db.playerRecords.count(), 1);
      expect(await db.systemRecords.count(), 1);
      game.dispose();
      final databaseName = db.name;
      await db.close();
      db = await Isar.open(
        gameSchemas,
        directory: dir.path,
        name: databaseName,
        inspector: false,
      );
      game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
      await game.ready;
      expect(game.system.onboardingComplete, false);
      expect(game.system.tutorialPending, false);
      expect(game.system.animationsEnabled, true);
      expect(game.system.hapticsEnabled, true);
      expect(game.isInPenalty, false);
      expect(game.system.penaltyStats, isEmpty);
      expect(game.player.name, isNot('Old hunter'));
      expect(game.player.personalGoal, isNull);
      expect(game.player.level, 1);
      expect(game.player.currentXp, 0);
      expect(game.player.unspentStatPoints, 0);
      expect(game.player.strength, 10);
      expect(game.player.senXp, 0);
      expect(game.player.lastDailyRewardDate, isNull);
      expect(game.quests, isEmpty);
      expect(game.history, isEmpty);
      expect(game.bosses, isEmpty);
      await game.awaken('Fresh hunter', {
        StatType.vitality,
      }, createQuests: true);
      expect(game.player.name, 'Fresh hunter');
      expect(game.recurring.single.statType, StatType.vitality);
      expect(game.templates.length, 1);
      await game.resetApp();
      await game.awaken('Empty hunter', {});
      expect(game.quests, isEmpty);
    },
  );

  test(
    'reset is available after a backward date without generating missed quests',
    () async {
      await game.awaken('Nova', {StatType.strength}, createQuests: true);
      clock = clock.subtract(const Duration(days: 2));
      expect(game.clockMovedBack, true);
      await game.resetApp();
      expect(game.clockMovedBack, false);
      expect(game.system.activeDay, dayKey(clock));
      expect(game.history, isEmpty);
      expect(game.isInPenalty, false);
    },
  );

  test('quest completion is final and pays XP only once', () async {
    await game.addQuest('Read', StatType.intelligence, 15);
    final id = game.quests.single.id;
    final first = await game.completeQuest(id);
    final duplicate = await game.completeQuest(id);
    expect(first.completed, true);
    expect(duplicate.completed, false);
    expect(game.player.currentXp, 15);
    expect(game.player.intXp, 15);
    expect(game.history.length, 1);
  });

  test('parallel completion attempts cannot double award', () async {
    await game.addQuest('Read', StatType.intelligence, 15);
    final id = game.quests.single.id;
    final first = game.completeQuest(id);
    await expectLater(game.completeQuest(id), throwsStateError);
    await first;
    expect(game.player.currentXp, 15);
  });

  test(
    'daily bonus ignores unfinished todos and pays once after restart',
    () async {
      await game.addQuest('Long project', StatType.intelligence, 50);
      await game.addQuest('Move', StatType.strength, 15, recurring: true);
      await game.addQuest('Rest', StatType.vitality, 15, recurring: true);
      await game.completeQuest(game.recurring.first.id);
      final result = await game.completeQuest(game.recurring.last.id);
      expect(result.dailyBonus, 15);
      expect(game.player.currentXp, 45);
      expect(game.player.strength, 10);
      expect(game.player.vitality, 10);
      game.dispose();
      game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
      await game.ready;
      expect(game.bonusClaimed, true);
      await game.addQuest(
        'New daily',
        StatType.perception,
        15,
        recurring: true,
      );
      final added = game.recurring.firstWhere((q) => !q.isCompleted);
      final later = await game.completeQuest(added.id);
      expect(later.dailyBonus, 0);
      expect(game.player.currentXp, 60);
      expect(game.todos.single.isCompleted, false);
    },
  );

  test('todos alone never grant daily bonus', () async {
    await game.addQuest('Read', StatType.intelligence, 15);
    final result = await game.completeQuest(game.quests.single.id);
    expect(result.dailyBonus, 0);
    expect(game.player.lastDailyRewardDate, isNull);
  });

  test('large XP grants every character level and mastery increase', () async {
    await game.addQuest('Major milestone', StatType.strength, 300);
    final result = await game.completeQuest(game.quests.single.id);
    expect(result.levels, 2);
    expect(game.player.level, 3);
    expect(game.player.currentXp, 50);
    expect(game.player.targetXp, 225);
    expect(game.player.unspentStatPoints, 2);
    expect(game.player.strength, 13);
    expect(game.player.strXp, 0);
  });

  test(
    'failed reward transaction leaves completion and journal untouched',
    () async {
      await game.addQuest('Read', StatType.intelligence, 15);
      await db.writeTxn(() async {
        final p = (await db.playerRecords.get(1))!..targetXp = 0;
        await db.playerRecords.put(p);
      });
      await expectLater(
        game.completeQuest(game.quests.single.id),
        throwsStateError,
      );
      expect(game.quests.single.isCompleted, false);
      expect(game.history, isEmpty);
      expect(game.player.currentXp, 0);
    },
  );

  test(
    'rollover carries unfinished todo unchanged and removes completed todo',
    () async {
      await game.addQuest('Keep me', StatType.intelligence, 15);
      final original = game.todos.single;
      await game.addQuest('Done', StatType.intelligence, 15);
      await game.completeQuest(game.todos.last.id);
      clock = clock.add(const Duration(days: 1));
      await game.refresh();
      expect(game.todos.length, 1);
      expect(game.todos.single.id, original.id);
      expect(game.todos.single.dateCreated, original.dateCreated);
      expect(game.isInPenalty, false);
      expect(game.history.any((e) => e.title == 'Done'), true);
    },
  );

  test(
    'missed recurring triggers recovery; repeat refresh cannot duplicate reset',
    () async {
      await game.addQuest('Move', StatType.strength, 15, recurring: true);
      final yesterdayId = game.recurring.single.id;
      clock = clock.add(const Duration(days: 1));
      await game.refresh();
      final todayId = game.recurring.single.id;
      expect(todayId, isNot(yesterdayId));
      expect(game.isInPenalty, true);
      expect(game.system.penaltyEndsAt, clock.add(const Duration(minutes: 5)));
      await game.refresh();
      expect(game.recurring.single.id, todayId);
      expect(game.history.where((e) => !e.completed).length, 1);
      await expectLater(game.escapePenalty(), throwsStateError);
      clock = clock.add(const Duration(minutes: 5));
      await game.escapePenalty();
      expect(game.isInPenalty, false);
    },
  );

  test(
    'routine edit and pause do not alter today or bypass missed quest',
    () async {
      await game.addQuest('Original', StatType.strength, 15, recurring: true);
      final template = game.templates.single;
      await game.updateTemplate(
        template.id,
        'Changed',
        StatType.intelligence,
        30,
        false,
      );
      expect(game.recurring.single.title, 'Original');
      await expectLater(
        game.deleteTodo(game.recurring.single.id),
        throwsStateError,
      );
      clock = clock.add(const Duration(days: 1));
      await game.refresh();
      expect(game.recurring, isEmpty);
      expect(game.isInPenalty, true);
    },
  );

  test('daily reward is available again the next day', () async {
    await game.addQuest('Daily', StatType.strength, 20, recurring: true);
    expect((await game.completeQuest(game.recurring.single.id)).dailyBonus, 10);
    clock = clock.add(const Duration(days: 1));
    await game.refresh();
    expect(game.isInPenalty, false);
    expect((await game.completeQuest(game.recurring.single.id)).dailyBonus, 10);
    expect(game.player.currentXp, 60);
  });

  test(
    'stale action after midnight commits rollover but cannot resurrect old quest',
    () async {
      await game.addQuest('Daily', StatType.strength, 20, recurring: true);
      final staleId = game.recurring.single.id;
      clock = clock.add(const Duration(days: 1));
      await expectLater(game.completeQuest(staleId), throwsStateError);
      expect(game.system.activeDay, dayKey(clock));
      expect(game.recurring.single.id, isNot(staleId));
      expect(game.isInPenalty, true);
      expect(game.player.currentXp, 0);
    },
  );

  test(
    'moving the clock backward cannot generate quests or claim rewards',
    () async {
      await game.addQuest('Daily', StatType.strength, 20, recurring: true);
      final id = game.recurring.single.id;
      clock = clock.subtract(const Duration(days: 1));
      await game.refresh();
      expect(game.clockMovedBack, true);
      await expectLater(game.completeQuest(id), throwsStateError);
      expect(game.recurring.single.id, id);
      expect(game.player.currentXp, 0);
    },
  );

  test('boss gets quest damage only and grants victory once', () async {
    await game.startBoss('The exam gate', 100);
    await game.addQuest('Study', StatType.intelligence, 100, recurring: true);
    final result = await game.completeQuest(game.recurring.single.id);
    expect(result.bossBonus, 25);
    expect(result.dailyBonus, 50);
    expect(game.activeBoss, isNull);
    expect(game.bosses.single.damage, 100);
    expect(game.player.level, 2);
    expect(game.player.currentXp, 75);
    await game.completeQuest(game.recurring.single.id);
    expect(game.player.currentXp, 75);
  });

  test('allocated points and preferences persist on restart', () async {
    await game.addQuest('Milestone', StatType.strength, 100);
    await game.completeQuest(game.quests.single.id);
    await game.allocatePoint(StatType.perception);
    await game.updateSettings(
      animations: false,
      haptics: false,
      name: 'Hunter',
    );
    game.dispose();
    game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
    await game.ready;
    expect(game.player.perception, 11);
    expect(game.player.unspentStatPoints, 0);
    expect(game.system.animationsEnabled, false);
    expect(game.system.hapticsEnabled, false);
    expect(game.player.name, 'Hunter');
    await expectLater(
      game.allocatePoint(StatType.perception),
      throwsStateError,
    );
  });

  test(
    'legacy flags migrate without resetting player and are not reimported',
    () async {
      game.dispose();
      await db.writeTxn(() async {
        await db.systemRecords.delete(1);
        final p = (await db.playerRecords.get(1))!
          ..level = 8
          ..strength = 22;
        await db.playerRecords.put(p);
      });
      SharedPreferences.setMockInitialValues({
        'last_login_date': '2026-11-15',
        'is_in_penalty': true,
        'penalty_stats': ['strength'],
        'penalty_end_time_ms': clock
            .add(const Duration(minutes: 2))
            .millisecondsSinceEpoch,
      });
      game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
      await game.ready;
      expect(game.player.level, 8);
      expect(game.player.strength, 22);
      expect(game.system.onboardingComplete, true);
      expect(game.system.penaltyEndsAt, clock.add(const Duration(minutes: 2)));
      clock = clock.add(const Duration(minutes: 2));
      await game.escapePenalty();
      game.dispose();
      game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
      await game.ready;
      expect(game.isInPenalty, false);
    },
  );

  test(
    'corrupt progress reports an error instead of overwriting player',
    () async {
      game.dispose();
      await db.writeTxn(() async {
        final p = (await db.playerRecords.get(1))!
          ..targetXp = 0
          ..name = 'Preserve me';
        await db.playerRecords.put(p);
      });
      game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
      await game.ready;
      expect(game.error, contains('not been reset'));
      expect((await db.playerRecords.get(1))!.name, 'Preserve me');
      expect((await db.playerRecords.get(1))!.targetXp, 0);
    },
  );

  test('rank boundaries and non-padded legacy dates are understood', () {
    expect(PlayerProgression.rankFor(5), 'D');
    expect(PlayerProgression.rankFor(80), 'S');
    expect(dayKey(parseDay('2026-1-2')!), '2026-01-02');
  });
}
