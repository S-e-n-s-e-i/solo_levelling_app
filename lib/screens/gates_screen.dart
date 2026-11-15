import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../quest_state.dart';
import '../ui/system_theme.dart';

class GatesScreen extends StatelessWidget {
  const GatesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final boss = game.activeBoss;
    final victories = game.bosses
        .where((b) => b.defeatedAt != null)
        .toList()
        .reversed;
    return ScreenBody(
      children: [
        const PageHeading(
          'Beyond the daily',
          'Enter the gate.',
          'Turn a bigger ambition into a boss you can actually defeat.',
        ),
        SystemPanel(
          child: Column(
            children: [
              const Eyebrow('Milestone encounter', color: accent),
              const GateCrest(size: 200),
              Text(
                boss?.title ?? 'A challenge awaits.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -.6,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                boss == null
                    ? 'Choose a goal. Earn quest XP. Watch the distance shrink.'
                    : 'Every quest you complete deals damage equal to its XP.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: muted, height: 1.5),
              ),
              const SizedBox(height: 24),
              if (boss != null) ...[
                ProgressTrack(1 - boss.damage / boss.targetXp, height: 8),
                const SizedBox(height: 12),
                Text(
                  '${boss.targetXp - boss.damage} / ${boss.targetXp} HP remaining',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 18),
                Tag('VICTORY REWARD  +${boss.rewardXp} XP', color: mint),
                const SizedBox(height: 14),
                TextButton(
                  onPressed: !game.canAct
                      ? null
                      : () async {
                          if (await confirmAction(
                            context,
                            'Retire this challenge?',
                            'Your quest XP stays yours. An unfinished boss grants no victory reward.',
                            'Retire',
                          )) {
                            if (context.mounted) {
                              await perform(
                                context,
                                () => game.retireBoss(boss.id),
                              );
                            }
                          }
                        },
                  child: const Text(
                    'Retire challenge',
                    style: TextStyle(color: muted),
                  ),
                ),
              ] else
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: game.canAct
                        ? () => showModalBottomSheet<void>(
                            context: context,
                            isScrollControlled: true,
                            useSafeArea: true,
                            sheetAnimationStyle: motionEnabled(context)
                                ? null
                                : AnimationStyle.noAnimation,
                            builder: (_) => const _BossEditor(),
                          )
                        : null,
                    icon: const Icon(Icons.hexagon_outlined),
                    label: const Text('Create a boss challenge'),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Only quest XP earned after entering a gate deals damage. Daily and boss bonuses do not. Victory grants 25% of the boss’s starting HP as character XP.',
          style: TextStyle(color: muted, fontSize: 12, height: 1.6),
        ),
        SectionHeading(
          'Conquered gates',
          trailing: Tag('${victories.length} VICTORIES'),
        ),
        if (victories.isEmpty)
          const EmptyPanel(
            'Your first victory is ahead.',
            'Defeated bosses will be remembered here.',
            icon: Icons.workspace_premium_outlined,
          ),
        for (final b in victories)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SystemPanel(
              padding: 16,
              child: Row(
                children: [
                  const Icon(Icons.verified_outlined, color: mint),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          dayKey(b.defeatedAt!),
                          style: const TextStyle(color: muted, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Tag('+${b.rewardXp} XP', color: mint),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _BossEditor extends StatefulWidget {
  const _BossEditor();
  @override
  State<_BossEditor> createState() => _BossEditorState();
}

class _BossEditorState extends State<_BossEditor> {
  final _name = TextEditingController();
  final _form = GlobalKey<FormState>();
  int _target = 300;
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeading(
              'Open a gate',
              'Name your challenge.',
              'A milestone powered by your everyday work.',
            ),
            TextFormField(
              controller: _name,
              maxLength: 60,
              enabled: !_saving,
              decoration: const InputDecoration(
                labelText: 'Boss name',
                hintText: 'e.g. The exam season',
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Give your challenge a name.'
                  : null,
            ),
            const SizedBox(height: 16),
            const Eyebrow('Choose its strength'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [150, 300, 600, 1200]
                  .map(
                    (hp) => ChoiceChip(
                      label: Text('$hp HP'),
                      selected: _target == hp,
                      onSelected: _saving
                          ? null
                          : (_) => setState(() => _target = hp),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            Text(
              'Victory reward: ${_target ~/ 4} character XP',
              style: const TextStyle(color: mint),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(_error!, style: const TextStyle(color: accent)),
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        if (!_form.currentState!.validate()) return;
                        setState(() => _saving = true);
                        try {
                          await context.read<QuestState>().startBoss(
                            _name.text,
                            _target,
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
                child: Text(_saving ? 'Opening…' : 'Enter gate'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
