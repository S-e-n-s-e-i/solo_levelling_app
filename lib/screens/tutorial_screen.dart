import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../quest_state.dart';
import '../ui/system_theme.dart';

const _lessons = [
  (
    Icons.checklist_rounded,
    'Your quest board',
    'Small actions. Real growth.',
    'Tap New quest to name a task, choose its stat, and set its XP. Turn Repeats daily on for a recurring quest; leave it off for a one-time to-do.',
    'Unfinished to-dos carry over unchanged and never cause recovery. Swipe a to-do to remove it after confirmation.',
  ),
  (
    Icons.auto_awesome,
    'Completion & rewards',
    'Make every clear count.',
    'Complete a quest once to earn character XP and XP for its linked stat. Completion is final, so mark it only when you are done.',
    'Clearing every daily quest earns a character-XP bonus worth 50% of their total XP, rounded down, once per day. To-dos are not required; an empty daily board earns no bonus.',
  ),
  (
    Icons.insights,
    'Hunter & progression',
    'You are the character.',
    'The Hunter tab shows your level, rank, five stats, and their progress. Every 100 XP in a stat raises it by 1. Character XP fills your level bar; each level gives one point you can assign to a stat.',
    'Ranks rise with your level. At level 10, a class title reflects your strongest stat. Titles do not change your rewards.',
  ),
  (
    Icons.repeat,
    'Daily routines',
    'Keep the recipe. Refresh the day.',
    'Open Daily routines from Quests or Settings to rename, adjust, or pause a recurring quest. Those changes apply the next day; today’s copy stays as it is.',
    'A newly added recurring quest appears immediately. Each new day generates fresh copies of active routines and removes completed to-dos. Unfinished to-dos stay.',
  ),
  (
    Icons.hourglass_bottom,
    'Recovery',
    'Return at your own pace.',
    'Missing a recurring quest starts 5 minutes of recovery per affected stat when the app checks the new day. Missing several quests for the same stat still counts as one affected stat.',
    'The timer continues while the app is closed. When it ends, tap Recovery complete to return. Rest and reflect; no physical punishment is required. Settings remains available.',
  ),
  (
    Icons.shield_outlined,
    'Gates & bosses',
    'Give a bigger goal a name.',
    'In Gates, create one boss milestone and choose its XP target. Every future completed quest damages the active boss by that quest’s XP.',
    'Defeating it grants a character-XP reward worth 25% of its target, rounded down. Daily and boss bonuses do not deal extra damage. Retire a boss if your priorities change.',
  ),
  (
    Icons.history,
    'Your journal',
    'See the work behind the level.',
    'Journal shows recent rewards, missed daily quests, removed to-dos, and recovery events. Use its filters to review your progress.',
    'The chart covers seven days using recent entries. The list shows the latest 500 records; older records remain saved on this device.',
  ),
  (
    Icons.tune,
    'Make it yours',
    'Your system. Your pace.',
    'Settings lets you edit your name and personal goal, turn animations or haptics on or off, manage routines, and replay this tour. Your phone’s reduced-motion setting also disables animations.',
    'Progress is stored locally. Reset app permanently deletes your profile, quests, rewards, bosses, history, and preferences after confirmation, then starts setup again.',
  ),
];

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key, this.onboarding = false});
  final bool onboarding;
  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  int _page = 0;
  bool _saving = false;
  String? _error;

  Future<void> _finish() async {
    if (_saving) return;
    if (!widget.onboarding) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await context.read<QuestState>().finishTutorial();
    } catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = readableError(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final lesson = _lessons[_page];
    final last = _page == _lessons.length - 1;
    return PopScope(
      canPop: !widget.onboarding,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _finish();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !widget.onboarding,
          title: const Text('System tour'),
          actions: [
            TextButton(
              onPressed: _saving ? null : _finish,
              child: Text(widget.onboarding ? 'Skip tour' : 'Close'),
            ),
          ],
        ),
        body: SafeArea(
          child: ScreenBody(
            key: ValueKey(_page),
            children: [
              const SizedBox(height: 24),
              Eyebrow(
                'YOUR FIELD GUIDE  /  ${_page + 1} OF ${_lessons.length}',
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: Icon(lesson.$1, size: 64, color: accent),
              ),
              const SizedBox(height: 24),
              PageHeading(lesson.$2, lesson.$3, lesson.$4),
              SystemPanel(
                child: Text(
                  lesson.$5,
                  style: const TextStyle(color: muted, height: 1.7),
                ),
              ),
              const SizedBox(height: 24),
              Semantics(
                label: 'Tour progress: ${_page + 1} of ${_lessons.length}',
                child: LinearProgressIndicator(
                  value: (_page + 1) / _lessons.length,
                  color: accent,
                  backgroundColor: line,
                ),
              ),
              const SizedBox(height: 24),
              if (_error != null)
                Text(_error!, style: const TextStyle(color: accent)),
              FilledButton(
                onPressed: _saving
                    ? null
                    : last
                    ? _finish
                    : () => setState(() => _page++),
                child: Text(
                  _saving
                      ? 'Saving…'
                      : last
                      ? (widget.onboarding
                            ? 'Enter my quest board'
                            : 'Finish tour')
                      : 'Next',
                ),
              ),
              if (_page > 0)
                TextButton(
                  onPressed: _saving ? null : () => setState(() => _page--),
                  child: const Text('Previous'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
