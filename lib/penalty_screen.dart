import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:solo_levelling_app/quest_state.dart';
// Make sure this path matches your project structure
import 'quest_state.dart'; 

class PenaltyScreen extends StatefulWidget {
  const PenaltyScreen({super.key});

  @override
  State<PenaltyScreen> createState() => _PenaltyScreenState();
}

class _PenaltyScreenState extends State<PenaltyScreen> {
  late Future<String> _penaltyStatFuture;
  Timer? _countdownTimer;
  
  // Start at 0 to prevent UI jumping. The true value loads from the database.
  int _secondsRemaining = 0; 

  @override
  void initState() {
    super.initState();
    // We only trigger the Future here. The timer will start INSIDE this pipeline.
    _penaltyStatFuture = _loadPenaltyDetails();
  }

  @override
  void dispose() {
    // CRITICAL: Prevent memory leaks when the screen unmounts
    _countdownTimer?.cancel();
    super.dispose();
  }

  // 1. The Async Database Pipeline
  Future<String> _loadPenaltyDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final stat = prefs.getString('penalty_stat') ?? "unknown";
    
    // Calculate the time requirement based on the stat
    int calculatedTime = 7200; // Default 2 hours
    if (stat == 'perception') calculatedTime = 1800; // 30 mins
    if (stat == 'vitality') calculatedTime = 300;    // 5 mins
    
    // Inject the calculated time into the RAM state and start the clock
    setState(() {
      _secondsRemaining = calculatedTime;
    });
    
    _startCountdown(); // Now we safely start the timer
    
    return stat;
  }

  // 2. The CPU Ticker
  void _startCountdown() {
    // Cancels any existing timer just in case, preventing duplicate thread spawns
    _countdownTimer?.cancel(); 
    
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _countdownTimer?.cancel();
      }
    });
  }

  // 3. The Math Formatter
  String _formatTime() {
    // Truncating division (~/) ensures we get clean integers, no decimals
    final hours = (_secondsRemaining ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((_secondsRemaining % 3600) ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  // 4. The Data Router
  String _getPunishment(String stat) {
    switch (stat) {
      case 'strength': return "PENALTY: 200 Burpees.";
      case 'intelligence': return "PENALTY: 2-Hour Digital Detox.\nNo social media allowed.";
      case 'agility': return "PENALTY: 500 Jumping Jacks.";
      case 'vitality': return "PENALTY: 5-Minute Wall Sit.";
      case 'perception': return "PENALTY: 30 Minutes of strict darkness meditation.";
      default: return "PENALTY: Survive.";
    }
  }

  @override
  Widget build(BuildContext context) {
    // 5. The Hardware Lock
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F0000), // Deep abyss red/black
        body: SafeArea(
          // 6. The Async UI Builder
          child: FutureBuilder<String>(
            future: _penaltyStatFuture,
            builder: (context, snapshot) {
              final stat = snapshot.data ?? "unknown";
              final isLoading = snapshot.connectionState == ConnectionState.waiting;

              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 90),
                      const SizedBox(height: 16),
                      const Text(
                        "🚨 SYSTEM PENALTY 🚨",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 6,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isLoading ? "Fetching failure log..." : "YOU FAILED A ${stat.toUpperCase()} TASK.",
                        style: const TextStyle(color: Colors.white60, fontSize: 14, letterSpacing: 1),
                      ),
                      const SizedBox(height: 40),
                      
                      // The Confinement Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.8), // FIXED COLOR CRASH HERE
                          border: Border.all(color: Colors.red.withOpacity(0.5), width: 2),
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.1),
                              blurRadius: 20,
                              spreadRadius: 5,
                            )
                          ]
                        ),
                        child: Column(
                          children: [
                            Text(
                              isLoading ? "Loading..." : _getPunishment(stat),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                height: 1.4,
                              ),
                            ),
                            const Divider(color: Colors.red, height: 32),
                            const Text(
                              "TIME LIMIT REMAINING",
                              style: TextStyle(color: Colors.red, fontSize: 12, letterSpacing: 2),
                            ),
                            const SizedBox(height: 8),
                            
                            // The Live Ticker
                            Text(
                              _formatTime(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontFamily: 'monospace',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 48),
                      
                      // 7. The State Injector Escape Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.withOpacity(0.15),
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          onPressed: isLoading ? null : () {
                            // Using Provider without listening to execute logic
                            final questState = Provider.of<QuestState>(context, listen: false);
                            questState.escapePenalty();
                          },
                          child: const Text(
                            "PUNISHMENT COMPLETE",
                            style: TextStyle(fontSize: 15, letterSpacing: 3, fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}