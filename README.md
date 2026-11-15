# Solo Levelling

An offline Flutter productivity RPG. Daily practice grows your character; optional to-dos stay with you until you finish or remove them.

## What is implemented

- A dark System interface with red accents, original vector artwork, bundled fonts, an Android launcher icon and a matching launch screen.
- Daily quests and one-time to-dos, custom XP, validation, stale-task reminders, and explicit deletion confirmation.
- Recurring routine editing and pausing. Changes apply tomorrow; today's obligation stays intact.
- Character XP, independent stat mastery, spendable stat points and calculated ranks.
- A once-per-day clearance bonus equal to 50% of recurring quest XP, rounded down. Optional to-dos do not block it.
- Boss milestones: future quest XP deals damage; victory grants character XP worth 25% of the target.
- Class titles at level 10 based on the strongest stat. These are titles, not passive stat multipliers.
- A saved activity journal and seven-day completion chart.
- First-launch setup: enter a hunter name and optional personal goal, choose and customize starter routines, or start with an empty board.
- An optional eight-part app tour, available again from Settings. Finishing or skipping it is remembered.
- Full app reset from Settings, protected by typed RESET confirmation. Deletes profile, progress, quests, routines, bosses, journal, recovery, and preferences, then returns to setup.
- Persistent animation and haptic preferences. Custom motion also respects the device's reduced-motion preference.
- Recovery countdowns that persist across restarts, with a deadline check in both the interface and saving code.

## Run

Use Flutter 3.44.4 / Dart 3.12.2 (the versions used for validation), or a compatible newer SDK.

```text
flutter pub get
flutter run
```

For an Android development APK:

```text
flutter build apk --debug
```

The application ID is preserved so this can update the existing app when signed with the same key. Do not uninstall or clear app storage if you want to keep your current progress.

## Verification

```text
flutter analyze
flutter test
flutter build bundle --debug
```

Database code is already regenerated and included. After changing a collection:

```text
dart run build_runner build --delete-conflicting-outputs
```

The existing Isar 3 generator reports that its analyzer is older than Dart 3.12. Generation succeeds with the locked dependencies; avoid upgrading the analyzer independently of Isar. build.yaml limits Isar generation to model files so its older parser does not inspect newer UI syntax.

See [validation notes](docs/VALIDATION.md) for what has actually passed and the Android packaging limitation in the agent environment.

## Data and gameplay

All progress is stored locally in Isar. Existing player, quest and recipe collections retain their names and IDs. The update imports old login/penalty flags once, without resetting stats or earned levels.

Completion, quest XP, stat XP, the daily bonus, boss damage, boss victory rewards and journal entries are saved in a single database transaction. A failed transaction grants none of them. Duplicate completion attempts cannot award another reward.

Daily rollover is a separate atomic transaction containing cleanup, missed-quest logging, regeneration, recovery and the new date. It runs on startup, return to the app, every 30 seconds while active, and before actions. Backward device-date changes do not regenerate quests. Skipped days are not filled with invented quest records.

New recovery periods are five minutes per missed stat, rather than the old hardcoded exercise punishments. An already-saved countdown keeps its deadline. To-dos never cause recovery.

The journal starts at this update. Existing completed tasks are marked as imported without inventing their historical XP. The view shows the newest 500 events; older events remain in the database.

Existing hunters keep their progress and are not forced through setup again. Personal goals are optional and editable in Settings. Reset clears legacy shared preferences first, then clears every Isar collection and creates a fresh player and setup checkpoint in one database transaction. No real user data is reset by the automated tests; they use temporary databases.

## Learn the components

Start with [the component guide](docs/COMPONENTS.md). The earlier project vision is preserved in [ORIGINAL_VISION.md](docs/ORIGINAL_VISION.md); it includes long-term ideas that are not all implemented.

This is a local personal-use version, not a published store release. There is no calendar scanning, cloud sync, skill tree, audio system, class multiplier or project-specific boss subtask system. Bosses currently progress from all completed quests. The release signing configuration is still a development key; production signing and store checks remain separate work.
