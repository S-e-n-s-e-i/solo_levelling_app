# Component guide

The old project had two independent writers saving the same player. This version uses one coordinator so completing a quest cannot save the task but lose the reward.

## Suggested learning order

1. **models/quest_record.dart** — one task instance. A null template ID means a one-time to-do.
2. **models/quest_template.dart** — the persistent recipe for recurring quests.
3. **player_state.dart** — the arithmetic, now in PlayerProgression. It changes the player object passed to it but does not save independently.
4. **quest_state.dart** — the coordinator. It owns loading, transactions, daily rollover, settings, quests, rewards and the snapshots read by screens.
5. **main.dart** — opens the database and supplies that coordinator through Provider. It chooses loading, error, awakening, optional tutorial, recovery or the main app.
6. **quests_screen.dart** and **ui/quest_editor.dart** — display quests and submit validated changes.
7. **ui/system_theme.dart** — colours, typography, panels, motion helpers, messages and the original vector crest.
8. **main_navigation.dart** and **screens/** — connect the rest of the interface.

## Existing files

| File | Responsibility now |
|---|---|
| main.dart | Startup, shared state, loading/error handling, main screen selection |
| main_navigation.dart | Quests / Hunter / Gates / Journal navigation |
| quest_state.dart | All database writes and daily operations |
| player_state.dart | Pure character and stat progression rules |
| quests_screen.dart | Daily clearance summary, daily/to-do tabs, completion feedback |
| status_screen.dart | Character XP, ranks, attributes, mastery, point allocation and class title |
| penalty_screen.dart | Recovery display, persistent deadline and guarded return button |

## New storage

| Collection | Purpose |
|---|---|
| SystemRecord | One durable daily checkpoint, recovery deadline, onboarding and preferences |
| QuestLog | Historical snapshots that survive deletion of daily quest copies |
| BossRecord | Milestone target, damage, start/completion dates and one-time reward |

The shared_preferences dependency imports old flags and clears them during a full app reset. Important daily state now lives in the same database as quests, so the daily rollover can save everything together.

## Setup, tutorial, and reset

- **screens/awakening_screen.dart** keeps the three setup steps in memory until the user presses Begin my journey. Name is required; personal goal is optional. Users can select and edit starter quest titles or choose an empty board.
- **models/starter_quest.dart** contains the optional starter suggestions. These are never automatically seeded into an existing or empty-board profile.
- **QuestState.awaken** saves the profile, selected recipes, today's copies, and tutorial preference in one transaction. Invalid input saves none of them. Repeated setup calls do not duplicate quests.
- **screens/tutorial_screen.dart** explains all current app areas in eight pages. A saved SystemRecord.tutorialPending flag lets the app offer the tour again after a restart until it is finished or skipped. Settings can replay it at any time.
- **screens/settings_screen.dart** edits the profile and shows the reset confirmation. Deletion remains disabled until the user types RESET. Cancel leaves progress unchanged.
- **QuestState.resetApp** blocks simultaneous writes, clears legacy preferences, and clears all six Isar collections before saving a fresh player and checkpoint. The new checkpoint prevents old flags from being reimported. The interface then closes Settings and returns to setup.
- **build.yaml** restricts the older Isar generator to model files. UI files can use current Dart syntax without confusing that generator.

## Follow one quest completion

1. The screen passes the quest ID to QuestState.completeQuest.
2. The coordinator finishes any required day change.
3. Inside a write transaction it reads the current quest and player.
4. If the quest is already complete, nothing is awarded.
5. It marks the quest complete, applies character/stat XP and writes its journal entry.
6. It checks the recurring set and the saved reward date before applying any daily bonus.
7. It applies damage to the active boss and, if defeated, saves the victory reward.
8. Isar commits the whole operation.
9. The coordinator loads a consistent snapshot and notifies the interface.
10. The screen presents the saved result. Dismissing a celebration does not control whether rewards are saved.

## Rules worth understanding

- 100 stat XP raises that stat by one; leftovers are retained.
- Character level thresholds start at 100 and grow by 50%, rounded down. Each level gives one spendable stat point.
- Character ranks: E at 1, D at 5, C at 15, B at 30, A at 50, S at 80.
- Daily bonus: half the recurring quests' combined XP, rounded down. It never grants stat mastery or an automatic extra level.
- New recurring quests appear immediately. Editing or pausing a recipe affects the next generated day.
- Daily copies cannot be swiped away. To-dos can be explicitly removed; earned XP is retained.
- A completed quest cannot be unchecked. This keeps productivity records and rewards consistent.
- Classes unlock as titles at level 10. Highest STR: Vanguard; INT: Arcanist; AGI: Assassin; VIT: Guardian; SEN: Seer. Ties give Versatile.
- Bosses count only quest XP earned after the challenge starts. Daily and boss bonuses never count as damage.
- The device clock is trusted. The app prevents backward-date resets; it does not try to police intentional clock manipulation.

## Tests

game_state_test.dart uses temporary real Isar databases and an injectable clock. It covers rewards, duplicate requests, rollback, restart, migration, date changes, recovery, bosses, customized onboarding and full reset followed by reopening and fresh setup.

widget_test.dart tests navigation, forms, animation preferences, recovery controls, onboarding choices, tutorial completion/skip/replay, reset confirmation/cancellation, and small-screen layouts. Setting SAVE_UI_SCREENSHOTS=1 produces screenshots with test data under validation/. Tests never open the user's real application database.
