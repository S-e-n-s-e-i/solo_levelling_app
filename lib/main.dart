import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:solo_levelling_app/models/player_record.dart';
import 'package:solo_levelling_app/player_state.dart';
import 'package:solo_levelling_app/quests_screen.dart';
import 'package:solo_levelling_app/penalty_screen.dart';
import 'package:solo_levelling_app/models/quest_record.dart';
import 'package:solo_levelling_app/main_navigation.dart';
import 'package:solo_levelling_app/quest_state.dart';
import 'package:solo_levelling_app/models/quest_template.dart';
// 1. The main() function is the starting point of every Dart program.
void main() async {
  // 2. Ensures the Flutter engine is fully running before we try to access the phone's file system.
  WidgetsFlutterBinding.ensureInitialized();

  // 3. Find a safe folder on the phone to store our database file
  final dir = await getApplicationDocumentsDirectory();
  
  // 4. Open the Isar database
  final isar = await Isar.open(
    [QuestRecordSchema, PlayerRecordSchema, QuestTemplateSchema], // <-- Add all required schemas here
    directory: dir.path,
  );

  runApp(
    MultiProvider(
      providers: [
        // Provider 1: Player Stats
        ChangeNotifierProvider(create: (context) => PlayerState(isar: isar)),
        
        // Provider 2: Daily Quests
        ChangeNotifierProvider(create: (context) => QuestState(isar: isar)),
      ],
      child: const SoloLevelingApp(),
    ),
  );
}

// 2. We use a StatelessWidget because our app's overall theme doesn't change on the fly.
class SoloLevelingApp extends StatelessWidget {
  const SoloLevelingApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 3. MaterialApp is a wrapper that gives us navigation and theming for free.
    return MaterialApp(
      title: 'Solo Leveling System',
      debugShowCheckedModeBanner: false, // Hides the annoying "DEBUG" banner
      
      // 4. This is where we define our global "System" theme
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF080C14), // Deep sapphire black
        primaryColor: const Color(0xFF00E5FF), // Neon System Blue
        // Default text style for the app
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          headlineLarge: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold),
        ),
      ),
      
      // The first screen the user sees
      // Inside your main build method where you define your app's home screen:

home: Consumer<QuestState>(
  builder: (context, questState, child) {
    // The Interceptor Logic
    if (questState.isInPenalty) {
      return const PenaltyScreen(); // Trap them here
    } else {
      return const MainNavigationScreen(); // Normal app behavior
    }
  },
),
    );
  }
}