import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../quest_state.dart';
import '../ui/system_theme.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});
  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  String _filter = 'All';
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final entries = game.history
        .where(
          (e) =>
              _filter == 'All' ||
              (_filter == 'Rewards'
                  ? ['daily', 'boss'].contains(e.kind)
                  : !e.completed),
        )
        .toList();
    final week = List.generate(
      7,
      (i) => DateTime(game.now.year, game.now.month, game.now.day - 6 + i),
    );
    final counts = week
        .map(
          (day) => game.history
              .where(
                (e) =>
                    e.completed &&
                    e.kind == 'quest' &&
                    dayKey(e.occurredAt) == dayKey(day),
              )
              .length,
        )
        .toList();
    final maxCount = counts.fold<int>(1, (a, b) => a > b ? a : b);
    return ScreenBody(
      children: [
        const PageHeading(
          'The record of your rise',
          'Proof of progress.',
          'A saved record of the work, the wins, and the days you came back.',
        ),
        SystemPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Eyebrow('Quest completions / last 7 days'),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (int i = 0; i < week.length; i++)
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            '${counts[i]}',
                            style: TextStyle(
                              color: counts[i] > 0 ? paper : muted,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 72,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: AnimatedContainer(
                                duration: motionDuration(context, 450),
                                width: 18,
                                height: 5 + 67 * counts[i] / maxCount,
                                decoration: BoxDecoration(
                                  color: i == 6
                                      ? accent
                                      : accent.withValues(alpha: .3),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            [
                              'M',
                              'T',
                              'W',
                              'T',
                              'F',
                              'S',
                              'S',
                            ][week[i].weekday - 1],
                            style: const TextStyle(color: muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SectionHeading('Activity log'),
        Wrap(
          spacing: 8,
          children: ['All', 'Rewards', 'Unfinished']
              .map(
                (f) => ChoiceChip(
                  label: Text(f),
                  selected: _filter == f,
                  onSelected: (_) => setState(() => _filter = f),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        if (entries.isEmpty)
          const EmptyPanel(
            'The next entry is yours.',
            'Complete a quest to start your journal.',
            icon: Icons.history_edu_outlined,
          ),
        for (final e in entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SystemPanel(
              padding: 16,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    e.kind == 'boss'
                        ? Icons.hexagon_outlined
                        : e.kind == 'daily'
                        ? Icons.auto_awesome
                        : e.completed
                        ? Icons.check_circle_outline
                        : Icons.remove_circle_outline,
                    color: e.completed ? mint : muted,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${dayKey(e.occurredAt)} · ${e.kind == 'imported'
                              ? 'Imported completion'
                              : e.kind == 'removed'
                              ? 'Removed to-do'
                              : !e.completed
                              ? 'Missed daily quest'
                              : e.kind == 'daily'
                              ? 'Daily bonus'
                              : e.kind == 'boss'
                              ? 'Boss defeated'
                              : e.kind == 'recovery'
                              ? 'Recovery'
                              : e.recurring
                              ? 'Daily quest'
                              : 'To-do'}',
                          style: const TextStyle(
                            color: muted,
                            fontSize: 11,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (e.characterXp > 0)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        '+${e.characterXp}',
                        style: const TextStyle(
                          color: mint,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 12),
        const Text(
          'Showing up to 500 recent entries. Older records remain saved. Activity before this update cannot be reconstructed.',
          style: TextStyle(color: muted, fontSize: 11, height: 1.5),
        ),
      ],
    );
  }
}
