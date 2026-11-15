import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'quest_state.dart';
import 'screens/settings_screen.dart';
import 'ui/system_theme.dart';

class PenaltyScreen extends StatefulWidget {
  const PenaltyScreen({super.key});
  @override
  State<PenaltyScreen> createState() => _PenaltyScreenState();
}

class _PenaltyScreenState extends State<PenaltyScreen> {
  Timer? _ticker;
  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final remaining = math.max(
      0,
      ((game.system.penaltyEndsAt ?? game.now)
                  .difference(game.now)
                  .inMilliseconds /
              1000)
          .ceil(),
    );
    final hours = (remaining ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((remaining % 3600) ~/ 60).toString().padLeft(2, '0');
    final seconds = (remaining % 60).toString().padLeft(2, '0');
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Recovery protocol'),
          actions: [
            IconButton(
              tooltip: 'Settings',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
              ),
              icon: const Icon(Icons.tune),
            ),
          ],
        ),
        body: SafeArea(
          child: ScreenBody(
            children: [
              const SizedBox(height: 20),
              const PageHeading(
                'System notice',
                'Pause. Recover. Return.',
                'A missed quest is a signal to reset your rhythm, not a verdict on your ability.',
              ),
              SystemPanel(
                child: Column(
                  children: [
                    const GateCrest(size: 160),
                    const SizedBox(height: 10),
                    Eyebrow(
                      remaining == 0
                          ? 'Ready to return'
                          : 'Recovery time remaining',
                      color: accent,
                    ),
                    const SizedBox(height: 22),
                    FittedBox(
                      child: Text(
                        '$hours:$minutes:$seconds',
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 4,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: game.system.penaltyStats
                          .map((s) => Tag(s.toUpperCase(), color: accent))
                          .toList(),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Take a break. Reflect on what got in the way. Choose a smaller next step if you need one.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted, height: 1.7),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'The timer continues even when you close the app.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: remaining == 0 && game.canAct
                      ? () => perform(context, game.escapePenalty)
                      : null,
                  icon: Icon(
                    remaining == 0 ? Icons.arrow_forward : Icons.lock_outline,
                  ),
                  label: Text(
                    remaining == 0
                        ? 'Recovery complete · Return'
                        : 'Recovery in progress',
                  ),
                ),
              ),
              if (game.clockMovedBack)
                const Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: Text(
                    'Restore your device date to continue.',
                    style: TextStyle(color: accent),
                  ),
                ),
              const SizedBox(height: 24),
              const Text(
                'Today’s quests are ready. Unfinished to-dos are safe. You can adjust tomorrow’s routines in Settings.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted, fontSize: 12, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
