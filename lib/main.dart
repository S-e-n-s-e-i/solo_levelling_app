import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'quest_state.dart';
import 'main_navigation.dart';
import 'penalty_screen.dart';
import 'screens/awakening_screen.dart';
import 'screens/tutorial_screen.dart';
import 'ui/system_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final dir = await getApplicationDocumentsDirectory();
    final isar = await Isar.open(gameSchemas, directory: dir.path);
    runApp(
      ChangeNotifierProvider(
        create: (_) => QuestState(isar: isar),
        child: const SoloLevelingApp(),
      ),
    );
  } catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'Solo Levelling',
        context: ErrorDescription('opening saved progress'),
      ),
    );
    runApp(
      MaterialApp(
        theme: systemTheme(false),
        home: const Scaffold(
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'The System could not open your saved progress. Close and reopen the app to retry. Your data has not been reset.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SoloLevelingApp extends StatelessWidget {
  const SoloLevelingApp({super.key});
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final animate = game.system.animationsEnabled;
    return MaterialApp(
      title: 'Solo Levelling',
      debugShowCheckedModeBanner: false,
      theme: systemTheme(animate),
      themeAnimationDuration: animate
          ? const Duration(milliseconds: 200)
          : Duration.zero,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            disableAnimations: media.disableAnimations || !animate,
          ),
          child: child!,
        );
      },
      home: const _AppGate(),
    );
  }
}

class _AppGate extends StatelessWidget {
  const _AppGate();
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    if (game.isLoading || game.error != null) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const GateCrest(),
                    const SizedBox(height: 24),
                    Text(
                      game.error == null
                          ? 'CONNECTING TO THE SYSTEM'
                          : 'SYSTEM INTERRUPTED',
                      style: const TextStyle(
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      game.error ?? 'Loading your saved progress…',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: muted),
                    ),
                    if (game.error != null) ...[
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: game.busy ? null : game.initialize,
                        child: const Text('Retry'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
    if (game.isInPenalty) return const PenaltyScreen();
    if (!game.system.onboardingComplete) return const AwakeningScreen();
    if (game.system.tutorialPending) {
      return const TutorialScreen(onboarding: true);
    }
    return const MainNavigationScreen();
  }
}
