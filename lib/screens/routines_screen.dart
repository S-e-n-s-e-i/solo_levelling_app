import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../quest_state.dart';
import '../ui/system_theme.dart';
import '../ui/quest_editor.dart';

class RoutinesScreen extends StatelessWidget {
  const RoutinesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Routines')),
      body: ScreenBody(
        children: [
          const PageHeading(
            'Your daily recipes',
            'Build consistency.',
            'Edit or pause tomorrow’s quests. Today’s copies stay unchanged, including any unfinished obligations.',
          ),
          if (game.templates.isEmpty)
            const EmptyPanel(
              'No routines yet.',
              'Create a recurring quest from your quest board.',
            ),
          for (final template in game.templates)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SystemPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          statIcon(template.statType),
                          color: statColor(template.statType),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            template.title,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit routine',
                          onPressed: game.canAct
                              ? () =>
                                    showQuestEditor(context, template: template)
                              : null,
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        Tag(statName(template.statType).toUpperCase()),
                        Tag('+${template.xpValue} XP'),
                        Tag(
                          template.isActive ? 'ACTIVE TOMORROW' : 'PAUSED',
                          color: template.isActive ? mint : muted,
                        ),
                      ],
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Generate future daily quests'),
                      value: template.isActive,
                      onChanged: !game.canAct
                          ? null
                          : (v) => perform(
                              context,
                              () => game.updateTemplate(
                                template.id,
                                template.title,
                                template.statType,
                                template.xpValue,
                                v,
                              ),
                              success: v
                                  ? 'Routine resumes tomorrow.'
                                  : 'Routine paused from tomorrow.',
                            ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
