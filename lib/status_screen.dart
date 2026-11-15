import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/quest_record.dart';
import 'quest_state.dart';
import 'player_state.dart';
import 'ui/system_theme.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final p = game.player;
    final stats = [...StatType.values]
      ..sort(
        (a, b) => PlayerProgression.value(
          p,
          b,
        ).compareTo(PlayerProgression.value(p, a)),
      );
    const classes = {
      StatType.strength: 'Vanguard',
      StatType.intelligence: 'Arcanist',
      StatType.agility: 'Assassin',
      StatType.vitality: 'Guardian',
      StatType.perception: 'Seer',
    };
    final highest = PlayerProgression.value(p, stats.first);
    final ties = stats
        .where((s) => PlayerProgression.value(p, s) == highest)
        .length;
    final title = p.level < 10
        ? 'Unawakened'
        : ties > 1
        ? 'Versatile'
        : classes[stats.first]!;
    return ScreenBody(
      children: [
        const PageHeading(
          'Player dossier',
          'You are the character.',
          'Every action leaves a mark. Build a hunter that reflects you.',
        ),
        SystemPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Tag(
                          'RANK ${PlayerProgression.rankFor(p.level)}',
                          color: accent,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          p.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.8,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(title, style: const TextStyle(color: muted)),
                      ],
                    ),
                  ),
                  const GateCrest(size: 110),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Eyebrow('Level'),
                  const SizedBox(width: 12),
                  Text(
                    p.level.toString().padLeft(2, '0'),
                    style: const TextStyle(
                      fontSize: 52,
                      height: 1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              ProgressTrack(p.currentXp / p.targetXp, height: 7),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  Text(
                    '${p.currentXp} / ${p.targetXp} XP',
                    style: const TextStyle(color: paper, fontSize: 12),
                  ),
                  Text(
                    '${p.targetXp - p.currentXp} to your next level',
                    style: const TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionHeading(
          'Attributes',
          trailing: Tag('${p.unspentStatPoints} POINTS', color: mint),
        ),
        const Text(
          'Every 100 mastery XP raises its stat by 1. Each character level gives you 1 point to place anywhere.',
          style: TextStyle(color: muted, height: 1.5, fontSize: 12),
        ),
        const SizedBox(height: 16),
        for (final stat in StatType.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SystemPanel(
              padding: 16,
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(statIcon(stat), color: statColor(stat), size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          statName(stat),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Text(
                        '${PlayerProgression.value(p, stat)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton.filledTonal(
                        tooltip: 'Spend one point on ${statName(stat)}',
                        onPressed: game.canAct && p.unspentStatPoints > 0
                            ? () => perform(
                                context,
                                () => game.allocatePoint(stat),
                              )
                            : null,
                        icon: const Icon(Icons.add, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ProgressTrack(
                    PlayerProgression.mastery(p, stat) / 100,
                    color: statColor(stat),
                    height: 3,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '${PlayerProgression.mastery(p, stat)} / 100 mastery XP',
                      style: const TextStyle(fontSize: 11, color: muted),
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SectionHeading('Class awakening'),
        SystemPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                p.level < 10
                    ? 'Find your path at level 10.'
                    : 'Your current path: $title',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your highest attribute determines your class title. Tied attributes earn Versatile. Classes are titles for now; they do not change XP rewards.',
                style: TextStyle(color: muted, height: 1.5),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: StatType.values
                    .map(
                      (s) => Tag(
                        '${statCode(s)} · ${classes[s]}',
                        color: statColor(s),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
