import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:solo_levelling_app/main.dart';
import 'package:solo_levelling_app/quest_state.dart';
import 'package:solo_levelling_app/models/quest_record.dart';
import 'package:solo_levelling_app/ui/quest_editor.dart';
import 'package:solo_levelling_app/ui/system_theme.dart';
import 'game_state_test.dart' show initializeTestIsar;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late Isar db;
  late QuestState game;
  late DateTime clock;
  final previewKey = GlobalKey();
  int count = 0;
  setUpAll(() async {
    await initializeTestIsar();
    final loader = FontLoader('Roboto');
    for (final weight in ['regular', 'light', 'bold', 'black']) {
      loader.addFont(
        Future.value(
          ByteData.sublistView(
            File('assets/fonts/roboto-$weight.ttf').readAsBytesSync(),
          ),
        ),
      );
    }
    await loader.load();
    final icons = FontLoader('MaterialIcons')
      ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await icons.load();
  });
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    dir = await Directory.systemTemp.createTemp('solo_widget_');
    db = await Isar.open(
      gameSchemas,
      directory: dir.path,
      name: 'widget_${count++}',
      inspector: false,
    );
    clock = DateTime(2026, 11, 15, 12);
    game = QuestState(isar: db, now: () => clock, observeLifecycle: false);
    await game.ready;
    await game.awaken('Arnav', {});
    await game.updateSettings(animations: false, haptics: false);
  });
  tearDown(() async {
    game.dispose();
    await db.close(deleteFromDisk: true);
    await dir.delete(recursive: true);
  });

  Future<void> reveal(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
  }

  Future<void> saveAction(WidgetTester tester, Finder finder) async {
    await tester.runAsync(() async {
      await tester.tap(finder);
      for (var i = 0; i < 100 && game.busy; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
  }

  Future<void> freshOnboarding(WidgetTester tester) async {
    await tester.runAsync(() async {
      await game.resetApp();
      await game.updateSettings(animations: false, haptics: false);
    });
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: game,
        child: RepaintBoundary(key: previewKey, child: const SoloLevelingApp()),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> captureSetup(WidgetTester tester, String name) async {
    if (Platform.environment['SAVE_UI_SCREENSHOTS'] != '1') return;
    final boundary =
        previewKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: 2);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      await Directory('validation').create(recursive: true);
      await File(
        'validation/$name.png',
      ).writeAsBytes(bytes!.buffer.asUint8List());
      image.dispose();
    });
  }

  testWidgets('onboarding works on a small screen with large text', (
    tester,
  ) async {
    await freshOnboarding(tester);
    tester.view.physicalSize = const Size(320, 640);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: game,
        child: const MediaQuery(
          data: MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(1.5),
          ),
          child: SoloLevelingApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await reveal(tester, find.byKey(const Key('onboarding-name')));
    await tester.enterText(
      find.byKey(const Key('onboarding-name')),
      'Small screen hunter',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await reveal(tester, find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Start empty'));
    await tester.pumpAndSettle();
    await reveal(tester, find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await reveal(tester, find.text('Begin my journey'));
    await saveAction(tester, find.text('Begin my journey'));
    for (var page = 0; page < 7; page++) {
      await reveal(tester, find.text('Next'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
    await reveal(tester, find.text('Enter my quest board'));
    await saveAction(tester, find.text('Enter my quest board'));
    expect(game.system.onboardingComplete, true);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'onboarding validates name and supports an empty board without a tour',
    (tester) async {
      await freshOnboarding(tester);
      await reveal(tester, find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Enter your hunter name.'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('onboarding-name')),
        'New hunter',
      );
      await tester.enterText(
        find.byKey(const Key('onboarding-goal')),
        'Build a study habit',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await reveal(tester, find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start empty'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Show me around'));
      await tester.tap(find.text('Show me around'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Begin my journey'));
      await saveAction(tester, find.text('Begin my journey'));
      expect(game.player.name, 'New hunter');
      expect(game.player.personalGoal, 'Build a study habit');
      expect(game.quests, isEmpty);
      expect(game.system.tutorialPending, false);
      expect(find.text('Your routine starts here.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'customize a starter quest, complete the tour, and replay it from settings',
    (tester) async {
      await freshOnboarding(tester);
      await captureSetup(tester, 'onboarding_profile');
      await tester.enterText(find.byKey(const Key('onboarding-name')), 'Nova');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await reveal(tester, find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(
        find.text('Select at least one quest, or choose an empty board.'),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.text('Move your body for 15 minutes'),
        -250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Move your body for 15 minutes'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('starter-0')),
        'Take a short walk',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await reveal(tester, find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Begin my journey'));
      await saveAction(tester, find.text('Begin my journey'));
      expect(game.recurring.single.title, 'Take a short walk');
      expect(find.text('System tour'), findsOneWidget);
      await captureSetup(tester, 'tutorial');
      for (var page = 0; page < 7; page++) {
        await reveal(tester, find.text('Next'));
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      await reveal(tester, find.text('Enter my quest board'));
      await saveAction(tester, find.text('Enter my quest board'));
      expect(game.system.tutorialPending, false);
      expect(find.text('System tour'), findsNothing);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Replay app tour'));
      await tester.tap(find.text('Replay app tour'));
      await tester.pumpAndSettle();
      expect(find.text('System tour'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.text('System settings'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'pending tutorial can be skipped without losing quests or profile',
    (tester) async {
      await tester.runAsync(() async {
        await game.resetApp();
        await game.awaken(
          'Nova',
          {StatType.intelligence},
          createQuests: true,
          showTutorial: true,
        );
        await game.updateSettings(animations: false);
      });
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: game,
          child: const SoloLevelingApp(),
        ),
      );
      await tester.pumpAndSettle();
      await saveAction(tester, find.text('Skip tour'));
      expect(game.system.tutorialPending, false);
      expect(game.player.name, 'Nova');
      expect(game.quests.length, 1);
      expect(find.text('System tour'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'reset requires typed confirmation, cancel preserves data, confirm returns to setup',
    (tester) async {
      await tester.runAsync(
        () => game.addQuest('Keep until reset', StatType.intelligence, 20),
      );
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: game,
          child: const SoloLevelingApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Reset app'));
      await tester.tap(find.text('Reset app'));
      await tester.pumpAndSettle();
      final delete = find.widgetWithText(FilledButton, 'Delete everything');
      expect(tester.widget<FilledButton>(delete).onPressed, isNull);
      await tester.enterText(
        find.byKey(const Key('reset-confirmation')),
        'reset',
      );
      await tester.pump();
      expect(tester.widget<FilledButton>(delete).onPressed, isNull);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(game.player.name, 'Arnav');
      expect(game.quests.single.title, 'Keep until reset');
      await tester.tap(find.text('Reset app'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('reset-confirmation')),
        'RESET',
      );
      await tester.pump();
      await saveAction(tester, delete);
      expect(game.system.onboardingComplete, false);
      expect(game.quests, isEmpty);
      expect(find.text('Every story has a name.'), findsOneWidget);
      expect(find.text('System settings'), findsNothing);
      expect(find.text('Delete everything?'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('empty dashboard and navigation render without errors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: game, child: const SoloLevelingApp()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your routine starts here.'), findsOneWidget);
    await tester.tap(find.text('Hunter'));
    await tester.pumpAndSettle();
    expect(find.text('You are the character.'), findsOneWidget);
    await tester.tap(find.text('Gates'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the gate.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('quest form rejects whitespace', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: game,
        child: MaterialApp(
          theme: systemTheme(false),
          home: const Scaffold(body: QuestEditor()),
        ),
      ),
    );
    await tester.enterText(find.byType(TextFormField).first, '   ');
    await tester.tap(find.text('Issue quest'));
    await tester.pump();
    expect(find.text('Give your quest a name.'), findsOneWidget);
    expect(game.quests, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('new-quest sheet saves a recurring quest through the UI', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: game, child: const SoloLevelingApp()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('New quest'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Read ten pages');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.ensureVisible(find.text('Issue quest'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Issue quest'));
      for (var i = 0; i < 100 && game.busy; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    expect(game.recurring.single.title, 'Read ten pages');
    expect(find.byType(QuestEditor), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'animation control saves both values and navigation remains usable',
    (tester) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: game,
          child: const SoloLevelingApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      final toggle = find.widgetWithText(SwitchListTile, 'Animations');
      await tester.ensureVisible(toggle);
      for (final expected in [true, false]) {
        await tester.runAsync(() async {
          await tester.tap(toggle);
          for (var i = 0; i < 100 && game.busy; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 10));
          }
        });
        await tester.pumpAndSettle();
        expect(game.system.animationsEnabled, expected);
      }
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Become a little stronger.'), findsOneWidget);
      expect(
        tester
            .widget<TweenAnimationBuilder<double>>(
              find.byType(TweenAnimationBuilder<double>).first,
            )
            .duration,
        Duration.zero,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'recovery button remains locked until deadline then returns to quests',
    (tester) async {
      await tester.runAsync(() async {
        await game.addQuest('Daily', StatType.strength, 15, recurring: true);
        clock = clock.add(const Duration(days: 1));
        await game.refresh();
      });
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: game,
          child: const SoloLevelingApp(),
        ),
      );
      await tester.pump();
      expect(find.text('Recovery in progress'), findsOneWidget);
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton).first).onPressed,
        isNull,
      );
      clock = clock.add(const Duration(minutes: 5));
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(() async {
        await tester.tap(find.text('Recovery complete · Return'));
        for (var i = 0; i < 100 && game.busy; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
        }
      });
      await tester.pumpAndSettle();
      expect(game.isInPenalty, false);
      expect(find.text('Become a little stronger.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('small screen with large text has no overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: game,
        child: MediaQuery(
          data: const MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(1.5),
          ),
          child: const SoloLevelingApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Hunter'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'populated screens render and can be captured for visual review',
    (tester) async {
      await tester.runAsync(() async {
        await game.addQuest(
          'Read 10 pages',
          StatType.intelligence,
          15,
          recurring: true,
        );
        await game.addQuest(
          '20-minute movement',
          StatType.strength,
          30,
          recurring: true,
        );
        await game.addQuest(
          'One focused study session',
          StatType.perception,
          30,
          recurring: true,
        );
        await game.addQuest(
          'Finish the project proposal',
          StatType.intelligence,
          50,
        );
        await game.completeQuest(game.recurring.first.id);
        await game.startBoss('The placement arc', 600);
      });
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final boundaryKey = GlobalKey();
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: game,
          child: RepaintBoundary(
            key: boundaryKey,
            child: const SoloLevelingApp(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      Future<void> capture(String name) async {
        if (Platform.environment['SAVE_UI_SCREENSHOTS'] != '1') return;
        final boundary =
            boundaryKey.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        await tester.runAsync(() async {
          final image = await boundary.toImage(pixelRatio: 2);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await Directory('validation').create(recursive: true);
          await File(
            'validation/$name.png',
          ).writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }

      await capture('quests');
      for (final tab in ['Hunter', 'Gates', 'Journal']) {
        await tester.tap(find.text(tab));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await capture(tab.toLowerCase());
      }
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('System settings'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await capture('settings');
    },
  );
}
