SYSTEM ABSTRACT: THE SHADOW SYSTEM
"The System has chosen you. Now, you must level up."

A hyper-personalized, gamified productivity RPG that converts real-world self-improvement, cognitive discipline, and professional projects into digital power, character stats, and narrative job advancements.

1. Visual Identity & Aesthetic Guidelines
Primary Palette: Ultra-dark system background (Color(0xFF0A0E17)) paired with high-frequency neon cyan/blue (Color(0xFF00E5FF)) for standard elements and "System Alerts."

Secondary Palette: Danger neon pink/red (Color(0xFFFF2E93)) reserved exclusively for Urgent Quests, Failures, and Penalty Zones.

Motion & Sound: Fluid, arcade-grade animations (e.g., screen shakes, glowing particle explosions on Level Up, customizable animation levels for system-saving performance). Sound integration (system "dings", heavy heartbeat cues) left for final polishing.

2. The Stat Matrix
Every real-life activity translates directly into five core character attributes. When a custom task is created, it is linked to one of these stats:
<img width="947" height="709" alt="image" src="https://github.com/user-attachments/assets/232b7fa0-f0f1-4ba9-9512-29bfc4228d63" />


3. Core Gameplay Loops & ProgressionA. Dynamic Custom QuestsFully Customizable: Users can add, modify, or schedule custom tasks (e.g., "Code Flutter project" triggers $+1$ INT; "Run 5K" triggers $+1$ STR).The Daily Reset: Quests populate and refresh daily.B. Boss Quests (Project Epics)Instead of a simple checkmark, major multi-week objectives (e.g., "Submit College Seminar Presentation") are registered as Boss Entities with a scaling HP Pool.Sub-tasks acts as strikes. Each finished milestone chips away at the Boss's health bar visually. This exploits the goal-gradient effect—the closer the bar is to zero, the harder the user pushes.C. Job Change Quest & Passive ClassesReaching a designated level threshold (e.g., Rank-D at level 10) triggers a unique Job Change Quest.The System analyzes historical stat trends (e.g., if INT is your highest stat, you are prompted to become a Scholar/Mage; if STR is dominant, a Warrior/Fighter).Class assignment unlocks a permanent, passive multiplier (e.g., $1.2\times$ XP bonus on INT tasks) and unlocks class-specific aesthetic modifications or quest templates.D. System Interventions & Sudden QuestsCalendar/Notes Scanner: Syncs quietly with the phone's local calendars or note apps. If an upcoming event or note matching high-priority criteria is detected (e.g., "Exam on Monday"), the System generates an automatic, high-stakes Sudden Quest or Emergency Raid overlay with a ticking countdown clock.Penalty Quests: Failing daily quests triggers a personalized Penalty Quest based on the user's lowest stat to correct behavioral imbalances (e.g., "Force study for 2 hours" or "Perform 100 pushups").

4. Architectural Roadmap
Phase 1: Core System (Database Sync, Customizable Quests, Stats Profile UI)
   │
   └──► Phase 2: Boss Battle System (HP Bars, Goal-Gradient Projects, Loot Drops)
         │
         └──► Phase 3: Job Change Quest (Rank Calculations, Class Multipliers, Skill Tree)
               │
               └──► Phase 4: System Integration (Calendar Synced Quests, Penalty Zone Triggers)
