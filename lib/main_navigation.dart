import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'quest_state.dart';
import 'quests_screen.dart';
import 'status_screen.dart';
import 'screens/gates_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/settings_screen.dart';
import 'ui/system_theme.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});
  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _index = 0;
  static const _screens = [
    QuestsScreen(),
    StatusScreen(),
    GatesScreen(),
    JournalScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    final game = context.watch<QuestState>();
    final duration = motionDuration(context, 220);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 22,
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              Icon(Icons.blur_on_rounded, color: accent, size: 23),
              SizedBox(width: 9),
              Text(
                'SOLO',
                style: TextStyle(
                  fontSize: 15,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(width: 8),
              Text(
                'LEVELLING',
                style: TextStyle(fontSize: 11, letterSpacing: 2, color: muted),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.tune_rounded),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            if (game.clockMovedBack)
              const MaterialBanner(
                content: Text(
                  'Your device date is earlier than your saved progress. Restore the date to continue.',
                ),
                actions: [SizedBox.shrink()],
              ),
            SizedBox(
              height: 2,
              child: game.busy
                  ? const LinearProgressIndicator(
                      value: .65,
                      color: accent,
                      backgroundColor: ink,
                    )
                  : const SizedBox.shrink(),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: duration,
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: KeyedSubtree(
                  key: ValueKey(_index),
                  child: _screens[_index],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: line)),
        ),
        child: NavigationBar(
          animationDuration: duration,
          height: 74,
          backgroundColor: ink,
          indicatorColor: accent.withValues(alpha: .14),
          selectedIndex: _index,
          onDestinationSelected: (v) => setState(() => _index = v),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view_rounded),
              label: 'Quests',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Hunter',
            ),
            NavigationDestination(
              icon: Icon(Icons.hexagon_outlined),
              selectedIcon: Icon(Icons.hexagon),
              label: 'Gates',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_rounded),
              label: 'Journal',
            ),
          ],
        ),
      ),
    );
  }
}
