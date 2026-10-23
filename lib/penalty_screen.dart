import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Adjust this import path if your quest_state.dart is in another folder
import 'quest_state.dart'; 

class PenaltyScreen extends StatefulWidget {
  const PenaltyScreen({super.key});

  @override
  State<PenaltyScreen> createState() => _PenaltyScreenState();
}

class _PenaltyScreenState extends State<PenaltyScreen> {
  late Future<List<String>> _penaltyStatsFuture;
  Timer? _countdownTimer;
  int _secondsRemaining = 0;

  @override
  void initState() {
    super.initState();
    _penaltyStatsFuture = _loadPenaltyDetails();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  // 1. Asynchronous Database Reader & Time Accumulator
  Future<List<String>> _loadPenaltyDetails() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Read the array of failed stats
    List<String>? stats = prefs.getStringList('penalty_stats');

    // Fallback support for legacy single-stat key if present
    if (stats == null || stats.isEmpty) {
      final legacyStat = prefs.getString('penalty_stat');
      if (legacyStat != null && legacyStat.isNotEmpty) {
        stats = [legacyStat];
      } else {
        stats = ['unknown'];
      }
    }

    // Calculate total cumulative penalty time across ALL failed stats
    int totalSeconds = 0;
    for (final stat in stats) {
      totalSeconds += _getStatTimeInSeconds(stat);
    }

    final durationSeconds = totalSeconds > 0 ? totalSeconds : 3600;

    final endTime = await _loadOrCreatePenaltyEndTime(durationSeconds);

    if (!mounted) {
      return stats;
    }

    final remainingMilliseconds =
        endTime.difference(DateTime.now()).inMilliseconds;

    setState(() {
      _secondsRemaining = remainingMilliseconds > 0
          ? (remainingMilliseconds / 1000).ceil()
          : 0;
    });

    _startCountdown(endTime: endTime);
    return stats;
  }

  Future<DateTime> _loadOrCreatePenaltyEndTime(
    int durationSeconds,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEndTimeMs = prefs.getInt('penalty_end_time_ms');

    if (savedEndTimeMs != null) {
      return DateTime.fromMillisecondsSinceEpoch(savedEndTimeMs);
    }

    final endTime = DateTime.now().add(
      Duration(seconds: durationSeconds),
    );

    await prefs.setInt(
      'penalty_end_time_ms',
      endTime.millisecondsSinceEpoch,
    );

    return endTime;
  }

  // Time requirements per failed stat
  int _getStatTimeInSeconds(String stat) {
    switch (stat.toLowerCase()) {
      case 'strength': return 7200;     // 2 Hours
      case 'intelligence': return 7200; // 2 Hours
      case 'agility': return 3600;      // 1 Hour
      case 'perception': return 1800;   // 30 Minutes
      case 'vitality': return 300;      // 5 Minutes
      default: return 3600;
    }
  }

  void _startCountdown({DateTime? endTime}) {
    _countdownTimer?.cancel();

    final deadline = endTime ??
        DateTime.now().add(
          Duration(seconds: _secondsRemaining),
        );

    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        final remainingMilliseconds =
            deadline.difference(DateTime.now()).inMilliseconds;

        final remainingSeconds = remainingMilliseconds > 0
            ? (remainingMilliseconds / 1000).ceil()
            : 0;

        setState(() {
          _secondsRemaining = remainingSeconds;
        });

        if (remainingSeconds == 0) {
          timer.cancel();
        }
      },
    );
  }
  // Format HH:MM:SS
  String _formatTime() {
    final hours = (_secondsRemaining ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((_secondsRemaining % 3600) ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  // Punishment Metadata Mapper
  Map<String, String> _getPunishmentInfo(String stat) {
    switch (stat.toLowerCase()) {
      case 'strength':
        return {
          'title': 'STRENGTH FAILURE',
          'task': '200 Burpees',
          'icon': 'fitness_center'
        };
      case 'intelligence':
        return {
          'title': 'INTELLIGENCE FAILURE',
          'task': '2-Hour Digital Detox\n(No social media or entertainment)',
          'icon': 'psychology'
        };
      case 'agility':
        return {
          'title': 'AGILITY FAILURE',
          'task': '500 Jumping Jacks',
          'icon': 'directions_run'
        };
      case 'vitality':
        return {
          'title': 'VITALITY FAILURE',
          'task': '5-Minute Wall Sit',
          'icon': 'favorite'
        };
      case 'perception':
        return {
          'title': 'PERCEPTION FAILURE',
          'task': '30 Minutes Strict Darkness Meditation',
          'icon': 'visibility'
        };
      default:
        return {
          'title': 'SYSTEM FAILURE',
          'task': 'Complete 100 Push-ups & Survive',
          'icon': 'warning'
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevents hardware back-button bypass
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0000), // Dark abyss background
        body: SafeArea(
          child: FutureBuilder<List<String>>(
            future: _penaltyStatsFuture,
            builder: (context, snapshot) {
              final stats = snapshot.data ?? [];
              final isLoading = snapshot.connectionState == ConnectionState.waiting;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    
                    // --- HEADER ---
                    const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 72),
                    const SizedBox(height: 8),
                    const Text(
                      "🚨 SYSTEM PENALTY 🚨",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isLoading
                          ? "Calculating failures..."
                          : "${stats.length} QUEST FAILURE${stats.length > 1 ? 'S' : ''} DETECTED",
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 13,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- CUMULATIVE COUNTDOWN TICKER ---
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.8),
                        border: Border.all(color: Colors.red.withOpacity(0.6), width: 1.5),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "TOTAL TIME REMAINING",
                            style: TextStyle(color: Colors.red, fontSize: 11, letterSpacing: 2),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatTime(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- STACKED PENALTY CARDS (SCROLLABLE LIST) ---
                    Expanded(
                      child: isLoading
                          ? const Center(child: CircularProgressIndicator(color: Colors.red))
                          : ListView.separated(
                              physics: const BouncingScrollPhysics(),
                              itemCount: stats.length,
                              separatorBuilder: (context, index) => const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final info = _getPunishmentInfo(stats[index]);
                                return Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF160505),
                                    border: Border.all(color: Colors.red.withOpacity(0.35)),
                                    borderRadius: BorderRadius.circular(6),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.withOpacity(0.05),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      )
                                    ],
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.red.withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Icon(
                                          Icons.fitness_center,
                                          color: Colors.red,
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              info['title']!,
                                              style: const TextStyle(
                                                color: Colors.red,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1.5,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              info['task']!,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                height: 1.3,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 16),

                    // --- ESCAPE BUTTON ---
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.withOpacity(0.2),
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        ),
                        onPressed: (
                          isLoading ||
                          snapshot.hasError ||
                          _secondsRemaining > 0
                        )
                            ? null
                            : () {
                                final questState = Provider.of<QuestState>(context, listen: false);
                                questState.escapePenalty();
                              },
                        child: const Text(
                          "PUNISHMENT COMPLETE",
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}