import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../quest_state.dart';
import '../ui/system_theme.dart';
import 'routines_screen.dart';
import 'tutorial_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    return Scaffold(
      appBar: AppBar(title: const Text('System settings')),
      body: ScreenBody(
        children: [
          const PageHeading(
            'Make it yours',
            'Your system. Your pace.',
            'Preferences are saved on this device.',
          ),
          const SectionHeading('Hunter identity'),
          SystemPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  game.player.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                if (game.player.personalGoal?.isNotEmpty ?? false) ...[
                  Text(
                    game.player.personalGoal!,
                    style: const TextStyle(color: muted, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                ],
                OutlinedButton.icon(
                  onPressed: game.canAct
                      ? () => showDialog<void>(
                          context: context,
                          animationStyle: motionEnabled(context)
                              ? null
                              : AnimationStyle.noAnimation,
                          builder: (_) => const _NameDialog(),
                        )
                      : null,
                  icon: const Icon(Icons.edit_outlined, size: 17),
                  label: const Text('Edit hunter profile'),
                ),
              ],
            ),
          ),
          const SectionHeading('Feel & motion'),
          SystemPanel(
            padding: 6,
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  title: const Text('Animations'),
                  subtitle: const Text(
                    'Progress, transitions, and completion effects.',
                  ),
                  value: game.system.animationsEnabled,
                  onChanged: game.canAct
                      ? (v) => perform(
                          context,
                          () => game.updateSettings(animations: v),
                        )
                      : null,
                ),
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile.adaptive(
                  title: const Text('Haptic feedback'),
                  subtitle: const Text(
                    'A light tap when a quest is completed.',
                  ),
                  value: game.system.hapticsEnabled,
                  onChanged: game.canAct
                      ? (v) => perform(
                          context,
                          () => game.updateSettings(haptics: v),
                        )
                      : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your phone’s reduced-motion preference also turns animations off.',
            style: TextStyle(color: muted, fontSize: 12, height: 1.5),
          ),
          const SectionHeading('Daily routines'),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const RoutinesScreen()),
            ),
            icon: const Icon(Icons.repeat),
            label: const Text('Edit or pause recurring quests'),
          ),
          const SectionHeading('The rules of your System'),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const TutorialScreen()),
            ),
            icon: const Icon(Icons.explore_outlined),
            label: const Text('Replay app tour'),
          ),
          const SizedBox(height: 16),
          const SystemPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Rule(
                  '01',
                  'Earn through action',
                  'Every quest grants character XP and XP to its chosen stat. Each 100 stat XP raises that stat by 1.',
                ),
                _Rule(
                  '02',
                  'Clear the day',
                  'Complete all recurring quests to earn a character-XP bonus worth 50% of their total XP, rounded down. At least one recurring quest is required. The bonus is awarded once per day; later additions do not grant another.',
                ),
                _Rule(
                  '03',
                  'Keep your own pace',
                  'Unfinished to-dos carry over unchanged and never trigger recovery. Completed quests are final. Removing a completed to-do does not remove earned XP.',
                ),
                _Rule(
                  '04',
                  'Return and recover',
                  'Missed daily quests start 5 minutes of recovery per affected stat. The timer continues while the app is closed. Rest and reflect; no physical punishment is required.',
                ),
                _Rule(
                  '05',
                  'Rise through the ranks',
                  'E: level 1 · D: 5 · C: 15 · B: 30 · A: 50 · S: 80. Your class title awakens at level 10, based on your strongest stat.',
                ),
                _Rule(
                  '06',
                  'Stay in control',
                  'Routine edits and pauses apply next day. Adding a new recurring quest creates today’s copy immediately. No background notifications or account are required.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeading('Start over'),
          SystemPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reset this app',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Permanently delete your profile, all quests and routines, XP, stats, bosses, journal, recovery, and preferences. You will return to first-time setup. This cannot be undone.',
                  style: TextStyle(color: muted, height: 1.5),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: game.busy || game.isLoading
                      ? null
                      : () => showDialog<void>(
                          context: context,
                          barrierDismissible: false,
                          animationStyle: motionEnabled(context)
                              ? null
                              : AnimationStyle.noAnimation,
                          builder: (_) => const _ResetDialog(),
                        ),
                  icon: const Icon(
                    Icons.delete_forever_outlined,
                    color: accent,
                  ),
                  label: const Text(
                    'Reset app',
                    style: TextStyle(color: accent),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'SOLO LEVELLING  /  1.0\nBuilt for your real-world growth.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: muted,
                fontSize: 11,
                height: 1.8,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule(this.number, this.title, this.body);
  final String number, title, body;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(number, style: const TextStyle(color: accent, fontSize: 12)),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(
                body,
                style: const TextStyle(color: muted, fontSize: 12, height: 1.6),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _NameDialog extends StatefulWidget {
  const _NameDialog();
  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _name = TextEditingController(
    text: context.read<QuestState>().player.name,
  );
  late final _goal = TextEditingController(
    text: context.read<QuestState>().player.personalGoal ?? '',
  );
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    _name.dispose();
    _goal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Hunter profile'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            maxLength: 30,
            enabled: !_saving,
            decoration: InputDecoration(labelText: 'Name', errorText: _error),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _goal,
            maxLength: 160,
            minLines: 2,
            maxLines: 4,
            enabled: !_saving,
            decoration: const InputDecoration(
              labelText: 'Personal goal · optional',
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _saving
            ? null
            : () async {
                setState(() {
                  _saving = true;
                  _error = null;
                });
                try {
                  await context.read<QuestState>().updateSettings(
                    name: _name.text,
                    personalGoal: _goal.text,
                  );
                  if (context.mounted) Navigator.pop(context);
                } catch (e) {
                  if (mounted) {
                    setState(() {
                      _saving = false;
                      _error = readableError(e);
                    });
                  }
                }
              },
        child: Text(_saving ? 'Saving…' : 'Save'),
      ),
    ],
  );
}

class _ResetDialog extends StatefulWidget {
  const _ResetDialog();
  @override
  State<_ResetDialog> createState() => _ResetDialogState();
}

class _ResetDialogState extends State<_ResetDialog> {
  final _confirmation = TextEditingController();
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _reset() async {
    if (_saving || _confirmation.text.trim() != 'RESET') return;
    final navigator = Navigator.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await context.read<QuestState>().resetApp();
      if (mounted) {
        // Unlock this dialog before removing it, then reveal the new app gate.
        setState(() => _saving = false);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) navigator.popUntil((route) => route.isFirst);
        });
      }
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
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: const Text('Delete everything?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your hunter profile and all progress on this device will be permanently deleted. There is no undo. You can choose a new name and new quests after reset.',
            ),
            const SizedBox(height: 20),
            TextField(
              key: const Key('reset-confirmation'),
              controller: _confirmation,
              enabled: !_saving,
              autocorrect: false,
              enableSuggestions: false,
              decoration: const InputDecoration(
                labelText: 'Type RESET to confirm',
              ),
              onChanged: (_) => setState(() {}),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(_error!, style: const TextStyle(color: accent)),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving || _confirmation.text.trim() != 'RESET'
              ? null
              : _reset,
          child: Text(_saving ? 'Resetting…' : 'Delete everything'),
        ),
      ],
    ),
  );
}
