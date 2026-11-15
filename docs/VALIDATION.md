# Validation and delivery status

Validated on 15 November 2026 using Flutter 3.44.4 / Dart 3.12.2.

## Passed

- Flutter analysis: no issues.
- 37 automated tests: 25 database/progression tests and 12 widget/interaction tests.
- Flutter debug app bundle compilation.
- Database code generation for all six collections.
- XML parsing of Android resources.
- Diff whitespace checks.
- Visual inspection of rendered quest, hunter, boss, journal, settings, profile setup and tutorial screens.

The screenshots under validation/ use temporary test data. They are Flutter-rendered screens, not design mockups or screenshots from the user's phone.

Database tests cover legacy-data migration, keeping player progress, duplicate and concurrent completion attempts, transaction rollback, character and stat thresholds, optional-to-do exclusion from daily clearance, once-per-day bonuses across restarts, next-day claims, unfinished-to-do carryover, routine edits and pauses, missed recurring quests, persistent recovery, stale actions after midnight, backward dates, boss rewards and saved preferences.

Additional database tests cover personalized starter quests, empty-board setup, invalid setup rollback, tutorial persistence, complete reset of every collection and legacy preference, reopening after reset, fresh setup, and reset with a backward device date.

UI tests cover navigation, whitespace rejection, adding a recurring quest, animation preferences, recovery-button gating, name validation, editable starter selection, empty-board setup, tutorial completion/skip/replay, and typed reset confirmation with cancellation. Both the existing app and the new onboarding/tour flow are checked on a 320-pixel screen with larger text.

Reset tests use temporary databases only. The user's installed app and its saved progress have not been reset.

## Android packaging remains unverified

APK build attempts were blocked by Windows sandbox permissions in this execution environment. After creating an isolated Android SDK, Java/Gradle still reported project and included-build directories as not writable, despite explicit permission grants. This prevented native Android packaging from completing.

No new APK is claimed as a successful deliverable. Any older APK already under build/app/outputs is from before this update and must not be treated as the new app.

The Flutter layer compiles, but native resource packaging, installation, and behaviour on the user's physical phone still require a normal Android build/run.

## Run outside the agent sandbox

From the project folder in your normal terminal:

```text
flutter pub get
flutter run
```

For an installable development build:

```text
flutter build apk --debug
```

The normal Flutter and Android SDK paths in android/local.properties were restored after validation. The temporary package/tool caches are ignored by Git. A normal flutter pub get refreshes machine-specific package paths.

The existing application ID and database name are preserved. Use the same signing key to update the installed app; do not uninstall it or clear storage if you want to retain progress.

## Compatibility and release limits

- The existing Isar 3 generator uses an older analyzer. Generation succeeds; dependency migration is not part of this update.
- Android's legacy Isar module uses a project-local manifest without the obsolete package attribute. The compatibility override is limited to Isar; the app keeps Flutter's compile SDK.
- Classes are earned titles, not passive multipliers or a skill tree.
- Boss milestones use all future quest XP, not selected project subtasks.
- The journal displays up to 500 recent entries and cannot reconstruct history that the old app deleted.
- There is no cloud backup, calendar scanner, notification scheduler or audio system.
- Release signing is still configured with a development key. This is not a verified Play Store release.
