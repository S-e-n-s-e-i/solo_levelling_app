import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'models/quest_record.dart';
import 'quest_state.dart';
import 'ui/system_theme.dart';
import 'ui/quest_editor.dart';
import 'screens/routines_screen.dart';

class QuestsScreen extends StatefulWidget {
  const QuestsScreen({super.key});
  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> {
  bool _showTodos = false;
  Future<void> _complete(QuestRecord quest) async {
    final game = context.read<QuestState>();
    if (!game.canAct || quest.isCompleted) return;
    try {
      final result = await game.completeQuest(quest.id);
      if (!mounted || !result.completed) return;
      if (game.system.hapticsEnabled) HapticFeedback.lightImpact();
      if (result.dailyBonus > 0 || result.bossBonus > 0 || result.levels > 0) {
        await showDialog<void>(
          context: context,
          animationStyle: motionEnabled(context)
              ? null
              : AnimationStyle.noAnimation,
          builder: (dialogContext) => AlertDialog(
            title: Text(
              result.levels > 0
                  ? 'Level ${game.player.level} reached.'
                  : result.bossBonus > 0
                  ? 'Gate conquered.'
                  : 'Daily quests cleared.',
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const GateCrest(size: 120),
                Text(
                  '+${result.xp} quest XP',
                  style: const TextStyle(fontSize: 18),
                ),
                if (result.dailyBonus > 0)
                  Text('+${result.dailyBonus} daily bonus XP'),
                if (result.bossBonus > 0)
                  Text('+${result.bossBonus} boss reward XP'),
                if (result.levels > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      '${result.levels} stat point(s) ready to allocate.',
                      style: const TextStyle(color: mint),
                    ),
                  ),
                const SizedBox(height: 12),
                const Text(
                  'Your progress is saved.',
                  style: TextStyle(color: muted),
                ),
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Continue'),
              ),
            ],
          ),
        );
      } else {
        showSystemMessage(
          context,
          'Quest complete · +${result.xp} XP · +${result.xp} ${statCode(quest.statType)} XP',
        );
      }
    } catch (e) {
      if (mounted) {
        showSystemMessage(context, readableError(e));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final daily = game.recurring;
    final done = daily.where((q) => q.isCompleted).length;
    final list = [...(_showTodos ? game.todos : daily)]
      ..sort(
        (a, b) => a.isCompleted == b.isCompleted
            ? a.id.compareTo(b.id)
            : a.isCompleted
            ? 1
            : -1,
      );
    final date = MaterialLocalizations.of(context).formatMediumDate(game.now);
    return ScreenBody(
      children: [
        PageHeading(
          'Daily operations / $date',
          'Become a little stronger.',
          'Your next level starts with what you do today.',
        ),
        SystemPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Eyebrow(
                          game.bonusClaimed
                              ? 'Reward secured'
                              : 'Daily clearance',
                          color: game.bonusClaimed ? mint : accent,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '$done / ${daily.length}',
                          style: const TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          game.bonusClaimed
                              ? 'Today’s bonus is already yours.'
                              : daily.isEmpty
                              ? 'Build a routine to begin.'
                              : 'Recurring quests completed',
                          style: const TextStyle(color: muted),
                        ),
                      ],
                    ),
                  ),
                  const GateCrest(size: 110),
                ],
              ),
              const SizedBox(height: 20),
              ProgressTrack(
                daily.isEmpty ? 0 : done / daily.length,
                color: game.bonusClaimed ? mint : accent,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  Tag(
                    game.bonusClaimed
                        ? 'BONUS CLAIMED'
                        : '+${game.dailyBonus} BONUS XP',
                    color: game.bonusClaimed ? mint : accent,
                  ),
                  const Tag('50% OF DAILY QUEST XP'),
                ],
              ),
              if (game.bonusClaimed && !game.dailyCleared)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text(
                    'New quests still earn XP. The daily bonus is awarded once.',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: game.canAct
                ? () => showQuestEditor(context, recurring: !_showTodos)
                : null,
            icon: const Icon(Icons.add),
            label: const Text('New quest'),
          ),
        ),
        SectionHeading(
          'Quest board',
          trailing: TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const RoutinesScreen()),
            ),
            child: const Text('Manage routines'),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<bool>(
            segments: [
              ButtonSegment(
                value: false,
                label: Text('Daily (${daily.length})'),
              ),
              ButtonSegment(
                value: true,
                label: Text('To-dos (${game.todos.length})'),
              ),
            ],
            selected: {_showTodos},
            onSelectionChanged: (v) => setState(() => _showTodos = v.first),
          ),
        ),
        const SizedBox(height: 16),
        if (list.isEmpty)
          EmptyPanel(
            _showTodos
                ? 'Make room for a small win.'
                : 'Your routine starts here.',
            _showTodos
                ? 'Add a one-time task. It stays until you finish or remove it.'
                : 'Create a daily quest that reflects something you want to practise.',
            icon: _showTodos ? Icons.checklist_rounded : Icons.all_inclusive,
          ),
        for (final quest in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _QuestCard(quest: quest, onComplete: () => _complete(quest)),
          ),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, size: 16, color: muted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _showTodos
                    ? 'To-dos earn character and stat XP. They never trigger recovery or block the daily bonus.'
                    : 'Missed daily quests trigger a recovery timer. Completed quests are final.',
                style: const TextStyle(fontSize: 12, color: muted, height: 1.5),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuestCard extends StatelessWidget {
  const _QuestCard({required this.quest, required this.onComplete});
  final QuestRecord quest;
  final VoidCallback onComplete;
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final color = statColor(quest.statType);
    final age = game.now.difference(quest.dateCreated).inDays;
    final completed = quest.isCompleted;
    final card = AnimatedContainer(
      duration: motionDuration(context),
      decoration: BoxDecoration(
        color: completed ? const Color(0xFF111A18) : panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: completed ? mint.withValues(alpha: .25) : line,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 16, 6, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 46,
              decoration: BoxDecoration(
                color: color.withValues(alpha: .09),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                statIcon(quest.statType),
                color: completed ? muted : color,
                size: 21,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quest.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      height: 1.4,
                      color: completed ? muted : paper,
                      decoration: completed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Text(
                        statCode(quest.statType),
                        style: TextStyle(
                          color: color,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        '+${quest.xpValue} XP',
                        style: const TextStyle(color: muted, fontSize: 11),
                      ),
                      if (quest.templateId == null && !completed && age >= 3)
                        Text(
                          '$age days waiting',
                          style: const TextStyle(
                            color: Color(0xFFFFCF87),
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: completed ? 'Completed' : 'Complete quest',
              onPressed: !completed && game.canAct ? onComplete : null,
              icon: AnimatedSwitcher(
                duration: motionDuration(context),
                child: Icon(
                  completed ? Icons.check_circle : Icons.radio_button_unchecked,
                  key: ValueKey(completed),
                  color: completed ? mint : muted,
                  size: 26,
                ),
              ),
            ),
            if (quest.templateId == null)
              PopupMenuButton<String>(
                tooltip: 'Task options',
                iconSize: 18,
                enabled: game.canAct,
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'remove',
                    child: Text('Remove to-do'),
                  ),
                ],
                onSelected: (_) async {
                  if (await confirmAction(
                    context,
                    'Remove this to-do?',
                    'This removes the task from your board. Previously earned XP stays yours.',
                    'Remove',
                  )) {
                    if (context.mounted) {
                      await perform(context, () => game.deleteTodo(quest.id));
                    }
                  }
                },
              ),
          ],
        ),
      ),
    );
    if (quest.templateId != null) return card;
    return Dismissible(
      key: ValueKey(quest.id),
      direction: game.canAct
          ? DismissDirection.endToStart
          : DismissDirection.none,
      movementDuration: motionDuration(context),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: .16),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline, color: accent),
      ),
      confirmDismiss: (_) async {
        final confirmed = await confirmAction(
          context,
          'Remove this to-do?',
          'Unfinished to-dos are kept unless you explicitly remove them.',
          'Remove',
        );
        if (confirmed && context.mounted) {
          await perform(context, () => game.deleteTodo(quest.id));
        }
        // State removes the row after persistence; no premature visual deletion.
        return false;
      },
      child: card,
    );
  }
}
