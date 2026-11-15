import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/quest_record.dart';
import '../models/quest_template.dart';
import '../quest_state.dart';
import 'system_theme.dart';

Future<void> showQuestEditor(
  BuildContext context, {
  QuestTemplate? template,
  bool recurring = false,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  sheetAnimationStyle:
      context.read<QuestState>().system.animationsEnabled &&
          !MediaQuery.disableAnimationsOf(context)
      ? null
      : AnimationStyle.noAnimation,
  builder: (_) => QuestEditor(template: template, recurring: recurring),
);

class QuestEditor extends StatefulWidget {
  const QuestEditor({super.key, this.template, this.recurring = false});
  final QuestTemplate? template;
  final bool recurring;
  @override
  State<QuestEditor> createState() => _QuestEditorState();
}

class _QuestEditorState extends State<QuestEditor> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _xp;
  late StatType _stat;
  late bool _recurring;
  late bool _active;
  bool _saving = false;
  String? _error;
  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.template?.title);
    _xp = TextEditingController(
      text: (widget.template?.xpValue ?? 15).toString(),
    );
    _stat = widget.template?.statType ?? StatType.strength;
    _recurring = widget.template != null || widget.recurring;
    _active = widget.template?.isActive ?? true;
  }

  @override
  void dispose() {
    _title.dispose();
    _xp.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final game = context.read<QuestState>();
    try {
      if (widget.template != null) {
        await game.updateTemplate(
          widget.template!.id,
          _title.text,
          _stat,
          int.parse(_xp.text),
          _active,
        );
      } else {
        await game.addQuest(
          _title.text,
          _stat,
          int.parse(_xp.text),
          recurring: _recurring,
        );
      }
      if (mounted) Navigator.pop(context);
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
            PageHeading(
              'Quest protocol',
              widget.template == null
                  ? 'Write your next win.'
                  : 'Refine your routine.',
              widget.template == null
                  ? 'Small actions. Real growth.'
                  : 'Changes apply from the next day. Today’s quest stays unchanged.',
            ),
            TextFormField(
              controller: _title,
              enabled: !_saving,
              maxLength: 100,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Quest name',
                hintText: 'e.g. Read 10 pages',
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Give your quest a name.'
                  : null,
            ),
            const SizedBox(height: 12),
            const Eyebrow('Train an attribute'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: StatType.values
                  .map(
                    (s) => ChoiceChip(
                      avatar: Icon(statIcon(s), size: 16, color: statColor(s)),
                      label: Text(statName(s)),
                      selected: _stat == s,
                      onSelected: _saving
                          ? null
                          : (_) => setState(() => _stat = s),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: _xp,
              enabled: !_saving,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'XP reward',
                helperText: '15 light · 30 focused · 50 challenging',
              ),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                return n == null || n < 1 || n > 10000
                    ? 'Enter a whole number from 1 to 10,000.'
                    : null;
              },
            ),
            const SizedBox(height: 12),
            if (widget.template == null)
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Repeat daily'),
                subtitle: Text(
                  _recurring
                      ? 'Counts toward daily clearance and recovery.'
                      : 'Carries over until completed or removed. No penalty.',
                ),
                value: _recurring,
                onChanged: _saving
                    ? null
                    : (v) => setState(() => _recurring = v),
              )
            else
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Active from tomorrow'),
                subtitle: const Text(
                  'Pausing stops future copies; today’s quest remains due.',
                ),
                value: _active,
                onChanged: _saving ? null : (v) => setState(() => _active = v),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(_error!, style: const TextStyle(color: accent)),
              ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saving || !context.watch<QuestState>().canAct
                    ? null
                    : _save,
                icon: Icon(widget.template == null ? Icons.add : Icons.check),
                label: Text(
                  _saving
                      ? 'Saving…'
                      : widget.template == null
                      ? 'Issue quest'
                      : 'Save routine',
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
