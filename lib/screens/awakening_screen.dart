import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/starter_quest.dart';
import '../quest_state.dart';
import '../ui/system_theme.dart';

class AwakeningScreen extends StatefulWidget {
  const AwakeningScreen({super.key});
  @override
  State<AwakeningScreen> createState() => _AwakeningScreenState();
}

class _AwakeningScreenState extends State<AwakeningScreen> {
  final _name = TextEditingController();
  final _goal = TextEditingController();
  final _profileForm = GlobalKey<FormState>();
  final _questForm = GlobalKey<FormState>();
  final _titles = [
    for (final quest in starterQuests) TextEditingController(text: quest.title),
  ];
  final Set<int> _selected = {};
  int _step = 0;
  bool _usePresets = true;
  bool _tour = true;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _goal.dispose();
    for (final title in _titles) {
      title.dispose();
    }
    super.dispose();
  }

  void _next() {
    if (_step == 0 && !_profileForm.currentState!.validate()) return;
    if (_step == 1 && _usePresets) {
      if (_selected.isEmpty) {
        setState(
          () => _error = 'Select at least one quest, or choose an empty board.',
        );
        return;
      }
      if (!_questForm.currentState!.validate()) return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _step++;
      _error = null;
    });
  }

  Future<void> _start() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await context.read<QuestState>().awaken(
        _name.text,
        {},
        personalGoal: _goal.text,
        createQuests: _usePresets,
        selectedQuests: [
          for (final i in _selected)
            StarterQuest(_titles[i].text, starterQuests[i].stat),
        ],
        showTutorial: _tour,
      );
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
    canPop: false,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _step > 0 && !_saving) {
        setState(() {
          _step--;
          _error = null;
        });
      }
    },
    child: Scaffold(
      body: SafeArea(
        child: ScreenBody(
          key: ValueKey(_step),
          children: [
            const SizedBox(height: 16),
            const Center(child: GateCrest(size: 104)),
            const SizedBox(height: 24),
            Eyebrow('AWAKENING  /  ${_step + 1} OF 3'),
            const SizedBox(height: 16),
            if (_step == 0) ...[
              const PageHeading(
                'Your identity',
                'Every story has a name.',
                'Create your hunter profile. Your details stay on this device.',
              ),
              Form(
                key: _profileForm,
                child: Column(
                  children: [
                    TextFormField(
                      key: const Key('onboarding-name'),
                      controller: _name,
                      maxLength: 30,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Hunter name',
                        hintText: 'What should we call you?',
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Enter your hunter name.'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('onboarding-goal'),
                      controller: _goal,
                      maxLength: 160,
                      minLines: 2,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Personal goal · optional',
                        hintText: 'What are you working towards?',
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (_step == 1) ...[
              const PageHeading(
                'Your starting point',
                'Build a day you can keep.',
                'Pick a few starter tasks, or create your own after setup.',
              ),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Choose starter quests'),
                    selected: _usePresets,
                    onSelected: (_) => setState(() {
                      _usePresets = true;
                      _error = null;
                    }),
                  ),
                  ChoiceChip(
                    label: const Text('Start empty'),
                    selected: !_usePresets,
                    onSelected: (_) => setState(() {
                      _usePresets = false;
                      _error = null;
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_usePresets)
                Form(
                  key: _questForm,
                  child: Column(
                    children: [
                      const Text(
                        'Selected quests repeat daily and award 15 XP each. Edit their wording here; change XP or pause them later in Daily routines.',
                        style: TextStyle(color: muted, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      for (var i = 0; i < starterQuests.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SystemPanel(
                            padding: 12,
                            child: Column(
                              children: [
                                CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(statName(starterQuests[i].stat)),
                                  subtitle: Text(starterQuests[i].title),
                                  secondary: Icon(
                                    statIcon(starterQuests[i].stat),
                                    color: statColor(starterQuests[i].stat),
                                  ),
                                  value: _selected.contains(i),
                                  onChanged: (v) => setState(() {
                                    if (v!) {
                                      _selected.add(i);
                                    } else {
                                      _selected.remove(i);
                                    }
                                    _error = null;
                                  }),
                                ),
                                if (_selected.contains(i))
                                  TextFormField(
                                    key: ValueKey('starter-$i'),
                                    controller: _titles[i],
                                    maxLength: 100,
                                    minLines: 1,
                                    maxLines: 3,
                                    decoration: const InputDecoration(
                                      labelText: 'Customize this quest',
                                    ),
                                    validator: (v) =>
                                        v == null || v.trim().isEmpty
                                        ? 'Give this quest a name.'
                                        : null,
                                  ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                )
              else
                const SystemPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.edit_note, size: 36, color: accent),
                      SizedBox(height: 12),
                      Text(
                        'A clean slate.',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'No tasks will be added. Use New quest on your quest board to create daily routines or one-time to-dos whenever you are ready.',
                        style: TextStyle(color: muted, height: 1.5),
                      ),
                    ],
                  ),
                ),
            ],
            if (_step == 2) ...[
              const PageHeading(
                'Ready to begin',
                'Your next chapter awaits.',
                'You can change your profile and routines later in Settings.',
              ),
              SystemPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _name.text.trim(),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (_goal.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        _goal.text.trim(),
                        style: const TextStyle(color: muted, height: 1.5),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Tag(
                      _usePresets
                          ? '${_selected.length} DAILY QUESTS'
                          : 'EMPTY QUEST BOARD',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SystemPanel(
                padding: 6,
                child: SwitchListTile.adaptive(
                  title: const Text('Show me around'),
                  subtitle: const Text(
                    'Optional tour of quests, growth, recovery, bosses, journal, and settings. You can skip it or replay it later.',
                  ),
                  value: _tour,
                  onChanged: _saving ? null : (v) => setState(() => _tour = v),
                ),
              ),
            ],
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(_error!, style: const TextStyle(color: accent)),
              ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving
                  ? null
                  : _step == 2
                  ? _start
                  : _next,
              child: Text(
                _saving
                    ? 'Awakening…'
                    : _step == 2
                    ? 'Begin my journey'
                    : 'Continue',
              ),
            ),
            if (_step > 0)
              TextButton(
                onPressed: _saving
                    ? null
                    : () => setState(() {
                        _step--;
                        _error = null;
                      }),
                child: const Text('Back'),
              ),
            const SizedBox(height: 12),
            const Text(
              'No account. No comparison. Just you, getting stronger.',
              textAlign: TextAlign.center,
              style: TextStyle(color: muted, fontSize: 12, height: 1.6),
            ),
          ],
        ),
      ),
    ),
  );
}
